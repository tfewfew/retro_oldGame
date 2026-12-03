package com.retrooldgame.launcher;

import android.content.Context;
import android.net.Uri;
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
import java.nio.file.FileVisitResult;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.SimpleFileVisitor;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.IntConsumer;
import java.util.zip.CRC32;
import org.apache.commons.compress.archivers.zip.ZipArchiveEntry;
import org.apache.commons.compress.archivers.zip.ZipFile;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

final class GameLibrary {
    private static final String MANIFEST = "manifest.json";
    private static final String GAMES = "games";
    private static final String INITIALIZED = ".initialized";
    private static final String STAGING = ".import";
    private static final int MAX_MANIFEST_SIZE = 64 * 1024;
    private static final Object IMPORT_LOCK = new Object();

    private final Context context;
    private final JSONObject catalog;
    private final File root;

    GameLibrary(Context context) {
        this.context = context.getApplicationContext();
        try (InputStream input = context.getAssets().open("game-library.json")) {
            catalog = readManifest(input);
        } catch (IOException | JSONException error) {
            throw new IllegalStateException("Could not read the APK game library catalog", error);
        }
        File storage = context.getExternalFilesDir(null);
        root = storage == null ? null : new File(storage, "game-library/v" + catalog.optInt("libraryVersion"));
    }

    boolean isInitialized() {
        return root != null && new File(root, INITIALIZED).isFile();
    }

    File directory(String game) {
        if (root == null) {
            return null;
        }
        File directory = new File(new File(root, GAMES), game);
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
        for (int i = 0; i < files.length(); i++) {
            String name = files.optString(i);
            File file = new File(staging, name);
            if (!file.isFile()) {
                file = new File(directory, name);
            }
            if (!file.isFile() || !file.canRead() || file.length() == 0
                    || (game.equals("tianzhihen") && !StartActivity.isGameObb(file))) {
                return false;
            }
        }
        return true;
    }

    ImportResult importZip(Uri uri, IntConsumer progress) throws IOException, JSONException {
        synchronized (IMPORT_LOCK) {
            if (root == null) {
                throw new ImportException(R.string.library_storage_unavailable);
            }
            Path games = Files.createDirectories(new File(root, GAMES).toPath());
            Path initialized = new File(root, INITIALIZED).toPath();
            Path stage = new File(root, STAGING).toPath();
            deleteStaging(stage);
            Files.createDirectory(stage);
            try {
                ImportResult result = readZip(uri, games, stage, progress);
                if (!Files.exists(initialized)) {
                    Files.createFile(initialized);
                }
                return result;
            } finally {
                deleteStaging(stage);
            }
        }
    }

    private ImportResult readZip(Uri uri, Path games, Path stage, IntConsumer progress)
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
                    return importEntries(zip, games, stage, progress);
                }
            }
            try (ZipFile zip = new ZipFile(input.getChannel(), "UTF-8")) {
                return importEntries(zip, games, stage, progress);
            }
        }
    }

    private ImportResult importEntries(ZipFile zip, Path games, Path stage, IntConsumer progress)
            throws IOException, JSONException {
        Map<String, Pack> packs = index(zip, games);
        long bytes = 0;
        for (Pack pack : packs.values()) {
            bytes = Math.addExact(bytes, pack.missingBytes);
        }
        if (bytes > root.getUsableSpace()) {
            throw new ImportException(R.string.library_no_space);
        }

        Path stagedGames = Files.createDirectory(stage.resolve(GAMES));
        long completed = 0;
        int lastPercent = -1;
        int imported = 0;
        byte[] buffer = new byte[128 * 1024];
        for (Map.Entry<String, Pack> item : packs.entrySet()) {
            String game = item.getKey();
            Pack pack = item.getValue();
            if (pack.missing.isEmpty()) {
                continue;
            }
            for (ZipArchiveEntry entry : pack.missing) {
                Path target = stagedGames.resolve(entry.getName().substring(GAMES.length() + 1));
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
            Path source = stagedGames.resolve(game);
            if (!hasData(games.resolve(game).toFile(), source.toFile(), game)) {
                throw new ImportException(R.string.library_archive_missing_files, game);
            }
            imported++;
        }

        checkInterrupted();
        for (Map.Entry<String, Pack> item : packs.entrySet()) {
            if (!item.getValue().missing.isEmpty()) {
                String game = item.getKey();
                installGame(stagedGames.resolve(game), games.resolve(game));
            }
        }
        return new ImportResult(imported, packs.size() - imported);
    }

    private Map<String, Pack> index(ZipFile zip, Path games) throws IOException, JSONException {
        ZipArchiveEntry header = zip.getEntry(MANIFEST);
        if (header == null || header.isUnixSymlink() || header.getSize() > MAX_MANIFEST_SIZE
                || !zip.canReadEntryData(header)) {
            throw new ImportException(R.string.library_manifest_missing);
        }
        JSONObject manifest;
        try (InputStream input = zip.getInputStream(header)) {
            manifest = readManifest(input);
        }
        if (!catalog.get("formatVersion").equals(manifest.get("formatVersion"))
                || !catalog.get("libraryVersion").equals(manifest.get("libraryVersion"))) {
            throw new ImportException(R.string.library_incompatible);
        }
        JSONObject declared = manifest.getJSONObject(GAMES);
        if (declared.length() == 0) {
            throw new ImportException(R.string.library_manifest_missing);
        }

        Map<String, Pack> packs = new LinkedHashMap<>();
        for (Iterator<String> iterator = declared.keys(); iterator.hasNext(); ) {
            String game = iterator.next();
            if (required(game) == null) {
                throw new ImportException(R.string.library_unknown_game, game);
            }
            JSONObject counts = declared.getJSONObject(game);
            Pack pack = new Pack(counts.getInt("files"), counts.getLong("bytes"));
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
            for (String part : parts) {
                if (part.isEmpty() || part.equals(".") || part.equals("..") || part.indexOf('\\') >= 0
                        || part.indexOf(':') >= 0 || part.indexOf('\0') >= 0) {
                    throw new IOException("Invalid ZIP entry path: " + name);
                }
            }
            if (parts.length == 2 && entry.isDirectory()) {
                continue;
            }
            Pack pack = packs.get(parts[1]);
            Path installed = games.resolve(path.substring(GAMES.length() + 1));
            if (entry.isDirectory()) {
                if (!Files.isDirectory(installed, LinkOption.NOFOLLOW_LINKS)) {
                    pack.missing.add(entry);
                }
                continue;
            }
            if (parts.length < 3 || entry.getSize() < 0 || !zip.canReadEntryData(entry)) {
                throw new IOException("Unsupported ZIP entry: " + name);
            }
            pack.indexedCount++;
            pack.indexedBytes = Math.addExact(pack.indexedBytes, entry.getSize());
            if (!Files.isRegularFile(installed, LinkOption.NOFOLLOW_LINKS)) {
                if (Files.exists(installed, LinkOption.NOFOLLOW_LINKS)) {
                    throw new IOException("The game file path is occupied: " + name);
                }
                pack.missing.add(entry);
                pack.missingBytes = Math.addExact(pack.missingBytes, entry.getSize());
            }
        }

        for (Map.Entry<String, Pack> item : packs.entrySet()) {
            String game = item.getKey();
            Pack pack = item.getValue();
            if (pack.indexedCount != pack.count || pack.indexedBytes != pack.bytes) {
                throw new ImportException(R.string.library_archive_missing_files, game);
            }
            if (pack.missing.isEmpty() && !hasData(games.resolve(game).toFile(), game)) {
                throw new ImportException(R.string.library_archive_missing_files, game);
            }
            JSONArray required = required(game);
            for (int i = 0; i < required.length(); i++) {
                ZipArchiveEntry file = zip.getEntry(GAMES + "/" + game + "/" + required.optString(i));
                if (file == null || file.getSize() <= 0) {
                    throw new ImportException(R.string.library_archive_missing_files, game);
                }
            }
        }
        return packs;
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

    private static void installGame(Path source, Path destination) throws IOException {
        if (!Files.exists(destination, LinkOption.NOFOLLOW_LINKS)) {
            Files.move(source, destination, StandardCopyOption.ATOMIC_MOVE);
            return;
        }
        // Repair missing files without replacing existing data or saves.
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
                Path target = destination.resolve(source.relativize(file));
                if (!Files.exists(target, LinkOption.NOFOLLOW_LINKS)) {
                    Files.move(file, target);
                }
                return FileVisitResult.CONTINUE;
            }
        });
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
        final List<ZipArchiveEntry> missing = new ArrayList<>();
        int indexedCount;
        long indexedBytes;
        long missingBytes;

        Pack(int count, long bytes) {
            this.count = count;
            this.bytes = bytes;
        }
    }

    static final class ImportResult {
        final int imported;
        final int skipped;

        ImportResult(int imported, int skipped) {
            this.imported = imported;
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
