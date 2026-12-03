package com.swd3emozillaonline.providers.downloads;

import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.NetworkInfo;
import android.net.Uri;
import android.util.Log;
import com.google.android.gms.drive.DriveFile;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class DownloadReceiver extends BroadcastReceiver {
    SystemFacade mSystemFacade = null;

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (this.mSystemFacade == null) {
            this.mSystemFacade = new RealSystemFacade(context);
        }
        String action = intent.getAction();
        if (action.equals("android.intent.action.BOOT_COMPLETED")) {
            startService(context);
            return;
        }
        if (action.equals("android.net.conn.CONNECTIVITY_CHANGE")) {
            NetworkInfo info = (NetworkInfo) intent.getParcelableExtra("networkInfo");
            if (info != null && info.isConnected()) {
                startService(context);
                return;
            }
            return;
        }
        if (action.equals("android.intent.action.DOWNLOAD_WAKEUP")) {
            startService(context);
        } else if (action.equals("android.intent.action.DOWNLOAD_OPEN") || action.equals("android.intent.action.DOWNLOAD_LIST") || action.equals("android.intent.action.DOWNLOAD_HIDE")) {
            handleNotificationBroadcast(context, intent);
        }
    }

    private void handleNotificationBroadcast(Context context, Intent intent) {
        Uri uri = intent.getData();
        String action = intent.getAction();
        if (Constants.LOGVV) {
            if (action.equals("android.intent.action.DOWNLOAD_OPEN")) {
                Log.v(Constants.TAG, "Receiver open for " + uri);
            } else if (action.equals("android.intent.action.DOWNLOAD_LIST")) {
                Log.v(Constants.TAG, "Receiver list for " + uri);
            } else {
                Log.v(Constants.TAG, "Receiver hide for " + uri);
            }
        }
        Cursor cursor = context.getContentResolver().query(uri, null, null, null, null);
        if (cursor != null) {
            try {
                if (cursor.moveToFirst()) {
                    if (action.equals("android.intent.action.DOWNLOAD_OPEN")) {
                        openDownload(context, cursor);
                        hideNotification(context, uri, cursor);
                    } else if (action.equals("android.intent.action.DOWNLOAD_LIST")) {
                        sendNotificationClickedIntent(intent, cursor);
                    } else {
                        hideNotification(context, uri, cursor);
                    }
                }
            } finally {
                cursor.close();
            }
        }
    }

    private void hideNotification(Context context, Uri uri, Cursor cursor) {
        this.mSystemFacade.cancelNotification(ContentUris.parseId(uri));
        int statusColumn = cursor.getColumnIndexOrThrow("status");
        int status = cursor.getInt(statusColumn);
        int visibilityColumn = cursor.getColumnIndexOrThrow(Downloads.COLUMN_VISIBILITY);
        int visibility = cursor.getInt(visibilityColumn);
        if (Downloads.isStatusCompleted(status) && visibility == 1) {
            ContentValues values = new ContentValues();
            values.put(Downloads.COLUMN_VISIBILITY, (Integer) 0);
            context.getContentResolver().update(uri, values, null, null);
        }
    }

    private void openDownload(Context context, Cursor cursor) {
        String filename = cursor.getString(cursor.getColumnIndexOrThrow(Downloads._DATA));
        String mimetype = cursor.getString(cursor.getColumnIndexOrThrow(Downloads.COLUMN_MIME_TYPE));
        Uri path = Uri.parse(filename);
        if (path.getScheme() == null) {
            path = Uri.fromFile(new File(filename));
        }
        Intent activityIntent = new Intent("android.intent.action.VIEW");
        activityIntent.setDataAndType(path, mimetype);
        activityIntent.setFlags(DriveFile.MODE_READ_ONLY);
        try {
            context.startActivity(activityIntent);
        } catch (ActivityNotFoundException ex) {
            Log.d(Constants.TAG, "no activity for " + mimetype, ex);
        }
    }

    private void sendNotificationClickedIntent(Intent intent, Cursor cursor) {
        Intent appIntent;
        String pckg = cursor.getString(cursor.getColumnIndexOrThrow(Downloads.COLUMN_NOTIFICATION_PACKAGE));
        if (pckg != null) {
            String clazz = cursor.getString(cursor.getColumnIndexOrThrow(Downloads.COLUMN_NOTIFICATION_CLASS));
            boolean isPublicApi = cursor.getInt(cursor.getColumnIndex(Downloads.COLUMN_IS_PUBLIC_API)) != 0;
            if (isPublicApi) {
                appIntent = new Intent("android.intent.action.DOWNLOAD_NOTIFICATION_CLICKED");
                appIntent.setPackage(pckg);
            } else if (clazz != null) {
                appIntent = new Intent("android.intent.action.DOWNLOAD_NOTIFICATION_CLICKED");
                appIntent.setClassName(pckg, clazz);
                if (intent.getBooleanExtra("multiple", true)) {
                    appIntent.setData(Downloads.CONTENT_URI);
                } else {
                    long downloadId = cursor.getLong(cursor.getColumnIndexOrThrow("_id"));
                    appIntent.setData(ContentUris.withAppendedId(Downloads.CONTENT_URI, downloadId));
                }
            } else {
                return;
            }
            this.mSystemFacade.sendBroadcast(appIntent);
        }
    }

    private void startService(Context context) {
        context.startService(new Intent(context, (Class<?>) DownloadService.class));
    }
}
