package com.retrooldgame.games.pal1;

import android.app.Activity;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.GameInput;
import com.sdlpal.sdlpal.PalActivity;
import java.io.File;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

public final class PalOne {
    private PalOne() {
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

    public static void open(Activity activity, File directory, int[] bindings) {
        Intent intent = new Intent(activity, PalActivity.class);
        intent.putExtra(PalActivity.GAME_DIRECTORY, directory.getAbsolutePath());
        intent.putExtra(GameInput.EXTRA_BINDINGS, bindings);
        activity.startActivity(intent);
    }

}
