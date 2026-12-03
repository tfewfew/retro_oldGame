package com.retrooldgame.games.pal3;

import android.app.Activity;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.RuntimeApp;

public final class PalThree {
    private static final RuntimeApp PAL3 = new RuntimeApp("com.Jackil.PAL3");

    private PalThree() {
    }

    public static int status(Activity activity) {
        return PAL3.getLaunchIntent(activity) == null ? R.string.pal3_runtime_needed : R.string.pal3_ready;
    }

    public static void open(Activity activity) {
        Intent launcher = PAL3.getLaunchIntent(activity);
        if (launcher == null) {
            RuntimeApp.showMissing(activity, R.string.pal3_title, R.string.pal3_runtime_install);
        } else {
            RuntimeApp.launch(activity, launcher);
        }
    }
}
