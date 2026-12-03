.class final Lcom/mediav/ads/sdk/view/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private synthetic bX:Lcom/mediav/ads/sdk/view/AdImageView;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/view/AdImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    const/4 v8, 0x0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v6, v2, [Ljava/lang/String;

    aput-object v0, v6, v8

    const/4 v0, 0x1

    aput-object v1, v6, v0

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/AdImageView;->a(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/d/f;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v7, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    new-instance v0, Lcom/mediav/ads/sdk/d/f;

    iget-object v1, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-static {v1}, Lcom/mediav/ads/sdk/view/AdImageView;->b(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/f/a;

    move-result-object v1

    iget-object v2, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-static {v2}, Lcom/mediav/ads/sdk/view/AdImageView;->c(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v2

    iget-object v3, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-static {v3}, Lcom/mediav/ads/sdk/view/AdImageView;->d(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v3

    iget-object v4, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-static {v4}, Lcom/mediav/ads/sdk/view/AdImageView;->e(Lcom/mediav/ads/sdk/view/AdImageView;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-static {v5}, Lcom/mediav/ads/sdk/view/AdImageView;->f(Lcom/mediav/ads/sdk/view/AdImageView;)Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/mediav/ads/sdk/d/f;-><init>(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v7, v0}, Lcom/mediav/ads/sdk/view/AdImageView;->a(Lcom/mediav/ads/sdk/view/AdImageView;Lcom/mediav/ads/sdk/d/f;)V

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/view/a;->bX:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/AdImageView;->a(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/d/f;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/mediav/ads/sdk/d/f;->a([Ljava/lang/String;)V

    return v8
.end method
