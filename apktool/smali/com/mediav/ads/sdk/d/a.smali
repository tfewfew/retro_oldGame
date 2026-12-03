.class public final Lcom/mediav/ads/sdk/d/a;
.super Ljava/lang/Object;


# static fields
.field private static handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mediav/ads/sdk/d/b;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/d/b;-><init>()V

    sput-object v0, Lcom/mediav/ads/sdk/d/a;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/mediav/ads/sdk/d/c;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/mediav/ads/sdk/d/i;

    sget-object v1, Lcom/mediav/ads/sdk/d/a;->handler:Landroid/os/Handler;

    invoke-direct {v0, p1, v1, p2}, Lcom/mediav/ads/sdk/d/i;-><init>(Ljava/lang/String;Landroid/os/Handler;Lcom/mediav/ads/sdk/d/c;)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic i()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/mediav/ads/sdk/d/a;->handler:Landroid/os/Handler;

    return-object v0
.end method
