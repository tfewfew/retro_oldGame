package com.softstar.swd3e;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.SparseIntArray;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;

final class TianInput {
    private static final int ROOT_MODE = 0;
    private static final int MINIMUM_KEY_PRESS_MS = 80;
    private static final float STICK_PRESS_THRESHOLD = 0.55f;
    private static final float STICK_RELEASE_THRESHOLD = 0.35f;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final SparseIntArray stickDirections = new SparseIntArray();
    private final SparseIntArray keyboardDirections = new SparseIntArray();
    private final SparseIntArray menuKeys = new SparseIntArray();
    private final SparseIntArray menuSticks = new SparseIntArray();
    private final ActionKey confirm = new ActionKey(KeyEvent.KEYCODE_SPACE);
    private final ActionKey cancel = new ActionKey(KeyEvent.KEYCODE_CTRL_RIGHT);
    private final ActionKey toggleGait = new ActionKey(KeyEvent.KEYCODE_R);
    private boolean touching;
    private int sentMenuDirections;
    private int lastHorizontalKey = KeyEvent.KEYCODE_DPAD_RIGHT;
    private int lastVerticalKey = KeyEvent.KEYCODE_DPAD_DOWN;

    boolean onKey(int key, KeyEvent event) {
        boolean down = event.getAction() == KeyEvent.ACTION_DOWN;
        if (!down && event.getAction() != KeyEvent.ACTION_UP) {
            return false;
        }
        if (key >= KeyEvent.KEYCODE_DPAD_UP && key <= KeyEvent.KEYCODE_DPAD_RIGHT) {
            int bit = direction(key);
            int device = event.getDeviceId();
            int previous = keyboardDirections.get(device);
            int next = down ? previous | bit : previous & ~bit;
            if (next != previous) {
                if (down) {
                    if (key >= KeyEvent.KEYCODE_DPAD_LEFT) {
                        lastHorizontalKey = key;
                    } else {
                        lastVerticalKey = key;
                    }
                }
                setDirections(keyboardDirections, device, next);
                int menu = menuKeys.get(device);
                if (!down) {
                    setDirections(menuKeys, device, menu & ~bit);
                } else if (!GameRuntime.fieldMovementActive()) {
                    setDirections(menuKeys, device, menu | bit);
                }
                updateMenuDirections();
                updateMovement();
            }
            return true;
        }
        if (key == toggleGait.code) {
            if (down && event.getRepeatCount() == 0) {
                // The guest polls R and repeats the toggle while it remains down.
                toggleGait.press(MINIMUM_KEY_PRESS_MS);
                toggleGait.release();
            }
            return true;
        }
        if (key == confirm.code || key == cancel.code) {
            if (down && event.getRepeatCount() == 0) {
                if (key == cancel.code && GameRuntime.gameMode() == ROOT_MODE) {
                    SDLActivity.openExitDialog(0);
                } else {
                    // The in-game menu handles SDL key transitions directly.
                    int minimumPressMs = GameRuntime.mainMenuActive() ? 0 : MINIMUM_KEY_PRESS_MS;
                    (key == confirm.code ? confirm : cancel).press(minimumPressMs);
                }
            } else if (!down) {
                (key == confirm.code ? confirm : cancel).release();
            }
            return true;
        }
        return false;
    }

    void onJoystick(MotionEvent event) {
        if (!event.isFromSource(InputDevice.SOURCE_JOYSTICK) || event.getAction() != MotionEvent.ACTION_MOVE) {
            return;
        }
        int device = event.getDeviceId();
        int previous = stickDirections.get(device);
        int next = stickAxis(event.getAxisValue(MotionEvent.AXIS_X), previous,
                KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT)
                | stickAxis(event.getAxisValue(MotionEvent.AXIS_Y), previous,
                        KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN);
        if (previous != next) {
            setDirections(stickDirections, device, next);
            int menu = GameRuntime.fieldMovementActive() ? 0 : next;
            setDirections(menuSticks, device, menu);
            updateMenuDirections();
            updateMovement();
        }
    }

    void onTouch(int action) {
        if (action == MotionEvent.ACTION_DOWN) {
            touching = true;
            GameRuntime.setMovement(0, 0, true);
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            touching = false;
            updateMovement();
        }
    }

    void reset() {
        keyboardDirections.clear();
        stickDirections.clear();
        menuKeys.clear();
        menuSticks.clear();
        updateMenuDirections();
        GameRuntime.setMovement(0, 0, true);
        touching = false;
        confirm.reset();
        cancel.reset();
        toggleGait.reset();
    }

    private void updateMenuDirections() {
        int menu = directions(menuKeys) | directions(menuSticks);
        int changed = menu ^ sentMenuDirections;
        sentMenuDirections = menu;
        // SDL would otherwise consume physical D-pad buttons as joystick events.
        for (int key = KeyEvent.KEYCODE_DPAD_UP; key <= KeyEvent.KEYCODE_DPAD_RIGHT; key++) {
            int bit = direction(key);
            if ((changed & bit) != 0) {
                if ((menu & bit) != 0) {
                    SDLActivity.onNativeKeyDown(key);
                } else {
                    SDLActivity.onNativeKeyUp(key);
                }
            }
        }
    }

    private void updateMovement() {
        if (touching) {
            return;
        }
        int keys = directions(keyboardDirections);
        int preferredX = 0;
        int preferredY = 0;
        if (keys != 0) {
            preferredX = lastHorizontalKey == KeyEvent.KEYCODE_DPAD_LEFT ? -1 : 1;
            preferredY = lastVerticalKey == KeyEvent.KEYCODE_DPAD_UP ? -1 : 1;
        } else {
            keys = directions(stickDirections);
        }
        GameRuntime.setMovement(
                component(keys, KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT, preferredX),
                component(keys, KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN, preferredY), false);
    }

    private static int stickAxis(float value, int previous, int negative, int positive) {
        int negativeBit = direction(negative);
        int positiveBit = direction(positive);
        if (value <= -stickThreshold(previous, negativeBit)) {
            return negativeBit;
        }
        return value >= stickThreshold(previous, positiveBit) ? positiveBit : 0;
    }

    private static float stickThreshold(int previous, int bit) {
        return (previous & bit) == 0 ? STICK_PRESS_THRESHOLD : STICK_RELEASE_THRESHOLD;
    }

    private static void setDirections(SparseIntArray devices, int device, int directions) {
        if (directions == 0) {
            devices.delete(device);
        } else {
            devices.put(device, directions);
        }
    }

    private static int directions(SparseIntArray devices) {
        int directions = 0;
        for (int i = 0; i < devices.size(); i++) {
            directions |= devices.valueAt(i);
        }
        return directions;
    }

    private static int direction(int key) {
        return 1 << (key - KeyEvent.KEYCODE_DPAD_UP);
    }

    private static int component(int directions, int negative, int positive, int preferred) {
        boolean towardNegative = (directions & direction(negative)) != 0;
        boolean towardPositive = (directions & direction(positive)) != 0;
        if (towardNegative && towardPositive) {
            return preferred;
        }
        return (towardPositive ? 1 : 0) - (towardNegative ? 1 : 0);
    }

    private final class ActionKey {
        private final int code;
        private final Runnable keyUp = this::reset;
        private long earliestReleaseAt;
        private boolean pressed;

        ActionKey(int code) {
            this.code = code;
        }

        void press(int minimumPressMs) {
            reset();
            earliestReleaseAt = SystemClock.uptimeMillis() + minimumPressMs;
            pressed = true;
            SDLActivity.onNativeKeyDown(code);
        }

        void release() {
            if (!pressed) {
                return;
            }
            if (SystemClock.uptimeMillis() >= earliestReleaseAt) {
                reset();
                return;
            }
            // Outside the menu, some actions are read from the keyboard state once per tick.
            handler.removeCallbacks(keyUp);
            handler.postAtTime(keyUp, earliestReleaseAt);
        }

        void reset() {
            handler.removeCallbacks(keyUp);
            if (pressed) {
                pressed = false;
                SDLActivity.onNativeKeyUp(code);
            }
        }
    }
}
