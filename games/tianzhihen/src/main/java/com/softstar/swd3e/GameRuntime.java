package com.softstar.swd3e;

import android.content.Context;
import android.os.Environment;
import java.io.File;

final class GameRuntime {
    private static boolean loaded;

    private GameRuntime() {}

    static synchronized void load(Context context) {
        if (loaded) {
            return;
        }
        System.loadLibrary("SDL2_tianzhihen");
        System.loadLibrary("swd3e_aot");
        File obb = new File(jnihelp.APKX).getAbsoluteFile().getParentFile();
        String error = initialize(AndroidPlatform.class, context.getFilesDir().getAbsolutePath(),
                obb.getAbsolutePath(),
                Environment.getExternalStorageDirectory().getAbsolutePath());
        if (error != null) {
            throw new UnsatisfiedLinkError(error);
        }
        loaded = true;
    }

    private static native String initialize(Class<?> platform, String files, String obb,
            String sharedStorage);

    static int gameMode() {
        return (int) (inputState() >> 32);
    }

    static int playerScreenPosition() {
        return (int) inputState();
    }

    private static native long inputState();

    static native void requestBack();

    static native void publishAcceleration(float x, float y, float z);
}
