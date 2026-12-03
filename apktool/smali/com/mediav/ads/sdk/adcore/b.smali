.class final Lcom/mediav/ads/sdk/adcore/b;
.super Ljava/util/TimerTask;


# instance fields
.field private synthetic D:Lcom/mediav/ads/sdk/adcore/MediavAdView;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/adcore/b;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/adcore/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/b;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-object v0
.end method


# virtual methods
.method public final run()V
    .locals 2

    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mediav/ads/sdk/adcore/c;

    invoke-direct {v1, p0}, Lcom/mediav/ads/sdk/adcore/c;-><init>(Lcom/mediav/ads/sdk/adcore/b;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
