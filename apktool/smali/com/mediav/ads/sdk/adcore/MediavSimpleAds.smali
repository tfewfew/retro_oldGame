.class public Lcom/mediav/ads/sdk/adcore/MediavSimpleAds;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initSimpleBanner(Landroid/view/ViewGroup;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 6

    new-instance v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;

    sget-object v3, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/mediav/ads/sdk/adcore/MediavAdView;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/mediav/ads/sdk/adcore/AD_TYPE;Ljava/lang/Boolean;Landroid/content/Context;)V

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/h;->C()Lcom/mediav/ads/sdk/model/h;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/mediav/ads/sdk/model/h;->a(Landroid/app/Activity;Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    return-object v0
.end method

.method public static initSimpleInterstitial(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 10

    const/4 v2, -0x1

    const-wide/high16 v4, 0x3fe8000000000000L    # 0.75

    invoke-static {}, Lcom/mediav/ads/sdk/model/h;->C()Lcom/mediav/ads/sdk/model/h;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediav/ads/sdk/model/h;->a(Landroid/app/Activity;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mediav/ads/sdk/e/f;->d(Landroid/content/Context;)V

    if-nez v0, :cond_1

    new-instance v6, Landroid/widget/RelativeLayout;

    invoke-direct {v6, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v7, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ao()[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-double v2, v1

    mul-double/2addr v2, v4

    double-to-int v8, v2

    const/4 v1, 0x1

    aget v0, v0, v1

    int-to-double v0, v0

    mul-double/2addr v0, v4

    double-to-int v9, v0

    new-instance v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;

    sget-object v3, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/mediav/ads/sdk/adcore/MediavAdView;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/mediav/ads/sdk/adcore/AD_TYPE;Ljava/lang/Boolean;Landroid/content/Context;)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v8, v9}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p0, :cond_0

    invoke-virtual {p0, v6, v7}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/h;->C()Lcom/mediav/ads/sdk/model/h;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Lcom/mediav/ads/sdk/model/h;->b(Landroid/app/Activity;Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->showAds()V

    goto :goto_0
.end method

.method public static reloadInterstitial(Landroid/app/Activity;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    invoke-static {}, Lcom/mediav/ads/sdk/model/h;->C()Lcom/mediav/ads/sdk/model/h;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediav/ads/sdk/model/h;->a(Landroid/app/Activity;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->forceRefresh()V

    :cond_0
    return-object v0
.end method

.method public static unregisterMediavReceiver(Landroid/app/Activity;)V
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/model/k;->D()Lcom/mediav/ads/sdk/model/SystemReceiver;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
