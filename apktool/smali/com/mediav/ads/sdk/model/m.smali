.class final Lcom/mediav/ads/sdk/model/m;
.super Landroid/os/Handler;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 1

    iget v0, p1, Landroid/os/Message;->what:I

    sget v0, Lcom/mediav/ads/sdk/c/b;->aw:I

    return-void
.end method
