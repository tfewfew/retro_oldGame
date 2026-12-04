package com.softstar.swd3e;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.AssetFileDescriptor;
import android.os.BatteryManager;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.view.Surface;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

final class AndroidPlatform {
    private AndroidPlatform() {}

    static Surface surface() {
        return SDLActivity.mSurface == null ? null : SDLActivity.getNativeSurface();
    }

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
            case 5:
                return Environment.getExternalStorageDirectory().getAbsolutePath();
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

    static int externalStorageState() {
        String state = Environment.getExternalStorageState();
        if (Environment.MEDIA_MOUNTED.equals(state)) {
            return 3;
        }
        return Environment.MEDIA_MOUNTED_READ_ONLY.equals(state) ? 1 : 0;
    }

    static int[] batteryInfo() {
        Intent battery = SDLActivity.getContext().registerReceiver(null,
                new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (battery == null) {
            return null;
        }
        int level = battery.getIntExtra(BatteryManager.EXTRA_LEVEL, -1);
        int scale = battery.getIntExtra(BatteryManager.EXTRA_SCALE, -1);
        return new int[] {
                battery.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0),
                battery.getIntExtra(BatteryManager.EXTRA_STATUS, -1) == BatteryManager.BATTERY_STATUS_CHARGING ? 1 : 0,
                battery.getBooleanExtra(BatteryManager.EXTRA_PRESENT, false) ? 1 : 0,
                -1,
                level >= 0 && scale > 0 ? 100 * level / scale : -1
        };
    }

    private static ClipboardManager clipboard() {
        return (ClipboardManager) SDLActivity.getContext().getSystemService(Context.CLIPBOARD_SERVICE);
    }

    static void setClipboard(String text) {
        clipboard().setPrimaryClip(ClipData.newPlainText(null, text));
    }

    static String getClipboard() {
        ClipData data = clipboard().getPrimaryClip();
        return data == null || data.getItemCount() == 0 ? "" :
                data.getItemAt(0).coerceToText(SDLActivity.getContext()).toString();
    }

    static boolean hasClipboard() {
        return !getClipboard().isEmpty();
    }

    static int messageBox(int flags, String title, String text, int[] buttonFlags,
            int[] ids, String[] buttons, int[] colors) {
        return SDLActivity.mSingleton.messageboxShowMessageBox(flags, title, text, buttonFlags, ids, buttons, colors);
    }
}
