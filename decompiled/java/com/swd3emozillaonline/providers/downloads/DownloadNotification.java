package com.swd3emozillaonline.providers.downloads;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.ContentUris;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.widget.RemoteViews;
import com.softstar.swd3e.R;
import java.util.Collection;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
class DownloadNotification {
    static final String LOGTAG = "DownloadNotification";
    static final String WHERE_COMPLETED = "status >= '200' AND visibility == '1'";
    static final String WHERE_RUNNING = "(status >= '100') AND (status <= '199') AND (visibility IS NULL OR visibility == '0' OR visibility == '1')";
    Context mContext;
    HashMap<String, NotificationItem> mNotifications = new HashMap<>();
    private SystemFacade mSystemFacade;

    static class NotificationItem {
        String mDescription;
        int mId;
        String mPackageName;
        long mTotalCurrent = 0;
        long mTotalTotal = 0;
        int mTitleCount = 0;
        String[] mTitles = new String[2];
        String mPausedText = null;

        NotificationItem() {
        }

        void addItem(String title, long currentBytes, long totalBytes) {
            this.mTotalCurrent += currentBytes;
            if (totalBytes <= 0 || this.mTotalTotal == -1) {
                this.mTotalTotal = -1L;
            } else {
                this.mTotalTotal += totalBytes;
            }
            if (this.mTitleCount < 2) {
                this.mTitles[this.mTitleCount] = title;
            }
            this.mTitleCount++;
        }
    }

    DownloadNotification(Context ctx, SystemFacade systemFacade) {
        this.mContext = ctx;
        this.mSystemFacade = systemFacade;
    }

    public void updateNotification(Collection<DownloadInfo> downloads) {
        updateActiveNotification(downloads);
        updateCompletedNotification(downloads);
    }

    private void updateActiveNotification(Collection<DownloadInfo> downloads) {
        NotificationItem item;
        this.mNotifications.clear();
        for (DownloadInfo download : downloads) {
            if (isActiveAndVisible(download)) {
                String packageName = download.mPackage;
                long max = download.mTotalBytes;
                long progress = download.mCurrentBytes;
                long id = download.mId;
                String title = download.mTitle;
                if (title == null || title.length() == 0) {
                    title = this.mContext.getResources().getString(R.string.download_unknown_title);
                }
                if (this.mNotifications.containsKey(packageName)) {
                    item = this.mNotifications.get(packageName);
                    item.addItem(title, progress, max);
                } else {
                    item = new NotificationItem();
                    item.mId = (int) id;
                    item.mPackageName = packageName;
                    item.mDescription = download.mDescription;
                    item.addItem(title, progress, max);
                    this.mNotifications.put(packageName, item);
                }
                if (download.mStatus == 196 && item.mPausedText == null) {
                    item.mPausedText = this.mContext.getResources().getString(R.string.notification_need_wifi_for_size);
                }
            }
        }
        for (NotificationItem item2 : this.mNotifications.values()) {
            Notification n = new Notification();
            boolean hasPausedText = item2.mPausedText != null;
            int iconResource = android.R.drawable.stat_sys_download;
            if (hasPausedText) {
                iconResource = android.R.drawable.stat_sys_warning;
            }
            n.icon = iconResource;
            n.flags |= 2;
            RemoteViews expandedView = new RemoteViews(this.mContext.getPackageName(), R.layout.status_bar_ongoing_event_progress_bar);
            StringBuilder title2 = new StringBuilder(item2.mTitles[0]);
            if (item2.mTitleCount > 1) {
                title2.append(this.mContext.getString(R.string.notification_filename_separator));
                title2.append(item2.mTitles[1]);
                n.number = item2.mTitleCount;
                if (item2.mTitleCount > 2) {
                    title2.append(this.mContext.getString(R.string.notification_filename_extras, Integer.valueOf(item2.mTitleCount - 2)));
                }
            } else {
                expandedView.setTextViewText(R.id.description, item2.mDescription);
            }
            expandedView.setTextViewText(R.id.title, title2);
            if (hasPausedText) {
                expandedView.setViewVisibility(R.id.progress_bar, 8);
                expandedView.setTextViewText(R.id.paused_text, item2.mPausedText);
            } else {
                expandedView.setViewVisibility(R.id.paused_text, 8);
                expandedView.setProgressBar(R.id.progress_bar, (int) item2.mTotalTotal, (int) item2.mTotalCurrent, item2.mTotalTotal == -1);
            }
            expandedView.setTextViewText(R.id.progress_text, getDownloadingText(item2.mTotalTotal, item2.mTotalCurrent));
            expandedView.setImageViewResource(R.id.appIcon, iconResource);
            n.contentView = expandedView;
            Intent intent = new Intent("android.intent.action.DOWNLOAD_LIST");
            intent.setClassName(this.mContext.getPackageName(), DownloadReceiver.class.getName());
            intent.setData(ContentUris.withAppendedId(Downloads.ALL_DOWNLOADS_CONTENT_URI, item2.mId));
            intent.putExtra("multiple", item2.mTitleCount > 1);
            n.contentIntent = PendingIntent.getBroadcast(this.mContext, 0, intent, 0);
            this.mSystemFacade.postNotification(item2.mId, n);
        }
    }

    private void updateCompletedNotification(Collection<DownloadInfo> downloads) {
        String caption;
        Intent intent;
        for (DownloadInfo download : downloads) {
            if (isCompleteAndVisible(download)) {
                Notification n = new Notification();
                n.icon = android.R.drawable.stat_sys_download_done;
                long id = download.mId;
                String title = download.mTitle;
                if (title == null || title.length() == 0) {
                    title = this.mContext.getResources().getString(R.string.download_unknown_title);
                }
                Uri contentUri = ContentUris.withAppendedId(Downloads.ALL_DOWNLOADS_CONTENT_URI, id);
                if (Downloads.isStatusError(download.mStatus)) {
                    caption = this.mContext.getResources().getString(R.string.notification_download_failed);
                    intent = new Intent("android.intent.action.DOWNLOAD_LIST");
                } else {
                    caption = this.mContext.getResources().getString(R.string.notification_download_complete);
                    if (download.mDestination == 0) {
                        intent = new Intent("android.intent.action.DOWNLOAD_OPEN");
                    } else {
                        intent = new Intent("android.intent.action.DOWNLOAD_LIST");
                    }
                }
                intent.setClassName(this.mContext.getPackageName(), DownloadReceiver.class.getName());
                intent.setData(contentUri);
                n.when = download.mLastMod;
                n.setLatestEventInfo(this.mContext, title, caption, PendingIntent.getBroadcast(this.mContext, 0, intent, 0));
                Intent intent2 = new Intent("android.intent.action.DOWNLOAD_HIDE");
                intent2.setClassName(this.mContext.getPackageName(), DownloadReceiver.class.getName());
                intent2.setData(contentUri);
                n.deleteIntent = PendingIntent.getBroadcast(this.mContext, 0, intent2, 0);
                this.mSystemFacade.postNotification(download.mId, n);
            }
        }
    }

    private boolean isActiveAndVisible(DownloadInfo download) {
        return 100 <= download.mStatus && download.mStatus < 200 && download.mVisibility != 2;
    }

    private boolean isCompleteAndVisible(DownloadInfo download) {
        return download.mStatus >= 200 && download.mVisibility == 1;
    }

    private String getDownloadingText(long totalBytes, long currentBytes) {
        if (totalBytes <= 0) {
            return "";
        }
        long progress = (100 * currentBytes) / totalBytes;
        StringBuilder sb = new StringBuilder();
        sb.append(progress);
        sb.append('%');
        return sb.toString();
    }
}
