.class final Lcom/mediav/ads/sdk/d/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private bx:Landroid/os/Message;


# direct methods
.method public constructor <init>(Landroid/os/Message;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/o;->bx:Landroid/os/Message;

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/o;->bx:Landroid/os/Message;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/o;->bx:Landroid/os/Message;

    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    const-string v1, "listener"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediav/ads/sdk/d/c;

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/o;->bx:Landroid/os/Message;

    iget v2, v2, Landroid/os/Message;->what:I

    if-nez v2, :cond_1

    invoke-interface {v1}, Lcom/mediav/ads/sdk/d/c;->l()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v2, p0, Lcom/mediav/ads/sdk/d/o;->bx:Landroid/os/Message;

    iget v2, v2, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const-string v2, "vo"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/f/a;

    invoke-interface {v1, v0}, Lcom/mediav/ads/sdk/d/c;->b(Lcom/mediav/ads/sdk/f/a;)V

    goto :goto_0
.end method
