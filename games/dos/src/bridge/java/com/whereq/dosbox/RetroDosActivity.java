package com.whereq.dosbox;

import android.app.AlertDialog;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import com.retrooldgame.engines.androidruntimes.ContainerInput;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardOpenOption;
import org.libsdl.app.SDLActivity;

public final class RetroDosActivity extends SDLActivity implements ContainerInput {
    private File config;

    @Override
    protected String[] getLibraries() {
        return new String[]{"dosbox"};
    }

    @Override
    protected String[] getArguments() {
        return new String[]{"-conf", config.getAbsolutePath()};
    }

    @Override
    public void loadLibraries() {
        String directory = getIntent().getStringExtra("retro.dos.directory");
        if (directory == null || !new File(directory).isDirectory()) {
            throw new IllegalStateException("游戏数据目录不存在");
        }
        super.loadLibraries();
        try (InputStream defaults = getAssets().open("dosbox/dosbox.conf")) {
            config = new File(getCacheDir(), "retro-dosbox.conf");
            Files.copy(defaults, config.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
            Files.write(config.toPath(), "\nPLAY.BAT\n".getBytes(StandardCharsets.US_ASCII),
                    StandardOpenOption.APPEND);
        } catch (IOException error) {
            throw new IllegalStateException("无法初始化 DOSBox", error);
        }
        DosboxNative.nativePrepareEnvironment(directory);
    }

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (mLayout == null) {
            return;
        }
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        LinearLayout controls = new LinearLayout(this);
        addKey(controls, "←", "left");
        addKey(controls, "↑", "up");
        addKey(controls, "↓", "down");
        addKey(controls, "→", "right");
        addKey(controls, "Esc", "esc");
        String game = getIntent().getStringExtra("retro.dos.game");
        if ("swd1".equals(game) || "swd2".equals(game)) {
            addKey(controls, "Ctrl", "lctrl");
        }
        addKey(controls, "空格", "space");
        addKey(controls, "回车", "enter");
        Button keyboard = new Button(this);
        keyboard.setText("键盘");
        keyboard.setOnClickListener(view -> onContainerShortcut(KEYBOARD));
        controls.addView(keyboard);
        RelativeLayout.LayoutParams layout = new RelativeLayout.LayoutParams(
                RelativeLayout.LayoutParams.WRAP_CONTENT, RelativeLayout.LayoutParams.WRAP_CONTENT);
        layout.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM);
        layout.addRule(RelativeLayout.CENTER_HORIZONTAL);
        mLayout.addView(controls, layout);
    }

    private void addKey(LinearLayout controls, String label, String key) {
        Button button = new Button(this);
        button.setText(label);
        button.setFocusable(false);
        button.setAlpha(0.7f);
        button.setOnTouchListener((view, event) -> {
            switch (event.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    return sendKey(key, true);
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    return sendKey(key, false);
                default:
                    return true;
            }
        });
        controls.addView(button);
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        switch (event.getKeyCode()) {
            case KeyEvent.KEYCODE_BACK:
                if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) {
                    onBackPressed();
                }
                return true;
            default:
                return super.dispatchKeyEvent(event);
        }
    }

    private boolean sendKey(String key, boolean pressed) {
        return mLayout != null && DosboxNative.nativePushKey(
                DosboxNative.nativeScancodeFromName(key), pressed);
    }

    @Override
    public void onContainerShortcut(int shortcut) {
        if (shortcut == KEYBOARD) {
            showTextInput(0, 0, 1, 1);
        } else if (shortcut == EXIT) {
            onBackPressed();
        }
    }

    @Override
    public void onBackPressed() {
        new AlertDialog.Builder(this)
                .setMessage("返回游戏库？未保存的进度会丢失。")
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                .show();
    }
}
