.class Lcom/softstar/swd3e/ADControl$3;
.super Ljava/lang/Object;
.source "ADControl.java"

# interfaces
.implements Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;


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
    .line 388
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onAdviewClicked(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0
    .param p1, "arg0"    # Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .prologue
    .line 423
    return-void
.end method

.method public onAdviewClosed(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0
    .param p1, "arg0"    # Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .prologue
    .line 418
    return-void
.end method

.method public onAdviewDestroyed(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0
    .param p1, "arg0"    # Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .prologue
    .line 413
    return-void
.end method

.method public onAdviewDismissedLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0
    .param p1, "arg0"    # Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .prologue
    .line 408
    return-void
.end method

.method public onAdviewGotAdFail(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0
    .param p1, "arg0"    # Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .prologue
    .line 403
    return-void
.end method

.method public onAdviewGotAdSucceed(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0
    .param p1, "arg0"    # Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .prologue
    .line 398
    return-void
.end method

.method public onAdviewIntoLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0
    .param p1, "arg0"    # Lcom/mediav/ads/sdk/adcore/MediavAdView;

    .prologue
    .line 393
    return-void
.end method
