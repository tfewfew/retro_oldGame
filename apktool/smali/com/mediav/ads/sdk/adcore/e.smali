.class final Lcom/mediav/ads/sdk/adcore/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private synthetic D:Lcom/mediav/ads/sdk/adcore/MediavAdView;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/adcore/e;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/e;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->d(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->closeAds()V

    return-void
.end method
