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
        System.loadLibrary("swd3e_aot");
        File obb = new File(jnihelp.APKX).getAbsoluteFile().getParentFile();
        String error = initialize(context.getClassLoader(), context.getFilesDir().getAbsolutePath(),
                obb.getAbsolutePath(),
                Environment.getExternalStorageDirectory().getAbsolutePath());
        if (error != null) {
            throw new UnsatisfiedLinkError(error);
        }
        loaded = true;
    }

    private static native String initialize(ClassLoader loader, String files, String obb,
            String sharedStorage);

    static native int playerScreenPosition();
}
