package com.softstar.swd3e;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

final class AndroidPlatform {
    private AndroidPlatform() {}

    static String gamePath(int kind) {
        switch (kind) {
            case 0:
                return jnihelp.nativeGetInterPath();
            case 1:
                return jnihelp.nativeGetSDPath();
            case 2:
                return jnihelp.nativeGetGAMESAVEPath();
            case 3:
                return jnihelp.nativeGetTargetPath();
            case 4:
                return jnihelp.APKX;
            default:
                throw new IllegalArgumentException("Unknown game path " + kind);
        }
    }

    static void installGame() throws IOException {
        jnihelp.GameInstall();
    }

    static int gameLanguage() {
        return jnihelp.GetLocalID();
    }

    // Transfer ownership of a descriptor to native code. Offset and length
    // limit reads to this resource even when it shares a descriptor with a ZIP.
    private static long[] detach(AssetFileDescriptor file) throws IOException {
        try (AssetFileDescriptor resource = file) {
            long offset = resource.getStartOffset();
            long length = resource.getLength();
            if (length < 0) {
                throw new IOException("Unknown resource length");
            }
            long[] region = { -1, offset, length };
            region[0] = resource.getParcelFileDescriptor().detachFd();
            return region;
        }
    }

    private static long[] copyCompressedResource(InputStream input, File cache) throws IOException {
        try (InputStream stream = input) {
            File copy = File.createTempFile("swd-resource-", ".tmp", cache);
            try {
                try (FileOutputStream output = new FileOutputStream(copy)) {
                    byte[] buffer = new byte[64 * 1024];
                    for (int count; (count = stream.read(buffer)) != -1; ) {
                        output.write(buffer, 0, count);
                    }
                }
                return detach(new AssetFileDescriptor(
                        ParcelFileDescriptor.open(copy, ParcelFileDescriptor.MODE_READ_ONLY), 0, copy.length()));
            } finally {
                copy.delete();
            }
        }
    }

    static long[] openResource(String name) throws IOException {
        AssetFileDescriptor obb = jnihelp.openStoredEntry(name);
        if (obb != null) {
            return detach(obb);
        }
        Context context = SDLActivity.getContext();
        try {
            return detach(context.getAssets().openFd(name));
        } catch (FileNotFoundException missingAssetDescriptor) {
            InputStream stream;
            try {
                stream = context.getAssets().open(name);
            } catch (FileNotFoundException missingAsset) {
                stream = jnihelp.openExpansionStream(name);
            }
            return copyCompressedResource(stream, context.getCacheDir());
        }
    }
}
