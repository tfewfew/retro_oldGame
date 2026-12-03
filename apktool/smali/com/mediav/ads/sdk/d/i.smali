.class final Lcom/mediav/ads/sdk/d/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static synthetic C:[I


# instance fields
.field private bn:Lcom/mediav/ads/sdk/d/c;

.field private c:Ljava/lang/String;

.field private handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/os/Handler;Lcom/mediav/ads/sdk/d/c;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/i;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/i;->bn:Lcom/mediav/ads/sdk/d/c;

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/i;->c:Ljava/lang/String;

    iput-object p2, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/mediav/ads/sdk/d/i;->bn:Lcom/mediav/ads/sdk/d/c;

    return-void
.end method

.method private static synthetic k()[I
    .locals 3

    sget-object v0, Lcom/mediav/ads/sdk/d/i;->C:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/mediav/ads/sdk/c/c;->N()[Lcom/mediav/ads/sdk/c/c;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/mediav/ads/sdk/c/c;->az:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_1
    :try_start_1
    sget-object v1, Lcom/mediav/ads/sdk/c/c;->aA:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    sget-object v1, Lcom/mediav/ads/sdk/c/c;->ay:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    sput-object v0, Lcom/mediav/ads/sdk/d/i;->C:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    goto :goto_1
.end method


# virtual methods
.method public final run()V
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x0

    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "listener"

    iget-object v3, p0, Lcom/mediav/ads/sdk/d/i;->bn:Lcom/mediav/ads/sdk/d/c;

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/i;->c:Ljava/lang/String;

    invoke-static {v2}, Lcom/mediav/ads/sdk/adcore/f;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    iput v5, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {v2}, Lcom/mediav/ads/sdk/model/a;->f(Ljava/lang/String;)Lcom/mediav/ads/sdk/f/a;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v3, v2, Lcom/mediav/ads/sdk/f/a;->cB:Ljava/lang/String;

    if-nez v3, :cond_3

    :cond_2
    iput v5, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/mediav/ads/sdk/d/i;->k()[I

    move-result-object v3

    iget-object v4, v2, Lcom/mediav/ads/sdk/f/a;->cA:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v4}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_0

    iput v5, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_0
    iget-object v3, v2, Lcom/mediav/ads/sdk/f/a;->cB:Ljava/lang/String;

    invoke-static {v3}, Lcom/mediav/ads/sdk/adcore/f;->c(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_4

    iput v5, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    goto :goto_0

    :cond_4
    iput-object v3, v2, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    iput v6, v0, Landroid/os/Message;->what:I

    const-string v3, "vo"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_1
    iget-object v3, v2, Lcom/mediav/ads/sdk/f/a;->cB:Ljava/lang/String;

    invoke-static {v3}, Lcom/mediav/ads/sdk/model/a;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    iput-object v3, v2, Lcom/mediav/ads/sdk/f/a;->cD:Ljava/lang/String;

    iput v6, v0, Landroid/os/Message;->what:I

    const-string v3, "vo"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_2
    iput v5, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/i;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
