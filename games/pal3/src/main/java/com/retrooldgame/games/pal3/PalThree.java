package com.retrooldgame.games.pal3;

import android.app.Activity;
import android.content.Intent;

public final class PalThree {
    private PalThree() {
    }

    public static int status(Activity activity) {
        return R.string.pal3_ready;
    }

    public static void open(Activity activity) {
        activity.startActivity(new Intent().setClassName(activity, "com.unity3d.player.UnityPlayerActivity"));
    }
}
