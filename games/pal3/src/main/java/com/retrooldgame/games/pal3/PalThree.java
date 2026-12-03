package com.retrooldgame.games.pal3;

import android.app.Activity;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.EngineActivityFactory;
import com.retrooldgame.engines.androidruntimes.GameInput;
import java.io.File;

public final class PalThree {
    private PalThree() {
    }

    public static void open(Activity activity, File directory, int[] bindings) {
        activity.startActivity(new Intent().setClassName(activity, "com.unity3d.player.UnityPlayerActivity")
                .putExtra(EngineActivityFactory.EXTRA_PAL3_DIRECTORY, directory.getAbsolutePath())
                .putExtra(GameInput.EXTRA_BINDINGS, bindings));
    }
}
