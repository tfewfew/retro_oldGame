package com.retrooldgame.engines.androidruntimes;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;

public final class RuntimeApp {
    private final String packageName;

    public RuntimeApp(String packageName) {
        this.packageName = packageName;
    }

    public String getPackageName() {
        return packageName;
    }

    public Intent getLaunchIntent(Activity activity) {
        return activity.getPackageManager().getLaunchIntentForPackage(packageName);
    }

    public static void showMissing(Activity activity, int title, int message) {
        new AlertDialog.Builder(activity)
                .setTitle(title)
                .setMessage(message)
                .setPositiveButton(android.R.string.ok, null)
                .show();
    }

    public static void launch(Activity activity, Intent intent) {
        try {
            activity.startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException error) {
            showCannotOpen(activity);
        }
    }

    public static void showCannotOpen(Activity activity) {
        new AlertDialog.Builder(activity)
                .setMessage(R.string.runtime_cannot_open)
                .setPositiveButton(android.R.string.ok, null)
                .show();
    }
}
