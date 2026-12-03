package com.retrooldgame.games.windows;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Environment;
import android.text.InputType;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import com.retrooldgame.engines.androidruntimes.GameInput;
import java.io.File;
import java.util.Locale;

public final class WindowsGames {
    private static final String PREFERENCES = "windows_game_paths";

    private WindowsGames() {
    }

    public static int status(Activity activity, String game) {
        return isExecutable(getExecutable(activity, game))
                ? R.string.windows_ready : R.string.windows_shortcut_needed;
    }

    public static void open(Activity activity, int title, String game, int[] bindings) {
        File executable = getExecutable(activity, game);
        if (isExecutable(executable)) {
            launch(activity, executable, bindings);
        } else {
            configure(activity, title, game, bindings);
        }
    }

    public static void configure(Activity activity, int title, String game, int[] bindings) {
        SharedPreferences settings = activity.getSharedPreferences(PREFERENCES, Activity.MODE_PRIVATE);
        EditText path = new EditText(activity);
        path.setSingleLine(true);
        path.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI
                | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        path.setImeOptions(EditorInfo.IME_FLAG_NO_EXTRACT_UI);
        path.setHint(R.string.windows_shortcut_hint);
        path.setText(getExecutable(activity, game).getPath());

        FrameLayout wrapper = new FrameLayout(activity);
        int inset = (int) (16 * activity.getResources().getDisplayMetrics().density);
        wrapper.setPadding(inset, 0, inset, 0);
        wrapper.addView(path);
        AlertDialog picker = new AlertDialog.Builder(activity)
                .setTitle(title)
                .setMessage(R.string.windows_config_help)
                .setView(wrapper)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.windows_launch_shortcut, null)
                .create();
        picker.setOnShowListener(dialog -> picker.getButton(AlertDialog.BUTTON_POSITIVE)
                .setOnClickListener(button -> {
                    File executable = new File(path.getText().toString().trim());
                    if (!isExecutable(executable)) {
                        path.setError(activity.getString(R.string.windows_invalid_shortcut));
                        return;
                    }
                    settings.edit().putString(game, executable.getAbsolutePath()).apply();
                    picker.dismiss();
                    launch(activity, executable, bindings);
                }));
        picker.show();
    }

    private static File getExecutable(Activity activity, String game) {
        SharedPreferences settings = activity.getSharedPreferences(PREFERENCES, Activity.MODE_PRIVATE);
        String chosen = settings.getString(game, null);
        if (chosen != null) {
            return new File(chosen);
        }
        File root = new File(Environment.getExternalStoragePublicDirectory(
                Environment.DIRECTORY_DOWNLOADS), "RetroOldGame");
        switch (game) {
            case "new_pal": return new File(root, "NewPAL/Palgame.exe");
            case "twin_heroes": return new File(root, "TTH1DVD/TTHDVD.exe");
            case "twin_heroes_2": return new File(root, "TTH2/TTH2Chs.exe");
            case "twin_heroes_3":
            case "twin_heroes_3_moon": return new File(root, "TTH3DVD/Tth3SP.exe");
            case "twin_heroes_prequel": return new File(root, "TTHZ/TTHZ.exe");
            case "handkerchief": return new File(root, "HDKWIN/HDKWIN.EXE");
            default: return root;
        }
    }

    private static boolean isExecutable(File path) {
        return path.isAbsolute() && path.isFile() && path.canRead()
                && path.getName().toLowerCase(Locale.ROOT).endsWith(".exe");
    }

    private static void launch(Activity activity, File executable, int[] bindings) {
        Intent intent = new Intent().setClassName(activity, "com.winlator.RetroWineActivity");
        intent.putExtra("retro.windows.executable", executable.getAbsolutePath());
        intent.putExtra(GameInput.EXTRA_PENDING_BINDINGS, bindings);
        activity.startActivity(intent);
    }
}
