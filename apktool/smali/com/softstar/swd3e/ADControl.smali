.class public Lcom/softstar/swd3e/ADControl;
.super Ljava/lang/Object;
.source "ADControl.java"


# static fields
.field private static AD1_Time:I = 0x0

.field private static AD2_Time:I = 0x0

.field public static ADControl_inited:Z = false

.field private static AD_CBI_Time:I = 0x0

.field public static AD_CBI_on:Z = false

.field public static ADbar:Z = false

.field private static Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView; = null

.field private static Ad360insert:Lcom/mediav/ads/sdk/adcore/MediavAdView; = null

.field private static Ad360view:Landroid/widget/RelativeLayout; = null

.field public static BANNER_h:I = 0x0

.field public static BANNER_w:I = 0x0

.field private static final LOG_TAG:Ljava/lang/String; = "BannerAdListener"

.field private static Last_adReq:I

.field public static adReq:I

.field private static adView:Lcom/google/android/gms/ads/AdView;

.field public static adwindow:Landroid/widget/RelativeLayout;

.field private static closeAD:Landroid/widget/ImageButton;

.field public static context:Landroid/content/Context;

.field private static interstitial:Lcom/google/android/gms/ads/InterstitialAd;

.field public static isFirest:Z

.field private static isInit:Z

.field public static isPause:Z

.field private static isTest:Z

.field private static lasttimedelay:J

.field private static lasttimetrick:J

.field private static mHandlerTime:Landroid/os/Handler;

.field private static m_nTime:J

.field private static m_nTime2:J

.field public static m_nTime_AD_CBI:J

.field private static mainSleep:Z

.field public static sw_fight:Z

.field public static sw_store:Z

.field public static sw_video:Z

.field private static final timerRun:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 22
    sput v0, Lcom/softstar/swd3e/ADControl;->adReq:I

    .line 23
    sput v0, Lcom/softstar/swd3e/ADControl;->Last_adReq:I

    .line 25
    sput-boolean v0, Lcom/softstar/swd3e/ADControl;->isTest:Z

    .line 26
    sput-boolean v0, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    .line 27
    sput-boolean v0, Lcom/softstar/swd3e/ADControl;->AD_CBI_on:Z

    .line 29
    sput-boolean v0, Lcom/softstar/swd3e/ADControl;->ADControl_inited:Z

    .line 31
    sput-boolean v1, Lcom/softstar/swd3e/ADControl;->sw_fight:Z

    .line 32
    sput-boolean v1, Lcom/softstar/swd3e/ADControl;->sw_video:Z

    .line 33
    sput-boolean v1, Lcom/softstar/swd3e/ADControl;->sw_store:Z

    .line 35
    sput-boolean v0, Lcom/softstar/swd3e/ADControl;->mainSleep:Z

    .line 36
    sput-boolean v0, Lcom/softstar/swd3e/ADControl;->isInit:Z

    .line 37
    sput-boolean v1, Lcom/softstar/swd3e/ADControl;->isPause:Z

    .line 38
    sput-boolean v1, Lcom/softstar/swd3e/ADControl;->isFirest:Z

    .line 42
    sput-object v2, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .line 43
    sput-object v2, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    .line 44
    sput-object v2, Lcom/softstar/swd3e/ADControl;->Ad360insert:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .line 52
    sput-object v2, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    .line 61
    sget v0, Lcom/softstar/swd3e/ADControl;->AD1_Time:I

    int-to-long v0, v0

    sput-wide v0, Lcom/softstar/swd3e/ADControl;->m_nTime:J

    .line 62
    sput-wide v4, Lcom/softstar/swd3e/ADControl;->m_nTime2:J

    .line 63
    sput-wide v4, Lcom/softstar/swd3e/ADControl;->m_nTime_AD_CBI:J

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/softstar/swd3e/ADControl;->mHandlerTime:Landroid/os/Handler;

    .line 65
    sput-wide v4, Lcom/softstar/swd3e/ADControl;->lasttimetrick:J

    .line 66
    const-wide/16 v0, 0xa

    sput-wide v0, Lcom/softstar/swd3e/ADControl;->lasttimedelay:J

    .line 67
    new-instance v0, Lcom/softstar/swd3e/ADControl$1;

    invoke-direct {v0}, Lcom/softstar/swd3e/ADControl$1;-><init>()V

    sput-object v0, Lcom/softstar/swd3e/ADControl;->timerRun:Ljava/lang/Runnable;

    .line 155
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static AdRequestBuild()Lcom/google/android/gms/ads/AdRequest;
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 594
    sget-boolean v1, Lcom/softstar/swd3e/ADControl;->isTest:Z

    if-eqz v1, :cond_0

    .line 597
    new-instance v1, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    .line 598
    sget-object v2, Lcom/google/android/gms/ads/AdRequest;->DEVICE_ID_EMULATOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 599
    const-string v2, "B3EEABB8EE11C2BE770B684D95219ECB"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 600
    const-string v2, "8BE62D89563CDDC80EC4B4C1AEF6B027"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 601
    const-string v2, "0FB2391319A9AE6F974E0A9FE17E47E8"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 602
    const-string v2, "306E0081A0D559B88819BBF6416A26C9"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 603
    const-string v2, "E71C8445C7AC591C37A7F6E294C460BA"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 604
    const-string v2, "B23E02047157D38BC13915A2FBF947B7"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 605
    const-string v2, "1DADD4AE593E83C4D0E3EF9A843A5E92"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 606
    const-string v2, "E21AE0D3F6CB062183F0E23E176E2EF4"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 607
    const-string v2, "5F58D7D4993C38C90FB2ADA9C668B0BC"

    invoke-virtual {v1, v2}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 608
    invoke-virtual {v1, v3}, Lcom/google/android/gms/ads/AdRequest$Builder;->tagForChildDirectedTreatment(Z)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 609
    invoke-virtual {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    .line 617
    .local v0, "adRequest":Lcom/google/android/gms/ads/AdRequest;
    :goto_0
    return-object v0

    .line 614
    .end local v0    # "adRequest":Lcom/google/android/gms/ads/AdRequest;
    :cond_0
    new-instance v1, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    .line 615
    invoke-virtual {v1, v3}, Lcom/google/android/gms/ads/AdRequest$Builder;->tagForChildDirectedTreatment(Z)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v1

    .line 616
    invoke-virtual {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    .line 617
    .restart local v0    # "adRequest":Lcom/google/android/gms/ads/AdRequest;
    goto :goto_0
.end method

.method public static BannerGetVisibility()I
    .locals 1

    .prologue
    .line 159
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    if-nez v0, :cond_0

    .line 160
    sget-object v0, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->getVisibility()I

    move-result v0

    .line 162
    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    goto :goto_0
.end method

.method public static BannerPause()V
    .locals 1

    .prologue
    .line 184
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    if-nez v0, :cond_0

    .line 185
    sget-object v0, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->pause()V

    .line 186
    :cond_0
    return-void
.end method

.method public static BannerResume()V
    .locals 1

    .prologue
    .line 189
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    if-nez v0, :cond_0

    .line 190
    sget-object v0, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->resume()V

    .line 191
    :cond_0
    return-void
.end method

.method public static BannerSetVisibility(I)V
    .locals 3
    .param p0, "value"    # I

    .prologue
    .line 166
    const-string v0, "AD_CTRL"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "BannerSetVisibility "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    if-nez v0, :cond_0

    .line 168
    sget-object v0, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/ads/AdView;->setVisibility(I)V

    .line 181
    :goto_0
    return-void

    .line 171
    :cond_0
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 172
    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    .line 174
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->showAds()V

    .line 179
    :goto_1
    sget-object v0, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto :goto_0

    .line 178
    :cond_1
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->closeAds()V

    goto :goto_1
.end method

.method public static ChangeSDLSize()V
    .locals 0

    .prologue
    .line 206
    return-void
.end method

.method static synthetic access$0()J
    .locals 2

    .prologue
    .line 65
    sget-wide v0, Lcom/softstar/swd3e/ADControl;->lasttimetrick:J

    return-wide v0
.end method

.method static synthetic access$1(J)V
    .locals 0

    .prologue
    .line 65
    sput-wide p0, Lcom/softstar/swd3e/ADControl;->lasttimetrick:J

    return-void
.end method

.method static synthetic access$10()J
    .locals 2

    .prologue
    .line 66
    sget-wide v0, Lcom/softstar/swd3e/ADControl;->lasttimedelay:J

    return-wide v0
.end method

.method static synthetic access$11(I)V
    .locals 0

    .prologue
    .line 23
    sput p0, Lcom/softstar/swd3e/ADControl;->Last_adReq:I

    return-void
.end method

.method static synthetic access$12()I
    .locals 1

    .prologue
    .line 60
    sget v0, Lcom/softstar/swd3e/ADControl;->AD_CBI_Time:I

    return v0
.end method

.method static synthetic access$13()I
    .locals 1

    .prologue
    .line 59
    sget v0, Lcom/softstar/swd3e/ADControl;->AD2_Time:I

    return v0
.end method

.method static synthetic access$14()Lcom/google/android/gms/ads/InterstitialAd;
    .locals 1

    .prologue
    .line 52
    sget-object v0, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    return-object v0
.end method

.method static synthetic access$15()Lcom/google/android/gms/ads/AdRequest;
    .locals 1

    .prologue
    .line 590
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->AdRequestBuild()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$16()Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    .prologue
    .line 44
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360insert:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-object v0
.end method

.method static synthetic access$17()I
    .locals 1

    .prologue
    .line 23
    sget v0, Lcom/softstar/swd3e/ADControl;->Last_adReq:I

    return v0
.end method

.method static synthetic access$18()I
    .locals 1

    .prologue
    .line 58
    sget v0, Lcom/softstar/swd3e/ADControl;->AD1_Time:I

    return v0
.end method

.method static synthetic access$2()J
    .locals 2

    .prologue
    .line 61
    sget-wide v0, Lcom/softstar/swd3e/ADControl;->m_nTime:J

    return-wide v0
.end method

.method static synthetic access$3(J)V
    .locals 0

    .prologue
    .line 61
    sput-wide p0, Lcom/softstar/swd3e/ADControl;->m_nTime:J

    return-void
.end method

.method static synthetic access$4()J
    .locals 2

    .prologue
    .line 62
    sget-wide v0, Lcom/softstar/swd3e/ADControl;->m_nTime2:J

    return-wide v0
.end method

.method static synthetic access$5(J)V
    .locals 0

    .prologue
    .line 62
    sput-wide p0, Lcom/softstar/swd3e/ADControl;->m_nTime2:J

    return-void
.end method

.method static synthetic access$6()Z
    .locals 1

    .prologue
    .line 35
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->mainSleep:Z

    return v0
.end method

.method static synthetic access$7(Z)V
    .locals 0

    .prologue
    .line 35
    sput-boolean p0, Lcom/softstar/swd3e/ADControl;->mainSleep:Z

    return-void
.end method

.method static synthetic access$8(J)V
    .locals 0

    .prologue
    .line 66
    sput-wide p0, Lcom/softstar/swd3e/ADControl;->lasttimedelay:J

    return-void
.end method

.method static synthetic access$9()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 64
    sget-object v0, Lcom/softstar/swd3e/ADControl;->mHandlerTime:Landroid/os/Handler;

    return-object v0
.end method

.method public static close()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 241
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isInit:Z

    if-nez v0, :cond_0

    .line 249
    :goto_0
    return-void

    .line 242
    :cond_0
    const-string v0, "AD_CTRL"

    const-string v1, "close."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/softstar/swd3e/ADControl;->m_nTime:J

    .line 244
    invoke-static {v2}, Lcom/softstar/swd3e/ADControl;->BannerSetVisibility(I)V

    .line 245
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerPause()V

    .line 246
    sget-object v0, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 247
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->ChangeSDLSize()V

    goto :goto_0
.end method

.method public static getBannerHeight(Landroid/content/Context;)I
    .locals 1
    .param p0, "c"    # Landroid/content/Context;

    .prologue
    .line 318
    sget-object v0, Lcom/google/android/gms/ads/AdSize;->BANNER:Lcom/google/android/gms/ads/AdSize;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/ads/AdSize;->getHeightInPixels(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public static getErrorReason(I)Ljava/lang/String;
    .locals 1
    .param p0, "errorCode"    # I

    .prologue
    .line 573
    const-string v0, ""

    .line 574
    .local v0, "errorReason":Ljava/lang/String;
    packed-switch p0, :pswitch_data_0

    .line 588
    :goto_0
    return-object v0

    .line 576
    :pswitch_0
    const-string v0, "Internal error"

    .line 577
    goto :goto_0

    .line 579
    :pswitch_1
    const-string v0, "Invalid request"

    .line 580
    goto :goto_0

    .line 582
    :pswitch_2
    const-string v0, "Network Error"

    .line 583
    goto :goto_0

    .line 585
    :pswitch_3
    const-string v0, "No fill"

    goto :goto_0

    .line 574
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public static init(Landroid/content/Context;Landroid/widget/RelativeLayout;Landroid/widget/FrameLayout;Landroid/widget/RelativeLayout;Landroid/widget/ImageButton;)V
    .locals 10
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "mainlayout"    # Landroid/widget/RelativeLayout;
    .param p2, "ad"    # Landroid/widget/FrameLayout;
    .param p3, "adf"    # Landroid/widget/RelativeLayout;
    .param p4, "adbtn"    # Landroid/widget/ImageButton;

    .prologue
    const-wide/16 v8, 0xa

    const/4 v6, 0x1

    .line 323
    const-string v2, "AD_CTRL"

    const-string v3, "init."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    sput-object p0, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    .line 326
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    if-nez v2, :cond_0

    .line 569
    :goto_0
    return-void

    .line 328
    :cond_0
    const/4 v2, 0x0

    sput-boolean v2, Lcom/softstar/swd3e/ADControl;->isPause:Z

    .line 330
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->ADControl_inited:Z

    if-nez v2, :cond_1

    .line 332
    sget v2, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    mul-int/lit8 v2, v2, 0x3c

    mul-int/lit16 v2, v2, 0x3e8

    sput v2, Lcom/softstar/swd3e/ADControl;->AD1_Time:I

    .line 333
    sget v2, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    mul-int/lit8 v2, v2, 0x3c

    mul-int/lit16 v2, v2, 0x3e8

    sput v2, Lcom/softstar/swd3e/ADControl;->AD2_Time:I

    .line 334
    sget v2, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    mul-int/lit8 v2, v2, 0x3c

    mul-int/lit16 v2, v2, 0x3e8

    sput v2, Lcom/softstar/swd3e/ADControl;->AD_CBI_Time:I

    .line 335
    sget v2, Lcom/softstar/swd3e/ADControl;->AD1_Time:I

    int-to-long v2, v2

    sput-wide v2, Lcom/softstar/swd3e/ADControl;->m_nTime:J

    .line 336
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/softstar/swd3e/ADControl;->lasttimetrick:J

    .line 338
    sget-object v2, Lcom/google/android/gms/ads/AdSize;->BANNER:Lcom/google/android/gms/ads/AdSize;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/AdSize;->getHeightInPixels(Landroid/content/Context;)I

    move-result v2

    sput v2, Lcom/softstar/swd3e/ADControl;->BANNER_h:I

    .line 339
    sget-object v2, Lcom/google/android/gms/ads/AdSize;->BANNER:Lcom/google/android/gms/ads/AdSize;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/AdSize;->getWidthInPixels(Landroid/content/Context;)I

    move-result v2

    sput v2, Lcom/softstar/swd3e/ADControl;->BANNER_w:I

    .line 343
    :cond_1
    new-instance v0, Landroid/widget/FrameLayout;

    sget-object v2, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 344
    .local v0, "ADbase":Landroid/widget/FrameLayout;
    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 347
    new-instance v2, Landroid/widget/RelativeLayout;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/softstar/swd3e/ADControl;->adwindow:Landroid/widget/RelativeLayout;

    .line 348
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adwindow:Landroid/widget/RelativeLayout;

    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adwindow:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 351
    new-instance v2, Landroid/widget/ImageButton;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    .line 352
    sget-object v2, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    const v3, 0x7f020001

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 353
    sget-object v2, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {p4}, Landroid/widget/ImageButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    sget-object v2, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 355
    sget-object v2, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    new-instance v3, Lcom/softstar/swd3e/ADControl$2;

    invoke-direct {v3}, Lcom/softstar/swd3e/ADControl$2;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 363
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v2, :cond_4

    .line 365
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    if-eqz v2, :cond_4

    sget-object v2, Lcom/softstar/swd3e/StartActivity;->Ad360ID:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xa

    if-lt v2, v3, :cond_4

    .line 367
    new-instance v2, Landroid/widget/RelativeLayout;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    .line 368
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    sget v2, Lcom/softstar/swd3e/ADControl;->BANNER_w:I

    sget v3, Lcom/softstar/swd3e/ADControl;->BANNER_h:I

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 369
    .local v1, "layoutParams":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 370
    sget-object v2, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    sget-object v2, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->Ad360ID:Ljava/lang/String;

    sget-boolean v5, Lcom/softstar/swd3e/StartActivity;->Ad360debug:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v2, v3, v4, v5}, Lcom/mediav/ads/sdk/adcore/MediavSimpleAds;->initSimpleBanner(Landroid/view/ViewGroup;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v2

    sput-object v2, Lcom/softstar/swd3e/ADControl;->Ad360banner:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .line 376
    sget-object v2, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 377
    sget-object v2, Lcom/softstar/swd3e/ADControl;->Ad360view:Landroid/widget/RelativeLayout;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 384
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialEnable:Z

    if-eqz v2, :cond_2

    .line 387
    sget-object v2, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    sget-object v3, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialID:Ljava/lang/String;

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->Ad360debug:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/mediav/ads/sdk/adcore/MediavSimpleAds;->initSimpleInterstitial(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v2

    sput-object v2, Lcom/softstar/swd3e/ADControl;->Ad360insert:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .line 388
    sget-object v2, Lcom/softstar/swd3e/ADControl;->Ad360insert:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    new-instance v3, Lcom/softstar/swd3e/ADControl$3;

    invoke-direct {v3}, Lcom/softstar/swd3e/ADControl$3;-><init>()V

    invoke-virtual {v2, v3}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setAdEventListener(Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;)V

    .line 425
    sget-object v2, Lcom/softstar/swd3e/ADControl;->Ad360insert:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-virtual {v2}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->closeAds()V

    .line 429
    :cond_2
    sput-boolean v6, Lcom/softstar/swd3e/ADControl;->isInit:Z

    .line 430
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->ADControl_inited:Z

    if-nez v2, :cond_3

    .line 431
    sget-object v2, Lcom/softstar/swd3e/ADControl;->mHandlerTime:Landroid/os/Handler;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->timerRun:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 432
    :cond_3
    sput-boolean v6, Lcom/softstar/swd3e/ADControl;->ADControl_inited:Z

    goto/16 :goto_0

    .line 439
    .end local v1    # "layoutParams":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_4
    new-instance v2, Lcom/google/android/gms/ads/AdView;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/google/android/gms/ads/AdView;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    .line 440
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    sget-object v3, Lcom/google/android/gms/ads/AdSize;->BANNER:Lcom/google/android/gms/ads/AdSize;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/AdView;->setAdSize(Lcom/google/android/gms/ads/AdSize;)V

    .line 441
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    sget-object v3, Lcom/softstar/swd3e/StartActivity;->AdmobBunnerID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/AdView;->setAdUnitId(Ljava/lang/String;)V

    .line 444
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    new-instance v3, Lcom/softstar/swd3e/ADControl$4;

    invoke-direct {v3}, Lcom/softstar/swd3e/ADControl$4;-><init>()V

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/AdView;->setAdListener(Lcom/google/android/gms/ads/AdListener;)V

    .line 492
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->adwindow:Landroid/widget/RelativeLayout;

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/AdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adwindow:Landroid/widget/RelativeLayout;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 494
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adwindow:Landroid/widget/RelativeLayout;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 506
    sget-object v2, Lcom/softstar/swd3e/ADControl;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->AdRequestBuild()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/AdView;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    .line 510
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    if-eqz v2, :cond_5

    .line 512
    new-instance v2, Lcom/google/android/gms/ads/InterstitialAd;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/google/android/gms/ads/InterstitialAd;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    .line 513
    sget-object v2, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    sget-object v3, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/InterstitialAd;->setAdUnitId(Ljava/lang/String;)V

    .line 514
    sget-object v2, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    new-instance v3, Lcom/softstar/swd3e/ADControl$5;

    invoke-direct {v3}, Lcom/softstar/swd3e/ADControl$5;-><init>()V

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/InterstitialAd;->setAdListener(Lcom/google/android/gms/ads/AdListener;)V

    .line 560
    sget-object v2, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->AdRequestBuild()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/android/gms/ads/InterstitialAd;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    .line 563
    :cond_5
    sput-boolean v6, Lcom/softstar/swd3e/ADControl;->isInit:Z

    .line 564
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->ADControl_inited:Z

    if-nez v2, :cond_6

    .line 565
    sget-object v2, Lcom/softstar/swd3e/ADControl;->mHandlerTime:Landroid/os/Handler;

    sget-object v3, Lcom/softstar/swd3e/ADControl;->timerRun:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 566
    :cond_6
    sput-boolean v6, Lcom/softstar/swd3e/ADControl;->ADControl_inited:Z

    goto/16 :goto_0
.end method

.method public static openInterstitialAd()V
    .locals 6

    .prologue
    const-wide/16 v4, 0x0

    .line 269
    sget-boolean v0, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    if-nez v0, :cond_1

    .line 315
    :cond_0
    :goto_0
    return-void

    .line 271
    :cond_1
    sget-boolean v0, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v0, :cond_4

    sget-boolean v0, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialEnable:Z

    if-eqz v0, :cond_4

    .line 273
    sget-wide v0, Lcom/softstar/swd3e/ADControl;->m_nTime2:J

    sget v2, Lcom/softstar/swd3e/ADControl;->AD2_Time:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    .line 275
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v0, :cond_2

    .line 276
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-nez v0, :cond_2

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->pause()V

    .line 277
    :cond_2
    sput-wide v4, Lcom/softstar/swd3e/ADControl;->m_nTime2:J

    .line 278
    sget-object v0, Lcom/softstar/swd3e/ADControl;->Ad360insert:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->showAds()V

    goto :goto_0

    .line 282
    :cond_3
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v0, :cond_0

    .line 283
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->pause()V

    goto :goto_0

    .line 288
    :cond_4
    sget-boolean v0, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    if-nez v0, :cond_5

    .line 290
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v0, :cond_0

    .line 291
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->pause()V

    goto :goto_0

    .line 294
    :cond_5
    sget-object v0, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/InterstitialAd;->isLoaded()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 296
    sget-wide v0, Lcom/softstar/swd3e/ADControl;->m_nTime2:J

    sget v2, Lcom/softstar/swd3e/ADControl;->AD2_Time:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_7

    .line 298
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v0, :cond_6

    .line 299
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-nez v0, :cond_6

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->pause()V

    .line 300
    :cond_6
    sput-wide v4, Lcom/softstar/swd3e/ADControl;->m_nTime2:J

    .line 301
    sget-object v0, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/InterstitialAd;->show()V

    goto :goto_0

    .line 305
    :cond_7
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v0, :cond_0

    .line 306
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->pause()V

    goto :goto_0

    .line 311
    :cond_8
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-nez v0, :cond_9

    .line 312
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-nez v0, :cond_9

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->pause()V

    .line 313
    :cond_9
    sget-object v0, Lcom/softstar/swd3e/ADControl;->interstitial:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-static {}, Lcom/softstar/swd3e/ADControl;->AdRequestBuild()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/InterstitialAd;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    goto/16 :goto_0
.end method

.method public static pause()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 209
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isInit:Z

    if-nez v0, :cond_1

    .line 223
    :cond_0
    :goto_0
    return-void

    .line 211
    :cond_1
    const-string v0, "AD_CTRL"

    const-string v1, "pause."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    const/4 v0, 0x1

    sput-boolean v0, Lcom/softstar/swd3e/ADControl;->isPause:Z

    .line 214
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerPause()V

    .line 215
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerGetVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 217
    invoke-static {v2}, Lcom/softstar/swd3e/ADControl;->BannerSetVisibility(I)V

    .line 218
    sget-object v0, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 219
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->ChangeSDLSize()V

    goto :goto_0
.end method

.method public static quit()V
    .locals 2

    .prologue
    .line 261
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isInit:Z

    if-nez v0, :cond_0

    .line 264
    :goto_0
    return-void

    .line 262
    :cond_0
    sget-object v0, Lcom/softstar/swd3e/ADControl;->mHandlerTime:Landroid/os/Handler;

    sget-object v1, Lcom/softstar/swd3e/ADControl;->timerRun:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static resume()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 226
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isInit:Z

    if-nez v0, :cond_1

    .line 238
    :cond_0
    :goto_0
    return-void

    .line 228
    :cond_1
    const-string v0, "AD_CTRL"

    const-string v1, "resume."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    sput-boolean v4, Lcom/softstar/swd3e/ADControl;->isPause:Z

    .line 230
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerResume()V

    .line 231
    sget-wide v0, Lcom/softstar/swd3e/ADControl;->m_nTime:J

    sget v2, Lcom/softstar/swd3e/ADControl;->AD1_Time:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 233
    invoke-static {v4}, Lcom/softstar/swd3e/ADControl;->BannerSetVisibility(I)V

    .line 234
    sget-object v0, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 235
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->ChangeSDLSize()V

    goto :goto_0
.end method

.method public static show()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 252
    sget-boolean v0, Lcom/softstar/swd3e/ADControl;->isInit:Z

    if-nez v0, :cond_0

    .line 258
    :goto_0
    return-void

    .line 253
    :cond_0
    const-string v0, "AD_CTRL"

    const-string v1, "show."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    invoke-static {v2}, Lcom/softstar/swd3e/ADControl;->BannerSetVisibility(I)V

    .line 255
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerResume()V

    .line 256
    sget-object v0, Lcom/softstar/swd3e/ADControl;->closeAD:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 257
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->ChangeSDLSize()V

    goto :goto_0
.end method
