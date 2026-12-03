package com.retrooldgame.games.dos;

import android.app.Activity;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.GameInput;

public final class DosGames {
    private DosGames() {
    }

    public static void open(Activity activity, String game, int title, int[] bindings, String... archiveNames) {
        Intent intent = new Intent(activity, DosDataActivity.class);
        intent.putExtra(DosDataActivity.GAME, game);
        intent.putExtra(DosDataActivity.TITLE, activity.getString(title));
        intent.putExtra(DosDataActivity.ARCHIVES, archiveNames);
        intent.putExtra(GameInput.EXTRA_PENDING_BINDINGS, bindings);
        activity.startActivity(intent);
    }
}
