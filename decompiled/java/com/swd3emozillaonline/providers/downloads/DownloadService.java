package com.swd3emozillaonline.providers.downloads;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ContentUris;
import android.content.Intent;
import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.IBinder;
import android.os.Process;
import android.util.Log;
import java.io.File;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class DownloadService extends Service {
    private Map<Long, DownloadInfo> mDownloads = new HashMap();
    private DownloadNotification mNotifier;
    private DownloadManagerContentObserver mObserver;
    private boolean mPendingUpdate;
    SystemFacade mSystemFacade;
    UpdateThread mUpdateThread;

    private class DownloadManagerContentObserver extends ContentObserver {
        public DownloadManagerContentObserver() {
            super(new Handler());
        }

        @Override // android.database.ContentObserver
        public void onChange(boolean selfChange) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "Service ContentObserver received notification");
            }
            DownloadService.this.updateFromProvider();
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent i) {
        throw new UnsupportedOperationException("Cannot bind to Download Manager Service");
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "Service onCreate");
        }
        if (this.mSystemFacade == null) {
            this.mSystemFacade = new RealSystemFacade(this);
        }
        this.mObserver = new DownloadManagerContentObserver();
        getContentResolver().registerContentObserver(Downloads.ALL_DOWNLOADS_CONTENT_URI, true, this.mObserver);
        this.mNotifier = new DownloadNotification(this, this.mSystemFacade);
        this.mSystemFacade.cancelAllNotifications();
        updateFromProvider();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) {
        int returnValue = super.onStartCommand(intent, flags, startId);
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "Service onStart");
        }
        updateFromProvider();
        return returnValue;
    }

    @Override // android.app.Service
    public void onDestroy() {
        getContentResolver().unregisterContentObserver(this.mObserver);
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "Service onDestroy");
        }
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateFromProvider() {
        synchronized (this) {
            this.mPendingUpdate = true;
            if (this.mUpdateThread == null) {
                this.mUpdateThread = new UpdateThread();
                this.mSystemFacade.startThread(this.mUpdateThread);
            }
        }
    }

    private class UpdateThread extends Thread {
        public UpdateThread() {
            super("Download Service");
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            Process.setThreadPriority(10);
            DownloadService.this.trimDatabase();
            DownloadService.this.removeSpuriousFiles();
            boolean keepService = false;
            long wakeUp = Long.MAX_VALUE;
            while (true) {
                synchronized (DownloadService.this) {
                    if (DownloadService.this.mUpdateThread == this) {
                        if (DownloadService.this.mPendingUpdate) {
                            DownloadService.this.mPendingUpdate = false;
                        } else {
                            DownloadService.this.mUpdateThread = null;
                            if (!keepService) {
                                DownloadService.this.stopSelf();
                            }
                            if (wakeUp != Long.MAX_VALUE) {
                                scheduleAlarm(wakeUp);
                            }
                            return;
                        }
                    } else {
                        throw new IllegalStateException("multiple UpdateThreads in DownloadService");
                    }
                }
                long now = DownloadService.this.mSystemFacade.currentTimeMillis();
                keepService = false;
                wakeUp = Long.MAX_VALUE;
                Set<Long> idsNoLongerInDatabase = new HashSet<>(DownloadService.this.mDownloads.keySet());
                Cursor cursor = DownloadService.this.getContentResolver().query(Downloads.ALL_DOWNLOADS_CONTENT_URI, null, null, null, null);
                if (cursor != null) {
                    try {
                        DownloadInfo.Reader reader = new DownloadInfo.Reader(DownloadService.this.getContentResolver(), cursor);
                        int idColumn = cursor.getColumnIndexOrThrow("_id");
                        cursor.moveToFirst();
                        while (!cursor.isAfterLast()) {
                            long id = cursor.getLong(idColumn);
                            idsNoLongerInDatabase.remove(Long.valueOf(id));
                            DownloadInfo info = (DownloadInfo) DownloadService.this.mDownloads.get(Long.valueOf(id));
                            if (info == null) {
                                info = DownloadService.this.insertDownload(reader, now);
                            } else {
                                DownloadService.this.updateDownload(reader, info, now);
                            }
                            if (info.hasCompletionNotification()) {
                                keepService = true;
                            }
                            long next = info.nextAction(now);
                            if (next == 0) {
                                keepService = true;
                            } else if (next > 0 && next < wakeUp) {
                                wakeUp = next;
                            }
                            cursor.moveToNext();
                        }
                        cursor.close();
                        Iterator<Long> it = idsNoLongerInDatabase.iterator();
                        while (it.hasNext()) {
                            DownloadService.this.deleteDownload(it.next().longValue());
                        }
                        Iterator it2 = DownloadService.this.mDownloads.values().iterator();
                        while (it2.hasNext()) {
                            if (((DownloadInfo) it2.next()).mDeleted) {
                                keepService = true;
                                break;
                            }
                        }
                        DownloadService.this.mNotifier.updateNotification(DownloadService.this.mDownloads.values());
                        for (DownloadInfo info2 : DownloadService.this.mDownloads.values()) {
                            if (info2.mDeleted) {
                                Helpers.deleteFile(DownloadService.this.getContentResolver(), info2.mId, info2.mFileName, info2.mMimeType);
                            }
                        }
                    } catch (Throwable th) {
                        cursor.close();
                        throw th;
                    }
                }
            }
        }

        private void scheduleAlarm(long wakeUp) {
            AlarmManager alarms = (AlarmManager) DownloadService.this.getSystemService("alarm");
            if (alarms == null) {
                Log.e(Constants.TAG, "couldn't get alarm manager");
                return;
            }
            if (Constants.LOGV) {
                Log.v(Constants.TAG, "scheduling retry in " + wakeUp + "ms");
            }
            Intent intent = new Intent("android.intent.action.DOWNLOAD_WAKEUP");
            intent.setClassName(DownloadService.this.getPackageName(), DownloadReceiver.class.getName());
            alarms.set(0, DownloadService.this.mSystemFacade.currentTimeMillis() + wakeUp, PendingIntent.getBroadcast(DownloadService.this, 0, intent, 1073741824));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeSpuriousFiles() {
        File[] files = Environment.getDownloadCacheDirectory().listFiles();
        if (files != null) {
            HashSet<String> fileSet = new HashSet<>();
            for (int i = 0; i < files.length; i++) {
                if (!files[i].getName().equals(Constants.KNOWN_SPURIOUS_FILENAME) && !files[i].getName().equalsIgnoreCase(Constants.RECOVERY_DIRECTORY)) {
                    fileSet.add(files[i].getPath());
                }
            }
            Cursor cursor = getContentResolver().query(Downloads.ALL_DOWNLOADS_CONTENT_URI, new String[]{Downloads._DATA}, null, null, null);
            if (cursor != null) {
                if (cursor.moveToFirst()) {
                    do {
                        fileSet.remove(cursor.getString(0));
                    } while (cursor.moveToNext());
                }
                cursor.close();
            }
            for (String filename : fileSet) {
                if (Constants.LOGV) {
                    Log.v(Constants.TAG, "deleting spurious file " + filename);
                }
                new File(filename).delete();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void trimDatabase() {
        Cursor cursor = getContentResolver().query(Downloads.ALL_DOWNLOADS_CONTENT_URI, new String[]{"_id"}, "status >= '200'", null, Downloads.COLUMN_LAST_MODIFICATION);
        if (cursor == null) {
            Log.e(Constants.TAG, "null cursor in trimDatabase");
            return;
        }
        if (cursor.moveToFirst()) {
            int columnId = cursor.getColumnIndexOrThrow("_id");
            for (int numDelete = cursor.getCount() - 1000; numDelete > 0; numDelete--) {
                Uri downloadUri = ContentUris.withAppendedId(Downloads.ALL_DOWNLOADS_CONTENT_URI, cursor.getLong(columnId));
                getContentResolver().delete(downloadUri, null, null);
                if (!cursor.moveToNext()) {
                    break;
                }
            }
        }
        cursor.close();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public DownloadInfo insertDownload(DownloadInfo.Reader reader, long now) {
        DownloadInfo info = reader.newDownloadInfo(this, this.mSystemFacade);
        this.mDownloads.put(Long.valueOf(info.mId), info);
        if (Constants.LOGVV) {
            info.logVerboseInfo();
        }
        info.startIfReady(now);
        return info;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateDownload(DownloadInfo.Reader reader, DownloadInfo info, long now) {
        int oldVisibility = info.mVisibility;
        int oldStatus = info.mStatus;
        reader.updateFromDatabase(info);
        boolean lostVisibility = oldVisibility == 1 && info.mVisibility != 1 && Downloads.isStatusCompleted(info.mStatus);
        boolean justCompleted = !Downloads.isStatusCompleted(oldStatus) && Downloads.isStatusCompleted(info.mStatus);
        if (lostVisibility || justCompleted) {
            this.mSystemFacade.cancelNotification(info.mId);
        }
        info.startIfReady(now);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void deleteDownload(long id) {
        DownloadInfo info = this.mDownloads.get(Long.valueOf(id));
        if (info.mStatus == 192) {
            info.mStatus = 490;
        }
        if (info.mDestination != 0 && info.mFileName != null) {
            new File(info.mFileName).delete();
        }
        this.mSystemFacade.cancelNotification(info.mId);
        this.mDownloads.remove(Long.valueOf(info.mId));
    }
}
