.class Lcom/softstar/swd3e/ADControl$4;
.super Lcom/google/android/gms/ads/AdListener;
.source "ADControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/ADControl;->init(Landroid/content/Context;Landroid/widget/RelativeLayout;Landroid/widget/FrameLayout;Landroid/widget/RelativeLayout;Landroid/widget/ImageButton;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 444
    invoke-direct {p0}, Lcom/google/android/gms/ads/AdListener;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onAdClosed()V
    .locals 2

    .prologue
    .line 448
    const-string v0, "BannerAdListener"

    const-string v1, "onAdClosed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    return-void
.end method

.method public onAdFailedToLoad(I)V
    .locals 3
    .param p1, "error"    # I

    .prologue
    .line 456
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAdFailedToLoad: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/softstar/swd3e/ADControl;->getErrorReason(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 457
    .local v0, "message":Ljava/lang/String;
    const-string v1, "BannerAdListener"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    return-void
.end method

.method public onAdLeftApplication()V
    .locals 2

    .prologue
    .line 468
    const-string v0, "BannerAdListener"

    const-string v1, "onAdLeftApplication"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    return-void
.end method

.method public onAdLoaded()V
    .locals 2

    .prologue
    .line 485
    const-string v0, "BannerAdListener"

    const-string v1, "onAdLoaded"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    return-void
.end method

.method public onAdOpened()V
    .locals 2

    .prologue
    .line 478
    const-string v0, "BannerAdListener"

    const-string v1, "onAdOpened"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    return-void
.end method
