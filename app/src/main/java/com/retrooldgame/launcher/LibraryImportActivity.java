package com.retrooldgame.launcher;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.util.Log;
import android.view.Gravity;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import org.json.JSONException;

public final class LibraryImportActivity extends Activity {
    private static final int PICK_ZIP = 1;
    private boolean picking;
    private AsyncTask<Void, Integer, GameLibrary.ImportResult> task;
    private ProgressBar progress;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (state != null && state.getBoolean("picking")) {
            picking = true;
        } else {
            chooseZip();
        }
    }

    @Override
    protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        state.putBoolean("picking", picking);
    }

    private void chooseZip() {
        if (!new GameLibrary(this).hasConfiguredDirectory()) {
            new AlertDialog.Builder(this)
                    .setTitle(R.string.library_import_button)
                    .setMessage(R.string.library_directory_required)
                    .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                    .setOnCancelListener(dialog -> finish())
                    .show();
            return;
        }
        Intent picker = new Intent(Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .setType("*/*")
                .putExtra(Intent.EXTRA_MIME_TYPES, new String[]{
                        "application/zip", "application/x-zip-compressed", "application/octet-stream"
                });
        try {
            picking = true;
            startActivityForResult(picker, PICK_ZIP);
        } catch (ActivityNotFoundException error) {
            picking = false;
            showResult(getString(R.string.library_picker_unavailable), false);
        }
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request == PICK_ZIP) {
            picking = false;
            if (result == RESULT_OK && data != null && data.getData() != null) {
                startImport(data.getData());
            } else {
                finish();
            }
        }
    }

    private void startImport(Uri uri) {
        LinearLayout screen = new LinearLayout(this);
        screen.setOrientation(LinearLayout.VERTICAL);
        screen.setGravity(Gravity.CENTER);
        screen.setBackgroundColor(LibraryActivity.BACKGROUND);
        TextView label = new TextView(this);
        label.setText(R.string.library_importing);
        label.setTextColor(LibraryActivity.TITLE);
        label.setTextSize(20);
        screen.addView(label);
        progress = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progress.setIndeterminate(true);
        int width = Math.round(240 * getResources().getDisplayMetrics().density);
        screen.addView(progress, new LinearLayout.LayoutParams(width, LinearLayout.LayoutParams.WRAP_CONTENT));
        setContentView(screen);

        GameLibrary library = new GameLibrary(this);
        task = new AsyncTask<Void, Integer, GameLibrary.ImportResult>() {
            private String errorMessage;

            @Override
            protected GameLibrary.ImportResult doInBackground(Void... ignored) {
                try {
                    return library.importZip(uri, LibraryImportActivity.this::confirmOverwrite,
                            percent -> publishProgress(percent));
                } catch (GameLibrary.ImportException error) {
                    errorMessage = getString(error.message, error.arguments);
                } catch (IOException | JSONException | SecurityException | ArithmeticException error) {
                    Log.w("RetroGameLibrary", "Could not import the game library", error);
                    errorMessage = getString(R.string.library_import_failed);
                }
                return null;
            }

            @Override
            protected void onProgressUpdate(Integer... values) {
                progress.setIndeterminate(false);
                progress.setProgress(values[values.length - 1]);
            }

            @Override
            protected void onPostExecute(GameLibrary.ImportResult result) {
                task = null;
                if (!isFinishing() && !isDestroyed()) {
                    showResult(result == null ? errorMessage
                            : getString(R.string.library_import_complete,
                                    result.imported, result.overwritten, result.skipped), result != null);
                }
            }
        };
        task.execute();
    }

    private Set<String> confirmOverwrite(List<String> games) throws InterruptedIOException {
        Set<String> approved = new HashSet<>();
        CountDownLatch answered = new CountDownLatch(1);
        runOnUiThread(() -> {
            if (isFinishing() || isDestroyed()) {
                answered.countDown();
                return;
            }
            CharSequence[] titles = new CharSequence[games.size()];
            for (int i = 0; i < games.size(); i++) {
                titles[i] = getString(GameControls.get(games.get(i)).title);
            }
            AlertDialog.Builder dialog = new AlertDialog.Builder(this)
                    .setTitle(R.string.library_overwrite_title)
                    .setNegativeButton(R.string.library_overwrite_skip, (ignored, which) -> approved.clear())
                    .setOnCancelListener(ignored -> approved.clear());
            if (games.size() == 1) {
                dialog.setMessage(getString(R.string.library_overwrite_game, titles[0]))
                        .setPositiveButton(R.string.library_overwrite, (ignored, which) -> approved.add(games.get(0)));
            } else {
                dialog.setTitle(R.string.library_overwrite_choose)
                        .setMultiChoiceItems(titles, null, (ignored, index, checked) -> {
                            String game = games.get(index);
                            if (checked) {
                                approved.add(game);
                            } else {
                                approved.remove(game);
                            }
                        }).setPositiveButton(R.string.library_overwrite_selected, null);
            }
            AlertDialog prompt = dialog.create();
            prompt.setOnDismissListener(ignored -> answered.countDown());
            prompt.show();
        });
        try {
            answered.await();
        } catch (InterruptedException error) {
            Thread.currentThread().interrupt();
            throw new InterruptedIOException("Game library import cancelled");
        }
        return approved;
    }

    private void showResult(String message, boolean success) {
        AlertDialog.Builder dialog = new AlertDialog.Builder(this)
                .setTitle(R.string.library_import_button)
                .setMessage(message)
                .setPositiveButton(android.R.string.ok, (ignored, which) -> finish())
                .setOnCancelListener(ignored -> finish());
        if (!success) {
            dialog.setNegativeButton(R.string.library_choose_zip, (ignored, which) -> chooseZip());
        }
        dialog.show();
    }

    @Override
    public void onBackPressed() {
        if (task != null) {
            new AlertDialog.Builder(this)
                    .setMessage(R.string.library_cancel_import)
                    .setNegativeButton(android.R.string.cancel, null)
                    .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                    .show();
        } else {
            super.onBackPressed();
        }
    }

    @Override
    protected void onDestroy() {
        if (task != null) {
            task.cancel(true);
        }
        super.onDestroy();
    }
}
