.class final Lcom/mediav/ads/sdk/model/e;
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

    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/mediav/ads/sdk/c/b;->ax:I

    if-ne v0, v1, :cond_0

    const-string v0, "\u4e0a\u4f20\u5d29\u6e83\u65e5\u5fd7\u5b8c\u6210"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/model/k;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/mv_crash.log"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/q;->m(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
