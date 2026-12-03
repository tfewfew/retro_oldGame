.class final Lcom/mediav/ads/sdk/adcore/d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mediav/ads/sdk/d/c;


# instance fields
.field private synthetic D:Lcom/mediav/ads/sdk/adcore/MediavAdView;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Lcom/mediav/ads/sdk/f/a;)V
    .locals 2

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0, p1}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->a(Lcom/mediav/ads/sdk/adcore/MediavAdView;Lcom/mediav/ads/sdk/f/a;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->f(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v1}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->d(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewGotAdSucceed(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v1}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->d(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewGotAdFail(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    goto :goto_0
.end method

.method public final l()V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/d;->D:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-static {v1}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->d(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewGotAdFail(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    return-void
.end method
