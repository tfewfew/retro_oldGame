package com.retrooldgame.engines.androidruntimes;

public interface ContainerInput {
    String EXTRA_SHORTCUTS = "retro.container.shortcuts";
    int MENU = 1;
    int KEYBOARD = 2;
    int FULLSCREEN = 3;
    int TOUCH_CONTROLS = 4;
    int EXIT = 5;

    void onContainerShortcut(int shortcut);

    default boolean acceptsGameInput() {
        return true;
    }
}
