package com.retrooldgame.launcher;

import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.provider.DocumentsContract;
import java.io.File;

final class LibraryDirectoryPicker {
    static final String EXTERNAL_STORAGE = "com.android.externalstorage.documents";
    private static final String DOWNLOADS = "com.android.providers.downloads.documents";

    private LibraryDirectoryPicker() {}

    // The game engines need a filesystem path that they can open directly.
    static String localPath(Context context, Uri uri) {
        if (uri == null || !"content".equals(uri.getScheme()) || !DocumentsContract.isTreeUri(uri)) {
            return null;
        }
        String id = DocumentsContract.getTreeDocumentId(uri);
        if (DOWNLOADS.equals(uri.getAuthority())) {
            if (id.equals("downloads")) {
                return Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getPath();
            }
            return id.startsWith("raw:/") ? id.substring("raw:".length()) : null;
        }
        if (!EXTERNAL_STORAGE.equals(uri.getAuthority())) {
            return null;
        }
        int separator = id.indexOf(':');
        if (separator < 0) {
            return null;
        }
        File root = storageRoot(context, id.substring(0, separator));
        return root == null ? null : new File(root, id.substring(separator + 1)).getPath();
    }

    private static File storageRoot(Context context, String volumeId) {
        if (volumeId.equals("primary")) {
            return Environment.getExternalStorageDirectory();
        }
        if (volumeId.equals("home")) {
            return Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS);
        }
        StorageManager storage = context.getSystemService(StorageManager.class);
        for (StorageVolume volume : storage.getStorageVolumes()) {
            if (volumeId.equalsIgnoreCase(volume.getUuid())) {
                return Build.VERSION.SDK_INT >= Build.VERSION_CODES.R
                        ? volume.getDirectory() : new File("/storage", volume.getUuid());
            }
        }
        return null;
    }
}
