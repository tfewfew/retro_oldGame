.class Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;
.super Ljava/lang/Object;
.source "RealSystemFacade.java"

# interfaces
.implements Lcom/swd3emozillaonline/providers/downloads/SystemFacade;


# static fields
.field private static final DOWNLOAD_MAX_BYTES_OVER_MOBILE:J = 0x80000000L

.field private static final DOWNLOAD_RECOMMENDED_MAX_BYTES_OVER_MOBILE:J = 0x40000000L


# instance fields
.field private mContext:Landroid/content/Context;

.field private mNotificationManager:Landroid/app/NotificationManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mContext:Landroid/content/Context;

    .line 22
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mContext:Landroid/content/Context;

    .line 23
    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 22
    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mNotificationManager:Landroid/app/NotificationManager;

    .line 24
    return-void
.end method


# virtual methods
.method public cancelAllNotifications()V
    .locals 1

    .prologue
    .line 104
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->cancelAll()V

    .line 105
    return-void
.end method

.method public cancelNotification(J)V
    .locals 3
    .param p1, "id"    # J

    .prologue
    .line 99
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mNotificationManager:Landroid/app/NotificationManager;

    long-to-int v1, p1

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 100
    return-void
.end method

.method public currentTimeMillis()J
    .locals 2

    .prologue
    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getActiveNetworkType()Ljava/lang/Integer;
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 31
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mContext:Landroid/content/Context;

    .line 32
    const-string v4, "connectivity"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 31
    check-cast v1, Landroid/net/ConnectivityManager;

    .line 33
    .local v1, "connectivity":Landroid/net/ConnectivityManager;
    if-nez v1, :cond_1

    .line 34
    const-string v3, "DownloadManager"

    const-string v4, "couldn\'t get connectivity manager"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    :cond_0
    :goto_0
    return-object v2

    .line 38
    :cond_1
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 39
    .local v0, "activeInfo":Landroid/net/NetworkInfo;
    if-nez v0, :cond_2

    .line 40
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_0

    .line 41
    const-string v3, "DownloadManager"

    const-string v4, "network is not available"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 45
    :cond_2
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0
.end method

.method public getMaxBytesOverMobile()Ljava/lang/Long;
    .locals 2

    .prologue
    .line 68
    const-wide v0, 0x80000000L

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getRecommendedMaxBytesOverMobile()Ljava/lang/Long;
    .locals 2

    .prologue
    .line 73
    const-wide/32 v0, 0x40000000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public isNetworkRoaming()Z
    .locals 9

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 49
    iget-object v7, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mContext:Landroid/content/Context;

    .line 50
    const-string v8, "connectivity"

    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 49
    check-cast v0, Landroid/net/ConnectivityManager;

    .line 51
    .local v0, "connectivity":Landroid/net/ConnectivityManager;
    if-nez v0, :cond_0

    .line 52
    const-string v5, "DownloadManager"

    const-string v7, "couldn\'t get connectivity manager"

    invoke-static {v5, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :goto_0
    return v6

    .line 56
    :cond_0
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 57
    .local v1, "info":Landroid/net/NetworkInfo;
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    if-nez v7, :cond_2

    move v2, v5

    .line 58
    .local v2, "isMobile":Z
    :goto_1
    iget-object v7, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mContext:Landroid/content/Context;

    .line 59
    const-string v8, "phone"

    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 58
    check-cast v4, Landroid/telephony/TelephonyManager;

    .line 60
    .local v4, "mgr":Landroid/telephony/TelephonyManager;
    if-eqz v2, :cond_3

    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result v7

    if-eqz v7, :cond_3

    move v3, v5

    .line 61
    .local v3, "isRoaming":Z
    :goto_2
    sget-boolean v5, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v5, :cond_1

    if-eqz v3, :cond_1

    .line 62
    const-string v5, "DownloadManager"

    const-string v6, "network is roaming"

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    move v6, v3

    .line 64
    goto :goto_0

    .end local v2    # "isMobile":Z
    .end local v3    # "isRoaming":Z
    .end local v4    # "mgr":Landroid/telephony/TelephonyManager;
    :cond_2
    move v2, v6

    .line 57
    goto :goto_1

    .restart local v2    # "isMobile":Z
    .restart local v4    # "mgr":Landroid/telephony/TelephonyManager;
    :cond_3
    move v3, v6

    .line 60
    goto :goto_2
.end method

.method public postNotification(JLandroid/app/Notification;)V
    .locals 3
    .param p1, "id"    # J
    .param p3, "notification"    # Landroid/app/Notification;

    .prologue
    .line 94
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mNotificationManager:Landroid/app/NotificationManager;

    long-to-int v1, p1

    invoke-virtual {v0, v1, p3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 95
    return-void
.end method

.method public sendBroadcast(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 78
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 79
    return-void
.end method

.method public startThread(Ljava/lang/Thread;)V
    .locals 0
    .param p1, "thread"    # Ljava/lang/Thread;

    .prologue
    .line 109
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 110
    return-void
.end method

.method public userOwnsPackage(ILjava/lang/String;)Z
    .locals 2
    .param p1, "uid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 84
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v1, p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method
