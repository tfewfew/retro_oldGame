.class final Lcom/mediav/ads/sdk/d/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private synthetic bm:Lcom/mediav/ads/sdk/d/f;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/d/f;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/g;->bm:Lcom/mediav/ads/sdk/d/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/g;->bm:Lcom/mediav/ads/sdk/d/f;

    invoke-static {v1}, Lcom/mediav/ads/sdk/d/f;->a(Lcom/mediav/ads/sdk/d/f;)Lcom/mediav/ads/sdk/f/a;

    move-result-object v1

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->bb:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/g;->bm:Lcom/mediav/ads/sdk/d/f;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/f;->b(Lcom/mediav/ads/sdk/d/f;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/g;->bm:Lcom/mediav/ads/sdk/d/f;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/f;->b(Lcom/mediav/ads/sdk/d/f;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/g;->bm:Lcom/mediav/ads/sdk/d/f;

    invoke-static {v1}, Lcom/mediav/ads/sdk/d/f;->c(Lcom/mediav/ads/sdk/d/f;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewClicked(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/g;->bm:Lcom/mediav/ads/sdk/d/f;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/d/f;->Q()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
