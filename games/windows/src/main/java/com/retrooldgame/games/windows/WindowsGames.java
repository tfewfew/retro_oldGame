package com.retrooldgame.games.windows;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.text.InputType;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import com.retrooldgame.engines.androidruntimes.RuntimeApp;
import java.io.File;
import java.util.Locale;

public final class WindowsGames {
    private static final RuntimeApp BANNERLATOR = new RuntimeApp("com.winlator.banner");
    private static final String SHORTCUT_ACTIVITY = "com.winlator.star.XServerDisplayActivity";
    private static final String SHORTCUTS_PREFERENCES = "windows_game_shortcuts";

    private WindowsGames() {
    }

    public static int status(Activity activity, String game) {
        if (BANNERLATOR.getLaunchIntent(activity) == null) {
            return R.string.windows_runtime_needed;
        }
        return isShortcut(getShortcut(activity, game))
                ? R.string.windows_ready : R.string.windows_shortcut_needed;
    }

    public static void open(Activity activity, int title, String game) {
        Intent launcher = BANNERLATOR.getLaunchIntent(activity);
        if (launcher == null) {
            RuntimeApp.showMissing(activity, title, R.string.windows_runtime_install);
            return;
        }
        File shortcut = getShortcut(activity, game);
        if (isShortcut(shortcut)) {
            launchShortcut(activity, shortcut);
        } else {
            showShortcutDialog(activity, title, game, launcher);
        }
    }

    public static void configure(Activity activity, int title, String game) {
        Intent launcher = BANNERLATOR.getLaunchIntent(activity);
        if (launcher == null) {
            RuntimeApp.showMissing(activity, title, R.string.windows_runtime_install);
        } else {
            showShortcutDialog(activity, title, game, launcher);
        }
    }

    private static void showShortcutDialog(Activity activity, int title, String game, Intent launcher) {
        SharedPreferences settings = getSettings(activity);
        EditText path = new EditText(activity);
        path.setSingleLine(true);
        path.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI
                | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        path.setImeOptions(EditorInfo.IME_FLAG_FORCE_ASCII | EditorInfo.IME_FLAG_NO_EXTRACT_UI);
        path.setHint(R.string.windows_shortcut_hint);
        path.setText(settings.getString(game, ""));

        FrameLayout wrapper = new FrameLayout(activity);
        int inset = (int) (16 * activity.getResources().getDisplayMetrics().density);
        wrapper.setPadding(inset, 0, inset, 0);
        wrapper.addView(path);

        AlertDialog picker = new AlertDialog.Builder(activity)
                .setTitle(title)
                .setMessage(R.string.windows_config_help)
                .setView(wrapper)
                .setNegativeButton(android.R.string.cancel, null)
                .setNeutralButton(R.string.windows_open_runtime, (dialog, which) ->
                        RuntimeApp.launch(activity, launcher))
                .setPositiveButton(R.string.windows_launch_shortcut, null)
                .create();
        picker.setOnShowListener(dialog -> picker.getButton(AlertDialog.BUTTON_POSITIVE)
                .setOnClickListener(button -> {
                    File shortcut = new File(path.getText().toString().trim());
                    if (!isShortcut(shortcut)) {
                        path.setError(activity.getString(R.string.windows_invalid_shortcut));
                        return;
                    }
                    settings.edit().putString(game, shortcut.getAbsolutePath()).apply();
                    picker.dismiss();
                    launchShortcut(activity, shortcut);
                }));
        picker.show();
    }

    private static SharedPreferences getSettings(Activity activity) {
        return activity.getSharedPreferences(SHORTCUTS_PREFERENCES, Activity.MODE_PRIVATE);
    }

    private static File getShortcut(Activity activity, String game) {
        return new File(getSettings(activity).getString(game, ""));
    }

    private static boolean isShortcut(File shortcut) {
        return shortcut.isAbsolute() && shortcut.getName().toLowerCase(Locale.ROOT).endsWith(".desktop")
                && shortcut.isFile() && shortcut.canRead();
    }

    private static void launchShortcut(Activity activity, File shortcut) {
        Intent intent = new Intent(Intent.ACTION_MAIN);
        intent.setClassName(BANNERLATOR.getPackageName(), SHORTCUT_ACTIVITY);
        intent.putExtra("shortcut_path", shortcut.getAbsolutePath());
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        RuntimeApp.launch(activity, intent);
    }
}
