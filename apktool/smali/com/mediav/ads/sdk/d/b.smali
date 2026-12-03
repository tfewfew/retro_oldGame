.class final Lcom/mediav/ads/sdk/d/b;
.super Landroid/os/Handler;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    invoke-static {}, Lcom/mediav/ads/sdk/d/a;->i()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mediav/ads/sdk/d/o;

    invoke-direct {v1, p1}, Lcom/mediav/ads/sdk/d/o;-><init>(Landroid/os/Message;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
