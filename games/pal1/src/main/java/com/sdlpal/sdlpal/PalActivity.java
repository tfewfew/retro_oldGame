package com.sdlpal.sdlpal;

import android.app.AlertDialog;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.InputDevice;
import android.view.KeyEvent;
import com.retrooldgame.games.pal1.PalOne;
import com.retrooldgame.games.pal1.R;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import org.libsdl.app.SDLActivity;

public final class PalActivity extends SDLActivity {
    public static final String GAME_DIRECTORY = "com.sdlpal.sdlpal.GAME_DIRECTORY";

    private static MediaPlayer mediaPlayer;
    private AlertDialog exitDialog;

    @Override
    protected String[] getLibraries() {
        return new String[]{"SDL3", "pal1"};
    }

    @Override
    public void loadLibraries() {
        String directory = getIntent().getStringExtra(GAME_DIRECTORY);
        if (directory == null || !PalOne.hasGameData(new File(directory))) {
            throw new IllegalStateException(getString(R.string.pal1_local_invalid_directory));
        }
        try {
            prepareGameConfig(new File(directory).toPath());
        } catch (IOException error) {
            throw new IllegalStateException(getString(R.string.pal1_local_invalid_directory), error);
        }
        super.loadLibraries();
        MainActivity.setAppPath(directory, directory, getCacheDir().getAbsolutePath());
        DisplayMetrics metrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(metrics);
        setScreenSize(metrics.widthPixels, metrics.heightPixels);
    }

    private void prepareGameConfig(Path directory) throws IOException {
        Path config = directory.resolve("sdlpal.cfg");
        List<String> lines = Files.isRegularFile(config)
                ? Files.readAllLines(config, StandardCharsets.ISO_8859_1) : new ArrayList<>();
        List<String> adjusted = new ArrayList<>(lines);
        // Old SDLPAL configs can override the directories supplied through setAppPath.
        adjusted.removeIf(line -> {
            int separator = line.indexOf('=');
            if (separator < 0) {
                return false;
            }
            String key = line.substring(0, separator).trim().toLowerCase(Locale.ROOT);
            return key.equals("gamepath") || key.equals("savepath") || key.equals("launchsetting");
        });
        adjusted.add("LaunchSetting=0");
        if (adjusted.equals(lines)) {
            return;
        }
        Path staging = Files.createTempFile(directory, "sdlpal-", ".cfg");
        try {
            Files.write(staging, adjusted, StandardCharsets.ISO_8859_1);
            Files.move(staging, config, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
        } finally {
            Files.deleteIfExists(staging);
        }
    }

    @Override
    public void onCreate(Bundle state) {
        super.onCreate(state);
        if (mBrokenLibraries) {
            mActivityCreated = false;
        }
    }

    public static native void setScreenSize(int width, int height);

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        if (event.getKeyCode() == KeyEvent.KEYCODE_BACK && !event.isFromSource(InputDevice.SOURCE_MOUSE)) {
            if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) {
                onBackPressed();
            }
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    @Override
    public void onBackPressed() {
        if (isFinishing() || exitDialog != null) {
            return;
        }
        exitDialog = new AlertDialog.Builder(this)
                .setMessage(R.string.pal1_exit_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.pal1_exit, (dialog, which) -> finish())
                .create();
        exitDialog.setOnDismissListener(dialog -> exitDialog = null);
        exitDialog.show();
    }

    private static MediaPlayer JNI_mediaplayer_load(String path) {
        if (mediaPlayer == null) {
            mediaPlayer = new MediaPlayer();
        }
        mediaPlayer.reset();
        try {
            mediaPlayer.setDataSource(path);
            mediaPlayer.prepare();
            return mediaPlayer;
        } catch (IOException | IllegalArgumentException | SecurityException error) {
            mediaPlayer.release();
            mediaPlayer = null;
            return null;
        }
    }

    @Override
    protected void onPause() {
        if (mediaPlayer != null && !isFinishing()) {
            mediaPlayer.pause();
        }
        super.onPause();
    }

    @Override
    protected void onResume() {
        if (mediaPlayer != null) {
            mediaPlayer.start();
        }
        super.onResume();
    }

    @Override
    protected void onDestroy() {
        if (exitDialog != null) {
            exitDialog.dismiss();
        }
        super.onDestroy();
        if (mediaPlayer != null) {
            mediaPlayer.release();
            mediaPlayer = null;
        }
    }
}
