.class Lcom/chartboost/sdk/impl/cy$f;
.super Lcom/chartboost/sdk/impl/cy$a;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ee;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/cy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "f"
.end annotation


# instance fields
.field final synthetic d:Lcom/chartboost/sdk/impl/cy;

.field private e:Z


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 518
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cy$f;->d:Lcom/chartboost/sdk/impl/cy;

    .line 519
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/cy$a;-><init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;)V

    .line 520
    return-void
.end method


# virtual methods
.method public b(Lcom/chartboost/sdk/impl/dx;J)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v0, -0x1

    .line 524
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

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

    .line 525
    :cond_0
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/cy$f;->b:Z

    if-eqz v2, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 526
    :cond_1
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/cy$f;->e:Z

    if-eqz v2, :cond_2

    .line 535
    :goto_0
    return-wide v0

    .line 528
    :cond_2
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cy$f;->d:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/cy;->f(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lcom/chartboost/sdk/impl/dr;->b(Lcom/chartboost/sdk/impl/dx;J)J

    move-result-wide v2

    .line 529
    cmp-long v4, v2, v0

    if-nez v4, :cond_3

    .line 530
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/cy$f;->e:Z

    .line 531
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/chartboost/sdk/impl/cy$f;->a(Z)V

    goto :goto_0

    .line 534
    :cond_3
    invoke-virtual {p0, p1, v2, v3}, Lcom/chartboost/sdk/impl/cy$f;->a(Lcom/chartboost/sdk/impl/dx;J)V

    move-wide v0, v2

    .line 535
    goto :goto_0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 544
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$f;->b:Z

    if-eqz v0, :cond_0

    .line 550
    :goto_0
    return-void

    .line 546
    :cond_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$f;->e:Z

    if-nez v0, :cond_1

    .line 547
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cy$f;->a()V

    .line 549
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$f;->b:Z

    goto :goto_0
.end method
