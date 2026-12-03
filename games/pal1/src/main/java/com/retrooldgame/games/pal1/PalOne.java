package com.retrooldgame.games.pal1;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.os.Environment;
import android.text.InputType;
import android.widget.EditText;
import com.retrooldgame.engines.androidruntimes.GameInput;
import com.sdlpal.sdlpal.PalActivity;
import java.io.File;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

public final class PalOne {
    private static final String SETTINGS = "pal1";
    private static final String GAME_DIRECTORY = "game_directory";

    private PalOne() {
    }

    public static int status(Activity activity) {
        return hasGameData(getGameDirectory(activity))
                ? R.string.pal1_local_ready : R.string.pal1_local_data_needed;
    }

    public static void open(Activity activity, int[] bindings) {
        File directory = getGameDirectory(activity);
        if (hasGameData(directory)) {
            launchGame(activity, directory, bindings);
        } else {
            configure(activity, bindings);
        }
    }

    public static void configure(Activity activity, int[] bindings) {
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
                    launchGame(activity, directory, bindings);
                }));
        dialog.show();
    }

    private static File getGameDirectory(Activity activity) {
        File downloads = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
        String localPath = new File(downloads, "PalDos1Data").getPath();
        return new File(activity.getSharedPreferences(SETTINGS, Activity.MODE_PRIVATE)
                .getString(GAME_DIRECTORY, localPath));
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

    private static void launchGame(Activity activity, File directory, int[] bindings) {
        Intent intent = new Intent(activity, PalActivity.class);
        intent.putExtra(PalActivity.GAME_DIRECTORY, directory.getAbsolutePath());
        intent.putExtra(GameInput.EXTRA_BINDINGS, bindings);
        activity.startActivity(intent);
    }

}
