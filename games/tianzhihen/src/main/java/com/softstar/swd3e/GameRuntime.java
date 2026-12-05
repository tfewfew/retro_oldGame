package com.softstar.swd3e;

final class GameRuntime {
    private static boolean loaded;

    private GameRuntime() {}

    static synchronized void load() {
        if (loaded) {
            return;
        }
        System.loadLibrary("SDL2_tianzhihen");
        System.loadLibrary("swd3e_aot");
        String error = initialize(AndroidPlatform.class);
        if (error != null) {
            throw new UnsatisfiedLinkError(error);
        }
        loaded = true;
    }

    private static native String initialize(Class<?> platform);

    static native int gameMode();
    static native boolean fieldMovementActive();
    static native boolean mainMenuActive();

    static native void setMovement(int x, int y, boolean clear);

    static native void requestBack();

    static native void publishAcceleration(float x, float y, float z);
}
