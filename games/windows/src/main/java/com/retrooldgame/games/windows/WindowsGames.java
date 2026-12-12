package com.retrooldgame.games.windows;

import android.app.Activity;
import android.content.Intent;
import com.retrooldgame.engines.androidruntimes.ContainerInput;
import com.retrooldgame.engines.androidruntimes.GameInput;
import com.winlator.RetroWineActivity;
import java.io.File;

public final class WindowsGames {
    private WindowsGames() {
    }

    public static void open(Activity activity, File executable, File library, int[] bindings, int[] shortcuts) {
        Intent intent = new Intent(activity, RetroWineActivity.class);
        intent.putExtra(RetroWineActivity.EXECUTABLE, executable.getAbsolutePath());
        intent.putExtra(RetroWineActivity.LIBRARY, library.getAbsolutePath());
        intent.putExtra(GameInput.EXTRA_PENDING_BINDINGS, bindings);
        intent.putExtra(ContainerInput.EXTRA_SHORTCUTS, shortcuts);
        activity.startActivity(intent);
    }
}
