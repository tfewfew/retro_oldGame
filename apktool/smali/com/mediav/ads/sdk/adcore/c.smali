.class final Lcom/mediav/ads/sdk/adcore/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic E:Lcom/mediav/ads/sdk/adcore/b;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/adcore/b;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/adcore/c;->E:Lcom/mediav/ads/sdk/adcore/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/c;->E:Lcom/mediav/ads/sdk/adcore/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/b;->a(Lcom/mediav/ads/sdk/adcore/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->a(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/f;->e(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/mediav/ads/sdk/c/d;->aQ:Ljava/lang/Boolean;

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/c;->E:Lcom/mediav/ads/sdk/adcore/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/b;->a(Lcom/mediav/ads/sdk/adcore/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->a(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/f;->f(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/mediav/ads/sdk/c/d;->aR:Ljava/lang/Boolean;

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/c;->E:Lcom/mediav/ads/sdk/adcore/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/b;->a(Lcom/mediav/ads/sdk/adcore/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->b(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    move-result-object v0

    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/mediav/ads/sdk/c/d;->aQ:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mediav/ads/sdk/c/d;->aR:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/c;->E:Lcom/mediav/ads/sdk/adcore/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/b;->a(Lcom/mediav/ads/sdk/adcore/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->c(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/c;->E:Lcom/mediav/ads/sdk/adcore/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/b;->a(Lcom/mediav/ads/sdk/adcore/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->d(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->e(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    return-void
.end method
