.class public Lcom/mediav/ads/test/TEST_AD;
.super Landroid/app/Activity;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a(Landroid/view/ViewGroup;)V
    .locals 2

    const-string v0, "Pk5vPms1iR"

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p1, p0, v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavSimpleAds;->initSimpleBanner(Landroid/view/ViewGroup;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-void
.end method

.method private az()V
    .locals 2

    const-string v0, "Pk5vPms1iR"

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavSimpleAds;->initSimpleInterstitial(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    const/4 v5, 0x0

    const/4 v4, -0x2

    const/4 v3, -0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0, v0}, Lcom/mediav/ads/test/TEST_AD;->setContentView(Landroid/view/View;)V

    const-string v1, "1\u53f7\u6d4b\u8bd5\u9875"

    invoke-virtual {p0, v1}, Lcom/mediav/ads/test/TEST_AD;->setTitle(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v2, "\u53bb\u5f802\u53f7\u6d4b\u8bd5\u9875"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/mediav/ads/test/a;

    invoke-direct {v2, p0}, Lcom/mediav/ads/test/a;-><init>(Lcom/mediav/ads/test/TEST_AD;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/RelativeLayout;

    invoke-direct {v1, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "Pk5vPms1iR"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v1, p0, v0, v2}, Lcom/mediav/ads/sdk/adcore/MediavSimpleAds;->initSimpleBanner(Landroid/view/ViewGroup;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    const-string v0, "Pk5vPms1iR"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavSimpleAds;->initSimpleInterstitial(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Boolean;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
