.class final Lcom/mediav/ads/sdk/model/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field private synthetic Q:Lcom/mediav/ads/sdk/model/d;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/model/d;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/model/f;->Q:Lcom/mediav/ads/sdk/model/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/f;->Q:Lcom/mediav/ads/sdk/model/d;

    invoke-static {v0, p1, p2}, Lcom/mediav/ads/sdk/model/d;->a(Lcom/mediav/ads/sdk/model/d;Ljava/lang/Thread;Ljava/lang/Throwable;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/f;->Q:Lcom/mediav/ads/sdk/model/d;

    invoke-static {v0}, Lcom/mediav/ads/sdk/model/d;->a(Lcom/mediav/ads/sdk/model/d;)Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/f;->Q:Lcom/mediav/ads/sdk/model/d;

    invoke-static {v0}, Lcom/mediav/ads/sdk/model/d;->a(Lcom/mediav/ads/sdk/model/d;)Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :goto_0
    return-void

    :cond_0
    const-wide/16 v0, 0x7d0

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1
.end method
