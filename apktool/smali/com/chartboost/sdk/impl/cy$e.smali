.class Lcom/chartboost/sdk/impl/cy$e;
.super Lcom/chartboost/sdk/impl/cy$a;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ee;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/cy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation


# instance fields
.field final synthetic d:Lcom/chartboost/sdk/impl/cy;

.field private e:J


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 399
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cy$e;->d:Lcom/chartboost/sdk/impl/cy;

    .line 400
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/cy$a;-><init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;)V

    .line 401
    iput-wide p3, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    .line 402
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 403
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/cy$e;->a(Z)V

    .line 405
    :cond_0
    return-void
.end method


# virtual methods
.method public b(Lcom/chartboost/sdk/impl/dx;J)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v0, -0x1

    const-wide/16 v6, 0x0

    .line 409
    cmp-long v2, p2, v6

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "byteCount < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 410
    :cond_0
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/cy$e;->b:Z

    if-eqz v2, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 411
    :cond_1
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    cmp-long v2, v2, v6

    if-nez v2, :cond_2

    .line 424
    :goto_0
    return-wide v0

    .line 413
    :cond_2
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cy$e;->d:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/cy;->f(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v2

    iget-wide v4, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-interface {v2, p1, v4, v5}, Lcom/chartboost/sdk/impl/dr;->b(Lcom/chartboost/sdk/impl/dx;J)J

    move-result-wide v2

    .line 414
    cmp-long v0, v2, v0

    if-nez v0, :cond_3

    .line 415
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cy$e;->a()V

    .line 416
    new-instance v0, Ljava/net/ProtocolException;

    const-string v1, "unexpected end of stream"

    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 419
    :cond_3
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    .line 420
    invoke-virtual {p0, p1, v2, v3}, Lcom/chartboost/sdk/impl/cy$e;->a(Lcom/chartboost/sdk/impl/dx;J)V

    .line 421
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_4

    .line 422
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/cy$e;->a(Z)V

    :cond_4
    move-wide v0, v2

    .line 424
    goto :goto_0
.end method

.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 433
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$e;->b:Z

    if-eqz v0, :cond_0

    .line 440
    :goto_0
    return-void

    .line 435
    :cond_0
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cy$e;->e:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$e;->d:Lcom/chartboost/sdk/impl/cy;

    const/16 v1, 0x64

    invoke-virtual {v0, p0, v1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/ee;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 436
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cy$e;->a()V

    .line 439
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$e;->b:Z

    goto :goto_0
.end method
