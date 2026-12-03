package com.retrooldgame.games.dos;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import com.retrooldgame.engines.androidruntimes.RuntimeApp;

public final class DosGames {
    public static final int IMPORT_REQUEST = 31;

    private static final String ZIP_MIME_TYPE = "application/zip";
    private static final RuntimeApp DOSBOX = new RuntimeApp("com.whereq.dosbox");

    private DosGames() {
    }

    public static int status(Activity activity) {
        return DOSBOX.getLaunchIntent(activity) == null ? R.string.dos_runtime_needed : R.string.dos_ready;
    }

    public static void open(Activity activity, int title) {
        Intent launcher = DOSBOX.getLaunchIntent(activity);
        if (launcher == null) {
            RuntimeApp.showMissing(activity, title, R.string.dos_runtime_install);
            return;
        }
        new AlertDialog.Builder(activity)
                .setTitle(title)
                .setMessage(R.string.dos_import_help)
                .setNeutralButton(android.R.string.cancel, null)
                .setNegativeButton(R.string.dos_open_runtime, (dialog, which) ->
                        RuntimeApp.launch(activity, launcher))
                .setPositiveButton(R.string.dos_import_zip, (dialog, which) ->
                        selectArchive(activity))
                .show();
    }

    public static void importArchive(Activity activity, Uri archive) {
        Intent view = new Intent(Intent.ACTION_VIEW);
        view.setDataAndType(archive, ZIP_MIME_TYPE);
        view.setPackage(DOSBOX.getPackageName());
        // DOSBox relaunches its own task when the imported bundle starts.
        view.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
        RuntimeApp.launch(activity, view);
    }

    private static void selectArchive(Activity activity) {
        Intent pick = new Intent(Build.VERSION.SDK_INT >= 19
                ? Intent.ACTION_OPEN_DOCUMENT : Intent.ACTION_GET_CONTENT);
        pick.addCategory(Intent.CATEGORY_OPENABLE);
        pick.setType(ZIP_MIME_TYPE);
        try {
            activity.startActivityForResult(pick, IMPORT_REQUEST);
        } catch (ActivityNotFoundException error) {
            RuntimeApp.showCannotOpen(activity);
        }
    }
}
