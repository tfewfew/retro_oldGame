package com.swd3emozillaonline.providers.downloads;

import android.app.Notification;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.telephony.TelephonyManager;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
class RealSystemFacade implements SystemFacade {
    private static final long DOWNLOAD_MAX_BYTES_OVER_MOBILE = 2147483648L;
    private static final long DOWNLOAD_RECOMMENDED_MAX_BYTES_OVER_MOBILE = 1073741824;
    private Context mContext;
    private NotificationManager mNotificationManager;

    public RealSystemFacade(Context context) {
        this.mContext = context;
        this.mNotificationManager = (NotificationManager) this.mContext.getSystemService("notification");
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public long currentTimeMillis() {
        return System.currentTimeMillis();
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public Integer getActiveNetworkType() {
        ConnectivityManager connectivity = (ConnectivityManager) this.mContext.getSystemService("connectivity");
        if (connectivity == null) {
            Log.w(Constants.TAG, "couldn't get connectivity manager");
            return null;
        }
        NetworkInfo activeInfo = connectivity.getActiveNetworkInfo();
        if (activeInfo == null) {
            if (!Constants.LOGVV) {
                return null;
            }
            Log.v(Constants.TAG, "network is not available");
            return null;
        }
        return Integer.valueOf(activeInfo.getType());
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public boolean isNetworkRoaming() {
        ConnectivityManager connectivity = (ConnectivityManager) this.mContext.getSystemService("connectivity");
        if (connectivity == null) {
            Log.w(Constants.TAG, "couldn't get connectivity manager");
            return false;
        }
        NetworkInfo info = connectivity.getActiveNetworkInfo();
        boolean isMobile = info != null && info.getType() == 0;
        TelephonyManager mgr = (TelephonyManager) this.mContext.getSystemService("phone");
        boolean isRoaming = isMobile && mgr.isNetworkRoaming();
        if (Constants.LOGVV && isRoaming) {
            Log.v(Constants.TAG, "network is roaming");
        }
        return isRoaming;
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public Long getMaxBytesOverMobile() {
        return Long.valueOf(DOWNLOAD_MAX_BYTES_OVER_MOBILE);
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public Long getRecommendedMaxBytesOverMobile() {
        return Long.valueOf(DOWNLOAD_RECOMMENDED_MAX_BYTES_OVER_MOBILE);
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public void sendBroadcast(Intent intent) {
        this.mContext.sendBroadcast(intent);
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public boolean userOwnsPackage(int uid, String packageName) throws PackageManager.NameNotFoundException {
        return this.mContext.getPackageManager().getApplicationInfo(packageName, 0).uid == uid;
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public void postNotification(long id, Notification notification) {
        this.mNotificationManager.notify((int) id, notification);
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public void cancelNotification(long id) {
        this.mNotificationManager.cancel((int) id);
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public void cancelAllNotifications() {
        this.mNotificationManager.cancelAll();
    }

    @Override // com.swd3emozillaonline.providers.downloads.SystemFacade
    public void startThread(Thread thread) {
        thread.start();
    }
}
