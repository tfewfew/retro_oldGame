package com.softstar.swd3e;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Environment;
import android.util.Log;
import com.retrooldgame.engines.androidruntimes.GameInput;
import java.io.File;
import java.io.IOException;

public class StartActivity extends Activity {
    private static final int OBB_VERSION = 56;
    private static final long OBB_SIZE = 1600816324L;
    private static final String VERIFIED_MODIFIED = "VerifiedOBBModifiedTime";

    private AsyncTask<Void, Void, Boolean> verification;
    private ProgressDialog progress;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        jnihelp.getSettings(getApplicationContext());
        File archive = findObb();
        if (archive == null) {
            showError(R.string.obb_missing);
            return;
        }

        SharedPreferences settings = getSharedPreferences(jnihelp.GameID, MODE_PRIVATE);
        long modified = archive.lastModified();
        if (archive.getAbsolutePath().equals(jnihelp.APKX)
                && modified > 0 && modified == settings.getLong(VERIFIED_MODIFIED, -1)) {
            startGame(archive);
            return;
        }
        verifyObb(archive, modified, settings);
    }

    private File findObb() {
        String name = "main." + OBB_VERSION + "." + getPackageName() + ".obb";
        File obbDir = getObbDir();
        if (obbDir != null) {
            File official = new File(obbDir, name);
            if (isGameObb(official)) {
                return official;
            }
        }
        File previous = new File(jnihelp.APKX);
        if (isGameObb(previous)) {
            return previous;
        }
        File downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        File found = findInDirectory(downloads, name);
        if (found != null) {
            return found;
        }
        for (String path : jnihelp.getTrueSDCardPath(0.0f, false, false)) {
            File root = new File(path);
            found = findInDirectory(root, name);
            if (found == null) {
                found = findInDirectory(new File(root, Environment.DIRECTORY_DOWNLOADS), name);
            }
            if (found != null) {
                return found;
            }
        }
        return null;
    }

    private static File findInDirectory(File root, String name) {
        File inGameFolder = new File(new File(root, jnihelp.GameID), name);
        if (isGameObb(inGameFolder)) {
            return inGameFolder;
        }
        File direct = new File(root, name);
        return isGameObb(direct) ? direct : null;
    }

    private static boolean isGameObb(File file) {
        return file.isFile() && file.canRead() && file.length() == OBB_SIZE;
    }

    private void verifyObb(File archive, long modified, SharedPreferences settings) {
        progress = new ProgressDialog(this);
        progress.setMessage(getString(R.string.obb_verifying));
        progress.setOnCancelListener(dialog -> finish());
        progress.show();
        verification = new AsyncTask<Void, Void, Boolean>() {
            @Override
            protected Boolean doInBackground(Void... ignored) {
                try {
                    ObbArchive.verify(archive);
                    return isGameObb(archive) && archive.lastModified() == modified;
                } catch (IOException error) {
                    Log.w("GameOBB", "OBB verification stopped", error);
                    return false;
                }
            }

            @Override
            protected void onPostExecute(Boolean valid) {
                progress.dismiss();
                if (isFinishing()) {
                    return;
                }
                if (valid) {
                    settings.edit().putLong(VERIFIED_MODIFIED, modified).apply();
                    startGame(archive);
                } else {
                    showError(R.string.obb_invalid);
                }
            }
        };
        verification.execute();
    }

    private void startGame(File archive) {
        jnihelp.APKX = archive.getAbsolutePath();
        jnihelp.InstalledAPKX = OBB_VERSION;
        jnihelp.setSettings();
        startActivity(new Intent(this, SDLActivity.class)
                .putExtra(GameInput.EXTRA_BINDINGS, getIntent().getIntArrayExtra(GameInput.EXTRA_PENDING_BINDINGS)));
        finish();
    }

    private void showError(int message) {
        new AlertDialog.Builder(this)
                .setTitle(R.string.text_error)
                .setMessage(message)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                .setOnCancelListener(dialog -> finish())
                .show();
    }

    @Override
    protected void onDestroy() {
        if (verification != null) {
            verification.cancel(true);
        }
        if (progress != null) {
            progress.dismiss();
        }
        super.onDestroy();
    }
}
