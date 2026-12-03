package com.retrooldgame.games.dos;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.GameInput;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Environment;
import android.util.Log;
import android.widget.TextView;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.FileVisitResult;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.SimpleFileVisitor;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

public final class DosDataActivity extends Activity {
    static final String GAME = "retro.dos.game";
    static final String TITLE = "retro.dos.title";
    static final String ARCHIVES = "retro.dos.archives";
    private static final int PICK_ARCHIVE = 1;

    private File gameDirectory;
    private AsyncTask<Void, Void, Boolean> importTask;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        File root = getExternalFilesDir("dos");
        String game = getIntent().getStringExtra(GAME);
        if (root == null || game == null || !game.matches("[a-z0-9]+")) {
            showError();
            return;
        }
        gameDirectory = new File(root, "swd2".equals(game) ? "swd2-gold" : game);
        if (hasLauncher(gameDirectory)) {
            launch();
            return;
        }
        File downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        String[] archives = getIntent().getStringArrayExtra(ARCHIVES);
        if (archives != null) {
            for (String name : archives) {
                File archive = new File(downloads, name);
                if (archive.isFile() && archive.canRead()) {
                    importArchive(Uri.fromFile(archive));
                    return;
                }
            }
        }
        new AlertDialog.Builder(this)
                .setTitle(getIntent().getStringExtra(TITLE))
                .setMessage(R.string.dos_import_help)
                .setPositiveButton(R.string.dos_import_zip, (dialog, which) -> chooseArchive())
                .setNegativeButton(android.R.string.cancel, (dialog, which) -> finish())
                .setOnCancelListener(dialog -> finish())
                .show();
    }

    private void chooseArchive() {
        Intent picker = new Intent(Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE).setType("application/zip");
        try {
            startActivityForResult(picker, PICK_ARCHIVE);
        } catch (ActivityNotFoundException error) {
            showError();
        }
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request == PICK_ARCHIVE) {
            if (result == RESULT_OK && data != null && data.getData() != null) {
                importArchive(data.getData());
            } else {
                finish();
            }
        }
    }

    private void importArchive(Uri uri) {
        TextView progress = new TextView(this);
        progress.setText(R.string.dos_importing);
        progress.setGravity(android.view.Gravity.CENTER);
        setContentView(progress);
        importTask = new AsyncTask<Void, Void, Boolean>() {
            @Override
            protected Boolean doInBackground(Void... ignored) {
                try {
                    return extractArchive(uri);
                } catch (IOException | SecurityException error) {
                    Log.w("RetroDOS", "Could not import DOS data", error);
                    return false;
                }
            }

            @Override
            protected void onPostExecute(Boolean imported) {
                if (imported) {
                    launch();
                } else {
                    showError();
                }
            }
        };
        importTask.execute();
    }

    private boolean extractArchive(Uri uri) throws IOException {
        Path staging = Files.createTempDirectory(gameDirectory.getParentFile().toPath(), ".import-");
        try (InputStream stream = getContentResolver().openInputStream(uri)) {
            if (stream == null) {
                return false;
            }
            try (ZipInputStream archive = new ZipInputStream(stream, java.nio.charset.Charset.forName("CP437"))) {
                byte[] buffer = new byte[64 * 1024];
                for (ZipEntry entry; (entry = archive.getNextEntry()) != null; ) {
                    Path target = staging.resolve(entry.getName().replace('\\', '/')).normalize();
                    if (!target.startsWith(staging) || target.equals(staging)) {
                        throw new IOException("Archive entry is outside the game directory");
                    }
                    if (entry.isDirectory()) {
                        Files.createDirectories(target);
                    } else {
                        Files.createDirectories(target.getParent());
                        try (java.io.OutputStream output = Files.newOutputStream(target)) {
                            for (int count; (count = archive.read(buffer)) != -1; ) {
                                if (Thread.currentThread().isInterrupted()) {
                                    return false;
                                }
                                output.write(buffer, 0, count);
                            }
                        }
                    }
                }
            }
            if (!hasLauncher(staging.toFile())) {
                return false;
            }
            Files.move(staging, gameDirectory.toPath());
            return true;
        } finally {
            if (Files.isDirectory(staging)) {
                Files.walkFileTree(staging, new SimpleFileVisitor<Path>() {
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
        }
    }

    private static boolean hasLauncher(File directory) {
        File[] scripts = directory.listFiles(file -> file.isFile() && "PLAY.BAT".equalsIgnoreCase(file.getName()));
        return scripts != null && scripts.length > 0;
    }

    private void launch() {
        Intent intent = new Intent().setClassName(this, "com.whereq.dosbox.RetroDosActivity");
        intent.putExtra("retro.dos.directory", gameDirectory.getAbsolutePath());
        intent.putExtra(GAME, getIntent().getStringExtra(GAME));
        intent.putExtra(GameInput.EXTRA_BINDINGS, getIntent().getIntArrayExtra(GameInput.EXTRA_PENDING_BINDINGS));
        startActivity(intent);
        finish();
    }

    private void showError() {
        new AlertDialog.Builder(this)
                .setMessage(R.string.dos_import_failed)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                .setOnCancelListener(dialog -> finish())
                .show();
    }

    @Override
    protected void onDestroy() {
        if (importTask != null) {
            importTask.cancel(true);
        }
        super.onDestroy();
    }
}
