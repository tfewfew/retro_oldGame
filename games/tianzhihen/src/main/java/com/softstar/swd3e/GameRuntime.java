package com.softstar.swd3e;

import android.content.Context;
import android.os.Environment;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

final class GameRuntime {
    private static final String GUEST_IMAGE = "swd3e-guest.zip";
    private static boolean loaded;

    private GameRuntime() {}

    static synchronized void load(Context context) {
        if (loaded) {
            return;
        }
        System.loadLibrary("swd3e_aot");
        File cache = context.getCacheDir();
        Path archive = new File(cache, GUEST_IMAGE).toPath();
        try (InputStream input = context.getAssets().open(GUEST_IMAGE)) {
            Path staged = Files.createTempFile(cache.toPath(), "swd3e-", ".zip");
            try {
                Files.copy(input, staged, StandardCopyOption.REPLACE_EXISTING);
                Files.move(staged, archive, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
            } finally {
                Files.deleteIfExists(staged);
            }
        } catch (IOException error) {
            throw new IllegalStateException("Could not prepare the Tianzhihen game library", error);
        }
        File obb = new File(jnihelp.APKX).getAbsoluteFile().getParentFile();
        String error = initialize(context.getClassLoader(), archive.toString(), cache.getAbsolutePath(),
                context.getFilesDir().getAbsolutePath(), obb.getAbsolutePath(),
                Environment.getExternalStorageDirectory().getAbsolutePath());
        if (error != null) {
            throw new UnsatisfiedLinkError(error);
        }
        loaded = true;
    }

    private static native String initialize(ClassLoader loader, String archive, String cache,
            String files, String obb, String sharedStorage);

    static native int playerScreenPosition();
}
