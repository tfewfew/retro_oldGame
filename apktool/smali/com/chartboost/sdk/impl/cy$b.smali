.class final Lcom/chartboost/sdk/impl/cy$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ed;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/cy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/cy;

.field private final b:[B

.field private c:Z


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/cy;)V
    .locals 1

    .prologue
    .line 286
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cy$b;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    const/16 v0, 0x12

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cy$b;->b:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0xdt
        0xat
    .end array-data
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/cy;Lcom/chartboost/sdk/impl/cy$1;)V
    .locals 0

    .prologue
    .line 286
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/cy$b;-><init>(Lcom/chartboost/sdk/impl/cy;)V

    return-void
.end method

.method private a(J)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 322
    const/16 v0, 0x10

    .line 324
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cy$b;->b:[B

    add-int/lit8 v0, v0, -0x1

    invoke-static {}, Lcom/chartboost/sdk/impl/cy;->i()[B

    move-result-object v2

    const-wide/16 v4, 0xf

    and-long/2addr v4, p1

    long-to-int v3, v4

    aget-byte v2, v2, v3

    aput-byte v2, v1, v0

    .line 325
    const/4 v1, 0x4

    ushr-long/2addr p1, v1

    const-wide/16 v2, 0x0

    cmp-long v1, p1, v2

    if-nez v1, :cond_0

    .line 326
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cy$b;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cy$b;->b:[B

    iget-object v3, p0, Lcom/chartboost/sdk/impl/cy$b;->b:[B

    array-length v3, v3

    sub-int/2addr v3, v0

    invoke-interface {v1, v2, v0, v3}, Lcom/chartboost/sdk/impl/dq;->a([BII)Lcom/chartboost/sdk/impl/dq;

    .line 327
    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 306
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$b;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 308
    :goto_0
    monitor-exit p0

    return-void

    .line 307
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$b;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dq;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 306
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public a(Lcom/chartboost/sdk/impl/dx;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 297
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$b;->c:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 298
    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-nez v0, :cond_1

    .line 303
    :goto_0
    return-void

    .line 300
    :cond_1
    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cy$b;->a(J)V

    .line 301
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$b;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/dq;->a(Lcom/chartboost/sdk/impl/dx;J)V

    .line 302
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$b;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    const-string v1, "\r\n"

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    goto :goto_0
.end method

.method public declared-synchronized close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 311
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$b;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 315
    :goto_0
    monitor-exit p0

    return-void

    .line 312
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$b;->c:Z

    .line 313
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$b;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    invoke-static {}, Lcom/chartboost/sdk/impl/cy;->h()[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/dq;->a([B)Lcom/chartboost/sdk/impl/dq;

    .line 314
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$b;->a:Lcom/chartboost/sdk/impl/cy;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;I)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 311
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
