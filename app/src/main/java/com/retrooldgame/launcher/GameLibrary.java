package com.retrooldgame.launcher;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.system.ErrnoException;
import android.system.Os;
import android.system.OsConstants;
import com.softstar.swd3e.StartActivity;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.FileVisitResult;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.SimpleFileVisitor;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.IntConsumer;
import java.util.zip.CRC32;
import org.apache.commons.compress.archivers.zip.ZipArchiveEntry;
import org.apache.commons.compress.archivers.zip.ZipFile;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

final class GameLibrary {
    private static final String SETTINGS = "game_library";
    private static final String DIRECTORY = "directory";
    private static final String MANIFEST = "manifest.json";
    private static final String GAMES = "games";
    private static final String INITIALIZED = ".initialized";
    private static final String STAGING = ".import";
    private static final String REPLACED = "replaced";
    private static final String ORIGINAL_SWORD_TWO = "swd2";
    private static final String ORIGINAL_SWORD_TWO_LAUNCHER = "@ECHO OFF\r\nC:\r\nCD \\SWD2\r\nSWD2.EXE\r\n";
    private static final int MAX_MANIFEST_SIZE = 64 * 1024;
    private static final Object IMPORT_LOCK = new Object();

    private final Context context;
    private final JSONObject catalog;
    private final String configuredDirectory;
    private final File root;
    private final File gamesDirectory;

    GameLibrary(Context context) {
        this.context = context.getApplicationContext();
        try (InputStream input = context.getAssets().open("game-library.json")) {
            catalog = readManifest(input);
        } catch (IOException | JSONException error) {
            throw new IllegalStateException("Could not read the APK game library catalog", error);
        }
        configuredDirectory = settings().getString(DIRECTORY, "");
        File storage = context.getExternalFilesDir(null);
        // Keep previously imported games accessible when upgrading from the implicit directory.
        root = hasConfiguredDirectory() ? new File(configuredDirectory)
                : storage == null ? null : new File(storage, "game-library/v" + catalog.optInt("libraryVersion"));
        gamesDirectory = root == null ? null : gameDirectories(root);
    }

    String directoryPath() {
        return configuredDirectory;
    }

    boolean hasConfiguredDirectory() {
        return !configuredDirectory.isEmpty();
    }

    String downloadDirectoryPath() {
        File downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        return new File(downloads, "RetroOldGame-Library-v" + catalog.optInt("libraryVersion")).getPath();
    }

    void configureDirectory(String selection) throws IOException, JSONException {
        File requested = new File(selection);
        if (!requested.isAbsolute()) {
            throw new ImportException(R.string.library_directory_absolute);
        }
        File directory = requested.getCanonicalFile();
        Path target = directory.toPath();
        if (Files.notExists(target) && Files.isDirectory(target.getParent())) {
            Files.createDirectory(target);
        }
        probeDirectory(target);
        File games = gameDirectories(directory);
        if (!directory.equals(games) && !Files.notExists(games.toPath(), LinkOption.NOFOLLOW_LINKS)) {
            probeDirectory(games.toPath());
        }
        File manifest = new File(directory, MANIFEST);
        if (manifest.isFile()) {
            try (InputStream input = Files.newInputStream(manifest.toPath())) {
                checkCompatibility(readManifest(input));
            }
        }
        if (!settings().edit().putString(DIRECTORY, directory.getAbsolutePath()).commit()) {
            throw new IOException("Could not save the game library directory");
        }
    }

    void clearConfiguredDirectory() {
        settings().edit().remove(DIRECTORY).apply();
    }

    private SharedPreferences settings() {
        return context.getSharedPreferences(SETTINGS, Context.MODE_PRIVATE);
    }

    private static void probeDirectory(Path path) throws IOException {
        if (!Files.readAttributes(path, BasicFileAttributes.class).isDirectory()) {
            throw new ImportException(R.string.library_directory_invalid);
        }
        try (DirectoryStream<Path> entries = Files.newDirectoryStream(path)) {
            entries.iterator().hasNext();
        }
        Path probe = Files.createTempFile(path, ".retro-access-", null);
        Files.delete(probe);
    }

    private File gameDirectories(File directory) {
        File nested = new File(directory, GAMES);
        if (!Files.exists(nested.toPath(), LinkOption.NOFOLLOW_LINKS)) {
            for (Iterator<String> ids = catalog.optJSONObject(GAMES).keys(); ids.hasNext(); ) {
                if (new File(directory, ids.next()).isDirectory()) {
                    return directory;
                }
            }
        }
        return nested;
    }

    boolean isInitialized() {
        if (root == null) {
            return false;
        }
        if (new File(root, INITIALIZED).isFile()) {
            return true;
        }
        for (Iterator<String> ids = catalog.optJSONObject(GAMES).keys(); ids.hasNext(); ) {
            if (directory(ids.next()) != null) {
                return true;
            }
        }
        return false;
    }

    File directory(String game) {
        if (gamesDirectory == null) {
            return null;
        }
        File directory = new File(gamesDirectory, game);
        return hasData(directory, game) ? directory : null;
    }

    File entry(File directory, String game) {
        return new File(directory, required(game).optString(0));
    }

    private JSONArray required(String game) {
        return catalog.optJSONObject(GAMES).optJSONArray(game);
    }

    private boolean hasData(File directory, String game) {
        return hasData(directory, directory, game);
    }

    private boolean hasData(File directory, File staging, String game) {
        JSONArray files = required(game);
        if (files == null) {
            return false;
        }
        for (int i = 0; i < files.length(); i++) {
            String name = files.optString(i);
            File file = new File(staging, name);
            if (!file.isFile()) {
                file = new File(directory, name);
            }
            if (!usableGameFile(game, file)) {
                return false;
            }
        }
        return true;
    }

    private static boolean usableGameFile(String game, File file) {
        return file.isFile() && file.canRead() && file.length() > 0
                && (!game.equals("tianzhihen") || StartActivity.isGameObb(file));
    }

    ImportResult importZip(Uri uri, OverwriteConfirmation confirmation, IntConsumer progress)
            throws IOException, JSONException {
        synchronized (IMPORT_LOCK) {
            if (!hasConfiguredDirectory()) {
                throw new ImportException(R.string.library_directory_required);
            }
            if (!root.isDirectory() || !root.canWrite()) {
                throw new ImportException(R.string.library_storage_unavailable);
            }
            Path games = Files.createDirectories(gamesDirectory.toPath());
            Path initialized = new File(root, INITIALIZED).toPath();
            Path stage = new File(root, STAGING).toPath();
            finishStaging(stage, games);
            Files.createDirectory(stage);
            try {
                ImportResult result = readZip(uri, games, stage, confirmation, progress);
                if ((result.imported > 0 || result.overwritten > 0) && !Files.exists(initialized)) {
                    Files.createFile(initialized);
                }
                return result;
            } finally {
                finishStaging(stage, games);
            }
        }
    }

    private ImportResult readZip(Uri uri, Path games, Path stage, OverwriteConfirmation confirmation,
                                 IntConsumer progress)
            throws IOException, JSONException {
        ParcelFileDescriptor descriptor = context.getContentResolver().openFileDescriptor(uri, "r");
        if (descriptor == null) {
            throw new IOException("No ZIP file descriptor");
        }
        try (FileInputStream input = new ParcelFileDescriptor.AutoCloseInputStream(descriptor)) {
            try {
                Os.lseek(descriptor.getFileDescriptor(), 0, OsConstants.SEEK_CUR);
            } catch (ErrnoException error) {
                if (error.errno != OsConstants.ESPIPE) {
                    throw error.rethrowAsIOException();
                }
                // Some document providers return a pipe. Cache the compressed bytes for random access.
                Path cached = stage.resolve("source.zip");
                try (OutputStream output = Files.newOutputStream(cached)) {
                    byte[] buffer = new byte[128 * 1024];
                    for (int count; (count = input.read(buffer)) != -1; ) {
                        checkInterrupted();
                        output.write(buffer, 0, count);
                    }
                }
                try (ZipFile zip = new ZipFile(cached.toFile())) {
                    return importEntries(zip, games, stage, confirmation, progress);
                }
            }
            try (ZipFile zip = new ZipFile(input.getChannel(), "UTF-8")) {
                return importEntries(zip, games, stage, confirmation, progress);
            }
        }
    }

    private ImportResult importEntries(ZipFile zip, Path games, Path stage,
                                       OverwriteConfirmation confirmation, IntConsumer progress)
            throws IOException, JSONException {
        Map<String, Pack> packs = index(zip);
        List<String> conflicts = new ArrayList<>();
        for (String game : packs.keySet()) {
            if (required(game) != null && hasData(games.resolve(game).toFile(), game)) {
                conflicts.add(game);
            }
        }
        Set<String> approved = conflicts.isEmpty()
                ? Collections.emptySet() : confirmation.confirm(conflicts);
        Set<String> installed = new HashSet<>(conflicts);
        checkInterrupted();

        long bytes = 0;
        for (Map.Entry<String, Pack> item : packs.entrySet()) {
            String game = item.getKey();
            JSONArray required = required(game);
            boolean overwrite = approved.contains(game);
            if (required == null || (installed.contains(game) && !overwrite)) {
                continue;
            }
            Pack pack = item.getValue();
            pack.writeLauncher = pack.originalSwordTwo;
            for (ZipArchiveEntry entry : pack.entries) {
                if (needsExtraction(entry, games.resolve(game), pack.relativePath(entry, game), required,
                        game, overwrite)) {
                    pack.selected.add(entry);
                    if (!entry.isDirectory()) {
                        if (!zip.canReadEntryData(entry)) {
                            throw new IOException("Unsupported ZIP entry: " + entry.getName());
                        }
                        bytes = Math.addExact(bytes, entry.getSize());
                    }
                }
            }
            if (!pack.hasWork() && !installed.contains(game)) {
                throw new ImportException(R.string.library_archive_missing_files, game);
            }
        }
        if (bytes > root.getUsableSpace()) {
            throw new ImportException(R.string.library_no_space);
        }

        Path stagedGames = Files.createDirectory(stage.resolve(GAMES));
        long completed = 0;
        int lastPercent = -1;
        byte[] buffer = new byte[128 * 1024];
        for (Map.Entry<String, Pack> item : packs.entrySet()) {
            String game = item.getKey();
            Pack pack = item.getValue();
            if (!pack.hasWork()) {
                continue;
            }
            Path source = stagedGames.resolve(game);
            for (ZipArchiveEntry entry : pack.selected) {
                Path target = source.resolve(pack.relativePath(entry, game));
                if (entry.isDirectory()) {
                    Files.createDirectories(target);
                    continue;
                }
                Files.createDirectories(target.getParent());
                CRC32 checksum = new CRC32();
                long fileBytes = 0;
                try (InputStream input = zip.getInputStream(entry);
                     OutputStream output = Files.newOutputStream(target, StandardOpenOption.CREATE_NEW,
                             StandardOpenOption.WRITE)) {
                    for (int count; (count = input.read(buffer)) != -1; ) {
                        checkInterrupted();
                        fileBytes += count;
                        if (fileBytes > entry.getSize()) {
                            throw new IOException("ZIP entry exceeds its declared size");
                        }
                        checksum.update(buffer, 0, count);
                        output.write(buffer, 0, count);
                        completed += count;
                        int percent = (int) (100.0 * completed / bytes);
                        if (percent != lastPercent) {
                            progress.accept(percent);
                            lastPercent = percent;
                        }
                    }
                }
                if (fileBytes != entry.getSize() || checksum.getValue() != entry.getCrc()) {
                    throw new IOException("Invalid game file: " + entry.getName());
                }
            }
            if (pack.writeLauncher) {
                Files.createDirectories(source);
                Files.write(source.resolve("PLAY.BAT"), ORIGINAL_SWORD_TWO_LAUNCHER.getBytes(StandardCharsets.US_ASCII),
                        StandardOpenOption.CREATE_NEW);
            }
            if (!hasData(games.resolve(game).toFile(), source.toFile(), game)) {
                throw new ImportException(R.string.library_archive_missing_files, game);
            }
        }

        checkInterrupted();
        int imported = 0;
        int overwritten = 0;
        for (Map.Entry<String, Pack> item : packs.entrySet()) {
            if (item.getValue().hasWork()) {
                String game = item.getKey();
                if (installGame(stagedGames.resolve(game), games.resolve(game), stage.resolve(REPLACED).resolve(game))) {
                    overwritten++;
                } else {
                    imported++;
                }
            }
        }
        return new ImportResult(imported, overwritten, packs.size() - imported - overwritten);
    }

    private static boolean needsExtraction(ZipArchiveEntry entry, Path gameDirectory, String relative,
                                           JSONArray required, String game, boolean overwrite) throws IOException {
        Path target = gameDirectory.resolve(relative);
        if (entry.isDirectory() && Files.isDirectory(target, LinkOption.NOFOLLOW_LINKS)) {
            return false;
        }
        if (!Files.exists(target, LinkOption.NOFOLLOW_LINKS)) {
            return true;
        }
        if (entry.isDirectory() || !Files.isRegularFile(target, LinkOption.NOFOLLOW_LINKS)) {
            throw new IOException("The game file path is occupied: " + entry.getName());
        }
        if (overwrite) {
            return true;
        }
        for (int i = 0; i < required.length(); i++) {
            if (relative.equals(required.optString(i))) {
                return !usableGameFile(game, target.toFile());
            }
        }
        return false;
    }

    private Map<String, Pack> index(ZipFile zip) throws IOException, JSONException {
        ZipArchiveEntry header = zip.getEntry(MANIFEST);
        if (header == null) {
            return indexOriginalSwordTwo(zip);
        }
        if (header.isUnixSymlink() || header.getSize() > MAX_MANIFEST_SIZE || !zip.canReadEntryData(header)) {
            throw new ImportException(R.string.library_manifest_missing);
        }
        JSONObject manifest;
        try (InputStream input = zip.getInputStream(header)) {
            manifest = readManifest(input);
        }
        checkCompatibility(manifest);
        JSONObject declared = manifest.getJSONObject(GAMES);
        if (declared.length() == 0) {
            throw new ImportException(R.string.library_manifest_missing);
        }

        Map<String, Pack> packs = new LinkedHashMap<>();
        for (Iterator<String> iterator = declared.keys(); iterator.hasNext(); ) {
            String game = iterator.next();
            if (!game.matches("[A-Za-z0-9][A-Za-z0-9_-]{0,63}")) {
                throw new IOException("Invalid game identifier: " + game);
            }
            JSONObject counts = declared.getJSONObject(game);
            Pack pack = new Pack(counts.getInt("files"), counts.getLong("bytes"), false);
            if (pack.count <= 0 || pack.bytes <= 0) {
                throw new ImportException(R.string.library_archive_missing_files, game);
            }
            packs.put(game, pack);
        }

        Set<String> paths = new HashSet<>();
        for (Enumeration<ZipArchiveEntry> entries = zip.getEntries(); entries.hasMoreElements(); ) {
            checkInterrupted();
            ZipArchiveEntry entry = entries.nextElement();
            String name = entry.getName();
            if (!paths.add(name) || entry.isUnixSymlink()) {
                throw new IOException("Invalid ZIP entry: " + name);
            }
            if (name.equals(MANIFEST) || (entry.isDirectory() && name.equals(GAMES + "/"))) {
                continue;
            }
            String path = entry.isDirectory() ? name.substring(0, name.length() - 1) : name;
            String[] parts = path.split("/", -1);
            if (parts.length < 2 || !GAMES.equals(parts[0]) || !packs.containsKey(parts[1])) {
                throw new IOException("ZIP entry is outside a declared game directory: " + name);
            }
            validateZipPath(parts, name);
            if (parts.length == 2 && entry.isDirectory()) {
                continue;
            }
            Pack pack = packs.get(parts[1]);
            if (!entry.isDirectory()) {
                if (parts.length < 3 || entry.getSize() < 0) {
                    throw new IOException("Unsupported ZIP entry: " + name);
                }
                pack.indexedCount++;
                pack.indexedBytes = Math.addExact(pack.indexedBytes, entry.getSize());
            }
            pack.entries.add(entry);
        }

        for (Map.Entry<String, Pack> item : packs.entrySet()) {
            Pack pack = item.getValue();
            if (pack.indexedCount != pack.count || pack.indexedBytes != pack.bytes) {
                throw new ImportException(R.string.library_archive_missing_files, item.getKey());
            }
        }
        return packs;
    }

    private static Map<String, Pack> indexOriginalSwordTwo(ZipFile zip) throws IOException {
        ZipArchiveEntry program = zip.getEntry("SWD2.EXE");
        ZipArchiveEntry engine = zip.getEntry("RPG.EXE");
        if (program == null || engine == null || program.getSize() <= 0 || engine.getSize() <= 0) {
            throw new ImportException(R.string.library_manifest_missing);
        }
        Pack pack = new Pack(0, 0, true);
        Set<String> paths = new TreeSet<>(String.CASE_INSENSITIVE_ORDER);
        for (Enumeration<ZipArchiveEntry> entries = zip.getEntries(); entries.hasMoreElements(); ) {
            checkInterrupted();
            ZipArchiveEntry entry = entries.nextElement();
            String name = entry.getName();
            String path = entry.isDirectory() ? name.substring(0, name.length() - 1) : name;
            validateZipPath(path.split("/", -1), name);
            if (!paths.add(path) || entry.isUnixSymlink() || entry.getSize() < 0) {
                throw new IOException("Invalid ZIP entry: " + name);
            }
            // The old Ready launcher copied the flat archive to C:\SWD2. Stage it there directly.
            if (!path.equalsIgnoreCase("PLAY.BAT")) {
                pack.entries.add(entry);
            }
        }
        return Collections.singletonMap(ORIGINAL_SWORD_TWO, pack);
    }

    private static void validateZipPath(String[] parts, String name) throws IOException {
        for (String part : parts) {
            if (part.isEmpty() || part.equals(".") || part.equals("..") || part.indexOf('\\') >= 0
                    || part.indexOf(':') >= 0 || part.indexOf('\0') >= 0) {
                throw new IOException("Invalid ZIP entry path: " + name);
            }
        }
    }

    private void checkCompatibility(JSONObject manifest) throws IOException, JSONException {
        if (!catalog.get("formatVersion").equals(manifest.get("formatVersion"))
                || !catalog.get("libraryVersion").equals(manifest.get("libraryVersion"))) {
            throw new ImportException(R.string.library_incompatible);
        }
    }

    private static JSONObject readManifest(InputStream input) throws IOException, JSONException {
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        for (int count; (count = input.read(buffer)) != -1; ) {
            if (output.size() + count > MAX_MANIFEST_SIZE) {
                throw new IOException("Game library manifest is too large");
            }
            output.write(buffer, 0, count);
        }
        return new JSONObject(new String(output.toByteArray(), StandardCharsets.UTF_8));
    }

    private static boolean installGame(Path source, Path destination, Path backup) throws IOException {
        if (!Files.exists(destination, LinkOption.NOFOLLOW_LINKS)) {
            Files.move(source, destination, StandardCopyOption.ATOMIC_MOVE);
            return false;
        }
        Files.walkFileTree(source, new SimpleFileVisitor<Path>() {
            @Override
            public FileVisitResult preVisitDirectory(Path folder, BasicFileAttributes attrs) throws IOException {
                Path target = destination.resolve(source.relativize(folder));
                if (!Files.isDirectory(target, LinkOption.NOFOLLOW_LINKS)) {
                    Files.createDirectory(target);
                }
                return FileVisitResult.CONTINUE;
            }

            @Override
            public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
                Path relative = source.relativize(file);
                Path target = destination.resolve(relative);
                if (Files.exists(target, LinkOption.NOFOLLOW_LINKS)) {
                    if (!Files.isRegularFile(target, LinkOption.NOFOLLOW_LINKS)) {
                        throw new IOException("The game file path is occupied: " + target);
                    }
                    Path saved = backup.resolve(relative);
                    Files.createDirectories(saved.getParent());
                    Files.move(target, saved, StandardCopyOption.ATOMIC_MOVE);
                }
                Files.move(file, target, StandardCopyOption.ATOMIC_MOVE);
                return FileVisitResult.CONTINUE;
            }
        });
        return Files.isDirectory(backup);
    }

    private void finishStaging(Path stage, Path games) throws IOException {
        Path replaced = stage.resolve(REPLACED);
        if (Files.isDirectory(replaced, LinkOption.NOFOLLOW_LINKS)) {
            // If a replacement was interrupted between the two moves, put its original back.
            Files.walkFileTree(replaced, new SimpleFileVisitor<Path>() {
                @Override
                public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
                    Path target = games.resolve(replaced.relativize(file));
                    if (Files.notExists(target, LinkOption.NOFOLLOW_LINKS)) {
                        Files.move(file, target, StandardCopyOption.ATOMIC_MOVE);
                    }
                    return FileVisitResult.CONTINUE;
                }
            });
            Path history = Files.createDirectories(root.toPath().resolve("backups"));
            Path backup = Files.createTempDirectory(history, "import-");
            Files.move(replaced, backup.resolve(GAMES), StandardCopyOption.ATOMIC_MOVE);
        }
        deleteStaging(stage);
    }

    private static void deleteStaging(Path stage) throws IOException {
        if (!Files.exists(stage, LinkOption.NOFOLLOW_LINKS)) {
            return;
        }
        Files.walkFileTree(stage, new SimpleFileVisitor<Path>() {
            @Override
            public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
                Files.delete(file);
                return FileVisitResult.CONTINUE;
            }

            @Override
            public FileVisitResult postVisitDirectory(Path directory, IOException error) throws IOException {
                if (error != null) {
                    throw error;
                }
                Files.delete(directory);
                return FileVisitResult.CONTINUE;
            }
        });
    }

    private static void checkInterrupted() throws InterruptedIOException {
        if (Thread.currentThread().isInterrupted()) {
            throw new InterruptedIOException("Game library import cancelled");
        }
    }

    private static final class Pack {
        final int count;
        final long bytes;
        final boolean originalSwordTwo;
        final List<ZipArchiveEntry> entries = new ArrayList<>();
        final List<ZipArchiveEntry> selected = new ArrayList<>();
        int indexedCount;
        long indexedBytes;
        boolean writeLauncher;

        Pack(int count, long bytes, boolean originalSwordTwo) {
            this.count = count;
            this.bytes = bytes;
            this.originalSwordTwo = originalSwordTwo;
        }

        String relativePath(ZipArchiveEntry entry, String game) {
            return originalSwordTwo ? "SWD2/" + entry.getName()
                    : entry.getName().substring(GAMES.length() + game.length() + 2);
        }

        boolean hasWork() {
            return writeLauncher || !selected.isEmpty();
        }
    }

    interface OverwriteConfirmation {
        Set<String> confirm(List<String> games) throws InterruptedIOException;
    }

    static final class ImportResult {
        final int imported;
        final int overwritten;
        final int skipped;

        ImportResult(int imported, int overwritten, int skipped) {
            this.imported = imported;
            this.overwritten = overwritten;
            this.skipped = skipped;
        }
    }

    static final class ImportException extends IOException {
        final int message;
        final Object[] arguments;

        ImportException(int message, Object... arguments) {
            this.message = message;
            this.arguments = arguments;
        }
    }
}
