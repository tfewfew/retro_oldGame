package com.whereq.dosbox;

final class DosboxNative {
    static native void nativePrepareEnvironment(String directory);
    static native int nativeScancodeFromName(String name);
    static native boolean nativePushKey(int scancode, boolean pressed);

    private DosboxNative() {
    }
}
