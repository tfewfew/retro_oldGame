package com.sdlpal.sdlpal;

import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.IOException;

/**
 * Filesystem callbacks used by the bundled SDLPAL Android engine.
 * This class retains the JNI name from SDLPAL's Android port.
 */
public final class MainActivity {
    private MainActivity() {
    }

    static native void setAppPath(String gamePath, String configPath, String cachePath);

    public static int SAF_access(String path, int mode) {
        File file = new File(path);
        return file.exists()
                && ((mode & 4) == 0 || file.canRead())
                && ((mode & 2) == 0 || file.canWrite())
                && ((mode & 1) == 0 || file.canExecute()) ? 0 : -1;
    }

    public static int SAF_fopen(String path, String mode) {
        int flags;
        switch (mode.charAt(0)) {
            case 'r':
                flags = ParcelFileDescriptor.MODE_READ_ONLY;
                break;
            case 'w':
                flags = ParcelFileDescriptor.MODE_WRITE_ONLY
                        | ParcelFileDescriptor.MODE_CREATE | ParcelFileDescriptor.MODE_TRUNCATE;
                break;
            case 'a':
                flags = ParcelFileDescriptor.MODE_WRITE_ONLY
                        | ParcelFileDescriptor.MODE_CREATE | ParcelFileDescriptor.MODE_APPEND;
                break;
            default:
                return -1;
        }
        if (mode.indexOf('+') >= 0) {
            flags = (flags & ~ParcelFileDescriptor.MODE_WRITE_ONLY)
                    | ParcelFileDescriptor.MODE_READ_WRITE;
        }
        try (ParcelFileDescriptor file = ParcelFileDescriptor.open(new File(path), flags)) {
            return file.detachFd();
        } catch (IOException | SecurityException error) {
            return -1;
        }
    }
}
