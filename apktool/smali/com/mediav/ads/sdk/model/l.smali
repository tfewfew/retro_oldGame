.class public final Lcom/mediav/ads/sdk/model/l;
.super Ljava/lang/Object;


# static fields
.field private static handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mediav/ads/sdk/model/m;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/model/m;-><init>()V

    sput-object v0, Lcom/mediav/ads/sdk/model/l;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/mediav/ads/sdk/model/n;

    sget-object v1, Lcom/mediav/ads/sdk/model/l;->handler:Landroid/os/Handler;

    invoke-direct {v0, p0, p1, v1}, Lcom/mediav/ads/sdk/model/n;-><init>(Lcom/mediav/ads/sdk/model/l;Landroid/content/Context;Landroid/os/Handler;)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
