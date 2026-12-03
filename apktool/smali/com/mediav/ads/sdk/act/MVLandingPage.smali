.class public Lcom/mediav/ads/sdk/act/MVLandingPage;
.super Landroid/app/Activity;


# instance fields
.field private a:Landroid/webkit/WebView;

.field private b:Landroid/widget/ImageButton;

.field private c:Ljava/lang/String;

.field private d:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->b:Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->d:Landroid/widget/ProgressBar;

    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/act/MVLandingPage;)Landroid/widget/ProgressBar;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->d:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method private a()V
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "hash"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    iget-object v0, v0, Lcom/mediav/ads/sdk/model/k;->Y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-nez v0, :cond_1

    :goto_1
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->finish()V

    return-void

    :cond_1
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/b/a;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/b/a;->x()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/b/a;->v()Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v3

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/b/a;->w()Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-interface {v3, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewDismissedLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method static synthetic b(Lcom/mediav/ads/sdk/act/MVLandingPage;)V
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "hash"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    iget-object v0, v0, Lcom/mediav/ads/sdk/model/k;->Y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-nez v0, :cond_1

    :goto_1
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->finish()V

    return-void

    :cond_1
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/b/a;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/b/a;->x()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/b/a;->v()Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v3

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/b/a;->w()Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-interface {v3, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewDismissedLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    const/4 v5, 0x1

    const-wide v8, 0x4046800000000000L    # 45.0

    const/4 v4, -0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    const v2, 0x1010078

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->d:Landroid/widget/ProgressBar;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {v1, v4, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xc

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0, v5}, Lcom/mediav/ads/sdk/act/MVLandingPage;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "click"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->c:Ljava/lang/String;

    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v4, Landroid/webkit/WebView;

    invoke-direct {v4, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    iget-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    iget-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    new-instance v5, Lcom/mediav/ads/sdk/act/a;

    invoke-direct {v5, p0}, Lcom/mediav/ads/sdk/act/a;-><init>(Lcom/mediav/ads/sdk/act/MVLandingPage;)V

    invoke-virtual {v4, v5}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    new-instance v5, Lcom/mediav/ads/sdk/act/b;

    invoke-direct {v5, p0}, Lcom/mediav/ads/sdk/act/b;-><init>(Lcom/mediav/ads/sdk/act/MVLandingPage;)V

    invoke-virtual {v4, v5}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    iget-object v5, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u6253\u5f00\u843d\u5730\u9875 URL="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->a:Landroid/webkit/WebView;

    invoke-virtual {v2, v4, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/ImageButton;

    invoke-direct {v0, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->b:Landroid/widget/ImageButton;

    :try_start_0
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v6, "mediav_ad_close.png"

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-object v4, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->b:Landroid/widget/ImageButton;

    invoke-virtual {v4, v0}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->b:Landroid/widget/ImageButton;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ap()D

    move-result-wide v4

    mul-double/2addr v4, v8

    double-to-int v0, v4

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ap()D

    move-result-wide v4

    mul-double/2addr v4, v8

    double-to-int v4, v4

    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v0, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xb

    invoke-virtual {v5, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->b:Landroid/widget/ImageButton;

    invoke-virtual {v2, v0, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->b:Landroid/widget/ImageButton;

    new-instance v4, Lcom/mediav/ads/sdk/act/c;

    invoke-direct {v4, p0}, Lcom/mediav/ads/sdk/act/c;-><init>(Lcom/mediav/ads/sdk/act/MVLandingPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/act/MVLandingPage;->d:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v2, v3}, Lcom/mediav/ads/sdk/act/MVLandingPage;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :catch_0
    move-exception v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u83b7\u53d6\u56fe\u7247\u8d44\u6e90\u5931\u8d25 \u8d44\u6e90:Close Error:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
