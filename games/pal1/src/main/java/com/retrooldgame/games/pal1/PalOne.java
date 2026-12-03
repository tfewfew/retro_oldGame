package com.retrooldgame.games.pal1;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageManager;
import com.retrooldgame.engines.androidruntimes.RuntimeApp;
import java.util.ArrayList;
import java.util.List;

public final class PalOne {
    private static final String DOS_PACKAGE = "com.softstar.sdlpal";
    private static final String EDITION_98_PACKAGE = "com.softstar.sdlpal98";
    private static final RuntimeApp SDLPAL = new RuntimeApp("com.sdlpal.sdlpal");

    private PalOne() {
    }

    public static int status(Activity activity) {
        PackageManager packages = activity.getPackageManager();
        boolean installed = SDLPAL.getLaunchIntent(activity) != null
                || packages.getLaunchIntentForPackage(DOS_PACKAGE) != null
                || packages.getLaunchIntentForPackage(EDITION_98_PACKAGE) != null;
        return installed ? R.string.pal1_ready : R.string.pal1_runtime_needed;
    }

    public static void open(Activity activity) {
        List<CharSequence> labels = new ArrayList<>();
        List<Intent> installed = installedVersions(activity, labels);
        if (installed.size() == 1) {
            RuntimeApp.launch(activity, installed.get(0));
        } else if (!installed.isEmpty()) {
            new AlertDialog.Builder(activity)
                    .setTitle(R.string.pal1_select_installed)
                    .setItems(labels.toArray(new CharSequence[0]), (dialog, which) ->
                            RuntimeApp.launch(activity, installed.get(which)))
                    .show();
        } else {
            RuntimeApp.showMissing(activity, R.string.pal1_name, R.string.pal1_runtime_install);
        }
    }

    private static List<Intent> installedVersions(Activity activity, List<CharSequence> labels) {
        List<Intent> installed = new ArrayList<>();
        addInstalled(activity, installed, labels, R.string.pal1_community,
                SDLPAL.getLaunchIntent(activity));
        addInstalled(activity, installed, labels, R.string.pal1_dos,
                activity.getPackageManager().getLaunchIntentForPackage(DOS_PACKAGE));
        addInstalled(activity, installed, labels, R.string.pal1_98,
                activity.getPackageManager().getLaunchIntentForPackage(EDITION_98_PACKAGE));
        return installed;
    }

    private static void addInstalled(Activity activity, List<Intent> installed,
            List<CharSequence> labels, int label, Intent launcher) {
        if (launcher != null) {
            labels.add(activity.getText(label));
            installed.add(launcher);
        }
    }
}
