package com.swd3emozillaonline.providers.downloads;

import android.app.Notification;
import android.content.Intent;
import android.content.pm.PackageManager;

/* JADX INFO: loaded from: classes.dex */
interface SystemFacade {
    void cancelAllNotifications();

    void cancelNotification(long j);

    long currentTimeMillis();

    Integer getActiveNetworkType();

    Long getMaxBytesOverMobile();

    Long getRecommendedMaxBytesOverMobile();

    boolean isNetworkRoaming();

    void postNotification(long j, Notification notification);

    void sendBroadcast(Intent intent);

    void startThread(Thread thread);

    boolean userOwnsPackage(int i, String str) throws PackageManager.NameNotFoundException;
}
