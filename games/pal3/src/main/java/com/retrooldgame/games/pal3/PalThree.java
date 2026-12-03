package com.retrooldgame.games.pal3;

import android.app.Activity;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.GameInput;

public final class PalThree {
    private PalThree() {
    }

    public static int status(Activity activity) {
        return R.string.pal3_ready;
    }

    public static void open(Activity activity, int[] bindings) {
        activity.startActivity(new Intent().setClassName(activity, "com.unity3d.player.UnityPlayerActivity")
                .putExtra(GameInput.EXTRA_BINDINGS, bindings));
    }
}
