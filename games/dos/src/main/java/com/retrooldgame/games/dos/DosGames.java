package com.retrooldgame.games.dos;

import android.app.Activity;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.GameInput;
import java.io.File;

public final class DosGames {
    private DosGames() {
    }

    public static void open(Activity activity, String game, File directory, int[] bindings) {
        Intent intent = new Intent().setClassName(activity, "com.whereq.dosbox.RetroDosActivity");
        intent.putExtra("retro.dos.game", game);
        intent.putExtra("retro.dos.directory", directory.getAbsolutePath());
        intent.putExtra(GameInput.EXTRA_BINDINGS, bindings);
        activity.startActivity(intent);
    }
}
