package com.retrooldgame.games.pal1;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Environment;
import android.text.InputType;
import android.widget.EditText;
import com.retrooldgame.engines.androidruntimes.RuntimeApp;
import com.sdlpal.sdlpal.PalActivity;
import java.io.File;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

public final class PalOne {
    private static final String DOS_PACKAGE = "com.softstar.sdlpal";
    private static final String EDITION_98_PACKAGE = "com.softstar.sdlpal98";
    private static final RuntimeApp SDLPAL = new RuntimeApp("com.sdlpal.sdlpal");
    private static final String SETTINGS = "pal1";
    private static final String GAME_DIRECTORY = "game_directory";

    private PalOne() {
    }

    public static int status(Activity activity) {
        if (hasBundledRuntime()) {
            return hasGameData(getGameDirectory(activity))
                    ? R.string.pal1_local_ready : R.string.pal1_local_data_needed;
        }
        PackageManager packages = activity.getPackageManager();
        boolean installed = SDLPAL.getLaunchIntent(activity) != null
                || packages.getLaunchIntentForPackage(DOS_PACKAGE) != null
                || packages.getLaunchIntentForPackage(EDITION_98_PACKAGE) != null;
        return installed ? R.string.pal1_ready : R.string.pal1_runtime_needed;
    }

    public static void open(Activity activity) {
        if (hasBundledRuntime()) {
            File directory = getGameDirectory(activity);
            if (hasGameData(directory)) {
                launchGame(activity, directory);
            } else {
                configure(activity);
            }
            return;
        }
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

    public static void configure(Activity activity) {
        if (!hasBundledRuntime()) {
            open(activity);
            return;
        }
        EditText path = new EditText(activity);
        path.setSingleLine();
        path.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        path.setText(getGameDirectory(activity).getPath());
        AlertDialog dialog = new AlertDialog.Builder(activity)
                .setTitle(R.string.pal1_name)
                .setMessage(R.string.pal1_local_pick_directory)
                .setView(path)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.pal1_local_launch, null)
                .create();
        dialog.setOnShowListener(ignored -> dialog.getButton(AlertDialog.BUTTON_POSITIVE)
                .setOnClickListener(view -> {
                    File directory = new File(path.getText().toString().trim());
                    if (!hasGameData(directory)) {
                        path.setError(activity.getString(R.string.pal1_local_invalid_directory));
                        return;
                    }
                    activity.getSharedPreferences(SETTINGS, Activity.MODE_PRIVATE)
                            .edit().putString(GAME_DIRECTORY, directory.getAbsolutePath()).apply();
                    dialog.dismiss();
                    launchGame(activity, directory);
                }));
        dialog.show();
    }

    private static File getGameDirectory(Activity activity) {
        File downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        String localPath = new File(downloads, "PalDos1Data").getPath();
        return new File(activity.getSharedPreferences(SETTINGS, Activity.MODE_PRIVATE)
                .getString(GAME_DIRECTORY, localPath));
    }

    private static boolean hasBundledRuntime() {
        if (Build.VERSION.SDK_INT >= 21) {
            for (String abi : Build.SUPPORTED_ABIS) {
                if ("armeabi-v7a".equals(abi) || "arm64-v8a".equals(abi)) {
                    return true;
                }
            }
        }
        return false;
    }

    public static boolean hasGameData(File directory) {
        if (!directory.isAbsolute()) {
            return false;
        }
        File[] files = directory.listFiles();
        if (files == null) {
            return false;
        }
        Set<String> names = new HashSet<>();
        for (File file : files) {
            if (file.isFile() && file.canRead()) {
                names.add(file.getName().toLowerCase(Locale.ROOT));
            }
        }
        return names.contains("data.mkf") && names.contains("sss.mkf") && names.contains("word.dat");
    }

    private static void launchGame(Activity activity, File directory) {
        Intent intent = new Intent(activity, PalActivity.class);
        intent.putExtra(PalActivity.GAME_DIRECTORY, directory.getAbsolutePath());
        activity.startActivity(intent);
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
