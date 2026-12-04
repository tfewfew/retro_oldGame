package com.softstar.swd3e;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.SparseIntArray;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;

final class TianInput {
    static final int FIELD_MODE = 7;
    private static final int ROOT_MODE = 0;
    private static final int WIDTH = 640;
    private static final int HEIGHT = 480;
    private static final int TOUCH_DEVICE = 0x535744;
    private static final int WALK_INTERVAL_MS = 32;
    private static final int WALK_DISTANCE = 48;
    private static final int MINIMUM_KEY_PRESS_MS = 80;
    private static final float STICK_THRESHOLD = 0.5f;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final SparseIntArray stickDirections = new SparseIntArray();
    private final SparseIntArray keyboardDirections = new SparseIntArray();
    private final Runnable walk = this::updateWalk;
    private final ActionKey confirm = new ActionKey(KeyEvent.KEYCODE_SPACE);
    private final ActionKey cancel = new ActionKey(KeyEvent.KEYCODE_CTRL_RIGHT);
    private final ActionKey toggleGait = new ActionKey(KeyEvent.KEYCODE_R);
    private boolean touching;
    private boolean walking;
    private int touchX;
    private int touchY;

    boolean onKey(int key, KeyEvent event) {
        boolean down = event.getAction() == KeyEvent.ACTION_DOWN;
        if (!down && event.getAction() != KeyEvent.ACTION_UP) {
            return false;
        }
        if (key >= KeyEvent.KEYCODE_DPAD_UP && key <= KeyEvent.KEYCODE_DPAD_RIGHT) {
            int direction = direction(key);
            int device = event.getDeviceId();
            int previous = keyboardDirections.get(device);
            setDirections(keyboardDirections, device, down ? previous | direction : previous & ~direction);
            updateWalk();
            // Keep keyboard navigation in the in-game menus.
            return false;
        }
        if (key == toggleGait.code) {
            if (down && event.getRepeatCount() == 0) {
                // The guest polls R and repeats the toggle while it remains down.
                toggleGait.press();
                toggleGait.release();
            }
            return true;
        }
        if (key == confirm.code || key == cancel.code) {
            if (down && event.getRepeatCount() == 0) {
                if (jnihelp.lastGameMode == ROOT_MODE) {
                    // RootDialog's first button is centered at (320, 298) in game pixels.
                    if (key == confirm.code) {
                        if (!touching) {
                            sendTouch(MotionEvent.ACTION_DOWN, 320, 298);
                            sendTouch(MotionEvent.ACTION_UP, 320, 298);
                        }
                    } else {
                        SDLActivity.openExitDialog(0);
                    }
                } else {
                    (key == confirm.code ? confirm : cancel).press();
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
        float x = event.getAxisValue(MotionEvent.AXIS_X);
        float y = event.getAxisValue(MotionEvent.AXIS_Y);
        int directions = 0;
        if (x < -STICK_THRESHOLD) directions |= direction(KeyEvent.KEYCODE_DPAD_LEFT);
        if (x > STICK_THRESHOLD) directions |= direction(KeyEvent.KEYCODE_DPAD_RIGHT);
        if (y < -STICK_THRESHOLD) directions |= direction(KeyEvent.KEYCODE_DPAD_UP);
        if (y > STICK_THRESHOLD) directions |= direction(KeyEvent.KEYCODE_DPAD_DOWN);
        int device = event.getDeviceId();
        if (stickDirections.get(device) != directions) {
            setDirections(stickDirections, device, directions);
            updateWalk();
        }
    }

    void onTouch(int action) {
        if (action == MotionEvent.ACTION_DOWN) {
            touching = true;
            endWalk();
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            touching = false;
        }
    }

    void reset() {
        handler.removeCallbacks(walk);
        keyboardDirections.clear();
        stickDirections.clear();
        endWalk();
        touching = false;
        confirm.reset();
        cancel.reset();
        toggleGait.reset();
    }

    private void updateWalk() {
        handler.removeCallbacks(walk);
        int directions = directions(keyboardDirections) | directions(stickDirections);
        if (directions == 0) {
            endWalk();
            return;
        }
        int xy = jnihelp.playerScreenPosition;
        int dx = component(directions, KeyEvent.KEYCODE_DPAD_RIGHT, KeyEvent.KEYCODE_DPAD_LEFT);
        int dy = component(directions, KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_DPAD_UP);
        if (xy < 0 || touching || (dx == 0 && dy == 0)) {
            endWalk();
        } else {
            int x = Math.max(1, Math.min(WIDTH - 2, (xy & 0xffff) + dx * WALK_DISTANCE));
            int y = Math.max(1, Math.min(HEIGHT - 2, (xy >>> 16) + dy * WALK_DISTANCE));
            if (!walking || (touchX != x || touchY != y)) {
                sendTouch(walking ? MotionEvent.ACTION_MOVE : MotionEvent.ACTION_DOWN, x, y);
                walking = true;
                touchX = x;
                touchY = y;
            }
        }
        handler.postDelayed(walk, WALK_INTERVAL_MS);
    }

    private void endWalk() {
        if (walking) {
            walking = false;
            sendTouch(MotionEvent.ACTION_UP, touchX, touchY);
        }
    }

    private static void sendTouch(int action, int x, int y) {
        SDLActivity.onNativeTouch(TOUCH_DEVICE, 0, action, x / (float) WIDTH, y / (float) HEIGHT,
                action == MotionEvent.ACTION_UP ? 0.0f : 1.0f);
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

    private static int component(int directions, int positive, int negative) {
        return ((directions & direction(positive)) == 0 ? 0 : 1)
                - ((directions & direction(negative)) == 0 ? 0 : 1);
    }

    private final class ActionKey {
        private final int code;
        private final Runnable keyUp = this::reset;
        private long downAt;
        private boolean pressed;

        ActionKey(int code) {
            this.code = code;
        }

        void press() {
            reset();
            downAt = SystemClock.uptimeMillis();
            pressed = true;
            SDLActivity.onNativeKeyDown(code);
        }

        void release() {
            if (pressed) {
                // The guest polls key state once per tick and can miss a complete tap between ticks.
                handler.removeCallbacks(keyUp);
                handler.postAtTime(keyUp, downAt + MINIMUM_KEY_PRESS_MS);
            }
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
