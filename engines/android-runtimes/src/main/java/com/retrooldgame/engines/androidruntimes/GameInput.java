package com.retrooldgame.engines.androidruntimes;

import android.os.SystemClock;
import android.util.LongSparseArray;
import android.util.SparseIntArray;
import android.view.InputDevice;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.Window;
import androidx.appcompat.view.WindowCallbackWrapper;

/** Sends configured inputs through the runner's existing keyboard path. */
public final class GameInput extends WindowCallbackWrapper {
    public static final String EXTRA_BINDINGS = "retro.input.bindings";
    public static final String EXTRA_PENDING_BINDINGS = "retro.input.pending_bindings";
    private static final int HAT_VERTICAL = 0b0011;
    private static final int HAT_HORIZONTAL = 0b1100;
    private final SparseIntArray targets = new SparseIntArray();
    private final SparseIntArray shortcuts = new SparseIntArray();
    private final ContainerInput container;
    private final LongSparseArray<Integer> heldInputs = new LongSparseArray<>();
    private final SparseIntArray heldTargets = new SparseIntArray();
    private final SparseIntArray hats = new SparseIntArray();

    public static void install(Window window, int[] bindings) {
        install(window, bindings, null, null);
    }

    static void install(Window window, int[] bindings, ContainerInput container, int[] shortcuts) {
        if (container != null || (bindings != null && bindings.length != 0)) {
            window.setCallback(new GameInput(window.getCallback(), bindings, container, shortcuts));
        }
    }

    public static void release(Window window) {
        Window.Callback callback = window.getCallback();
        if (callback instanceof GameInput) {
            ((GameInput) callback).releaseKeys();
        }
    }

    private GameInput(Window.Callback callback, int[] bindings, ContainerInput container, int[] shortcuts) {
        super(callback);
        this.container = container;
        putBindings(targets, bindings);
        putBindings(this.shortcuts, shortcuts);
    }

    private static void putBindings(SparseIntArray targets, int[] bindings) {
        if (bindings != null) {
            for (int i = 0; i + 1 < bindings.length; i += 2) {
                targets.put(bindings[i], bindings[i + 1]);
            }
        }
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        int key = event.getKeyCode();
        if (container != null) {
            int shortcut = shortcuts.get(key);
            if (shortcut != 0) {
                if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) {
                    container.onContainerShortcut(shortcut);
                }
                return true;
            }
            if (!container.acceptsGameInput()) {
                return super.dispatchKeyEvent(event);
            }
        }
        int target = targets.get(key);
        if (target == 0 || (event.getAction() != KeyEvent.ACTION_DOWN && event.getAction() != KeyEvent.ACTION_UP)) {
            return super.dispatchKeyEvent(event);
        }
        long input = inputId(event.getDeviceId(), key, false);
        if (key == target && event.isFromSource(InputDevice.SOURCE_KEYBOARD)
                && !event.isFromSource(InputDevice.SOURCE_DPAD)
                && !event.isFromSource(InputDevice.SOURCE_GAMEPAD)) {
            return super.dispatchKeyEvent(event);
        }
        if (event.getAction() == KeyEvent.ACTION_UP) {
            release(input);
        } else if (event.getRepeatCount() == 0) {
            press(input, target);
        }
        return true;
    }

    @Override
    public boolean dispatchGenericMotionEvent(MotionEvent event) {
        if (!event.isFromSource(InputDevice.SOURCE_JOYSTICK) || event.getAction() != MotionEvent.ACTION_MOVE) {
            return super.dispatchGenericMotionEvent(event);
        }
        boolean gameInputActive = container == null || container.acceptsGameInput();
        int device = event.getDeviceId();
        int previous = hats.get(device);
        int next = 0;
        for (int key = KeyEvent.KEYCODE_DPAD_UP; key <= KeyEvent.KEYCODE_DPAD_RIGHT; key++) {
            int target = gameInputActive ? targets.get(key) : 0;
            int shortcut = container == null ? 0 : shortcuts.get(key);
            if (target == 0 && shortcut == 0) {
                continue;
            }
            int direction = 1 << (key - KeyEvent.KEYCODE_DPAD_UP);
            long input = inputId(device, key, true);
            if (isHatDirection(event, key)) {
                next |= direction;
                if (shortcut == 0) {
                    press(input, target);
                }
            } else if ((previous & direction) != 0) {
                if (shortcut != 0) {
                    container.onContainerShortcut(shortcut);
                } else {
                    release(input);
                }
            }
        }
        if (next == 0) {
            hats.delete(device);
        } else {
            hats.put(device, next);
        }
        if (next != 0 || previous != 0) {
            // Preserve the rest of the joystick event, including both analog sticks.
            MotionEvent.PointerProperties properties = new MotionEvent.PointerProperties();
            MotionEvent.PointerCoords coords = new MotionEvent.PointerCoords();
            event.getPointerProperties(0, properties);
            event.getPointerCoords(0, coords);
            if (((next | previous) & HAT_VERTICAL) != 0) {
                coords.setAxisValue(MotionEvent.AXIS_HAT_Y, 0);
            }
            if (((next | previous) & HAT_HORIZONTAL) != 0) {
                coords.setAxisValue(MotionEvent.AXIS_HAT_X, 0);
            }
            MotionEvent motion = MotionEvent.obtain(event.getDownTime(), event.getEventTime(),
                    event.getAction(), 1, new MotionEvent.PointerProperties[]{properties},
                    new MotionEvent.PointerCoords[]{coords}, event.getMetaState(), event.getButtonState(),
                    event.getXPrecision(), event.getYPrecision(), device, event.getEdgeFlags(),
                    event.getSource(), event.getFlags());
            try {
                super.dispatchGenericMotionEvent(motion);
            } finally {
                motion.recycle();
            }
            return true;
        }
        return super.dispatchGenericMotionEvent(event);
    }

    public static boolean isHatDirection(MotionEvent event, int key) {
        switch (key) {
            case KeyEvent.KEYCODE_DPAD_UP: return event.getAxisValue(MotionEvent.AXIS_HAT_Y) < -0.5f;
            case KeyEvent.KEYCODE_DPAD_DOWN: return event.getAxisValue(MotionEvent.AXIS_HAT_Y) > 0.5f;
            case KeyEvent.KEYCODE_DPAD_LEFT: return event.getAxisValue(MotionEvent.AXIS_HAT_X) < -0.5f;
            case KeyEvent.KEYCODE_DPAD_RIGHT: return event.getAxisValue(MotionEvent.AXIS_HAT_X) > 0.5f;
            default: return false;
        }
    }

    @Override
    public void onWindowFocusChanged(boolean focused) {
        if (!focused) {
            releaseKeys();
        }
        super.onWindowFocusChanged(focused);
    }

    void releaseKeys() {
        heldInputs.clear();
        hats.clear();
        for (int i = 0; i < heldTargets.size(); i++) {
            send(heldTargets.keyAt(i), KeyEvent.ACTION_UP);
        }
        heldTargets.clear();
    }

    private void press(long input, int target) {
        if (heldInputs.indexOfKey(input) >= 0) {
            return;
        }
        heldInputs.put(input, target);
        int count = heldTargets.get(target);
        heldTargets.put(target, count + 1);
        if (count == 0) {
            send(target, KeyEvent.ACTION_DOWN);
        }
    }

    private void release(long input) {
        Integer target = heldInputs.get(input);
        if (target == null) {
            return;
        }
        heldInputs.remove(input);
        int count = heldTargets.get(target);
        if (count == 1) {
            heldTargets.delete(target);
            send(target, KeyEvent.ACTION_UP);
        } else {
            heldTargets.put(target, count - 1);
        }
    }

    private void send(int target, int action) {
        long now = SystemClock.uptimeMillis();
        super.dispatchKeyEvent(new KeyEvent(now, now, action, target, 0, 0,
                KeyCharacterMap.VIRTUAL_KEYBOARD, 0, 0, InputDevice.SOURCE_KEYBOARD));
    }

    private static long inputId(int device, int key, boolean hat) {
        return ((long) device << 32) | ((long) key << 1) | (hat ? 1 : 0);
    }
}
