.class Lcom/softstar/swd3e/ADControl$1;
.super Ljava/lang/Object;
.source "ADControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softstar/swd3e/ADControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$0()J

    move-result-wide v4

    sub-long v0, v2, v4

    .line 73
    .local v0, "timetrick":J
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/softstar/swd3e/ADControl;->access$1(J)V

    .line 75
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$2()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-static {v2, v3}, Lcom/softstar/swd3e/ADControl;->access$3(J)V

    .line 76
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$4()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-static {v2, v3}, Lcom/softstar/swd3e/ADControl;->access$5(J)V

    .line 77
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    if-eqz v2, :cond_0

    .line 78
    sget-wide v2, Lcom/softstar/swd3e/ADControl;->m_nTime_AD_CBI:J

    add-long/2addr v2, v0

    sput-wide v2, Lcom/softstar/swd3e/ADControl;->m_nTime_AD_CBI:J

    .line 80
    :cond_0
    sget-boolean v2, Lcom/softstar/swd3e/SDLActivity;->mIsPaused:Z

    if-eqz v2, :cond_2

    .line 82
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$6()Z

    move-result v2

    if-nez v2, :cond_1

    .line 84
    invoke-static {v7}, Lcom/softstar/swd3e/ADControl;->access$7(Z)V

    .line 85
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v2, :cond_1

    .line 86
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerPause()V

    .line 88
    :cond_1
    const-wide/16 v2, 0x3e8

    invoke-static {v2, v3}, Lcom/softstar/swd3e/ADControl;->access$8(J)V

    .line 89
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$9()Landroid/os/Handler;

    move-result-object v2

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$10()J

    move-result-wide v4

    invoke-virtual {v2, p0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 154
    :goto_0
    return-void

    .line 94
    :cond_2
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$6()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 96
    invoke-static {v6}, Lcom/softstar/swd3e/ADControl;->access$7(Z)V

    .line 97
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v2, :cond_3

    .line 98
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerResume()V

    .line 102
    :cond_3
    sget v2, Lcom/softstar/swd3e/ADControl;->adReq:I

    if-lez v2, :cond_4

    .line 104
    sget v2, Lcom/softstar/swd3e/ADControl;->adReq:I

    packed-switch v2, :pswitch_data_0

    .line 121
    :goto_1
    sget v2, Lcom/softstar/swd3e/ADControl;->adReq:I

    invoke-static {v2}, Lcom/softstar/swd3e/ADControl;->access$11(I)V

    .line 122
    sput v6, Lcom/softstar/swd3e/ADControl;->adReq:I

    .line 124
    :cond_4
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    if-eqz v2, :cond_5

    .line 126
    sget-wide v2, Lcom/softstar/swd3e/ADControl;->m_nTime_AD_CBI:J

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$12()I

    move-result v4

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_5

    .line 128
    sput-boolean v7, Lcom/softstar/swd3e/ADControl;->AD_CBI_on:Z

    .line 131
    :cond_5
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$4()J

    move-result-wide v2

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$13()I

    move-result v4

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_6

    .line 133
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$14()Lcom/google/android/gms/ads/InterstitialAd;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 134
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$14()Lcom/google/android/gms/ads/InterstitialAd;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/ads/InterstitialAd;->isLoaded()Z

    move-result v2

    if-nez v2, :cond_6

    .line 135
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$14()Lcom/google/android/gms/ads/InterstitialAd;

    move-result-object v2

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$15()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/InterstitialAd;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    .line 146
    :cond_6
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v2, :cond_7

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$17()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_7

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$2()J

    move-result-wide v2

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$18()I

    move-result v4

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_7

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerGetVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_7

    .line 148
    const-string v2, "AD_STAT"

    const-string v3, "BANNER show."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->show()V

    .line 151
    :cond_7
    const-wide/16 v2, 0xa

    invoke-static {v2, v3}, Lcom/softstar/swd3e/ADControl;->access$8(J)V

    .line 152
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$9()Landroid/os/Handler;

    move-result-object v2

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$10()J

    move-result-wide v4

    invoke-virtual {v2, p0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_0

    .line 108
    :pswitch_0
    const-string v2, "AD_STAT"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "InterstitialAd. itimer="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$4()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->openInterstitialAd()V

    goto/16 :goto_1

    .line 113
    :pswitch_1
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->pause()V

    .line 114
    const-string v2, "AD_STAT"

    const-string v3, "BANNER disable"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 117
    :pswitch_2
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->resume()V

    .line 118
    const-string v2, "AD_STAT"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BANNER Enable. timer="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->access$2()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 104
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method
