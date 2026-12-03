.class Lcom/chartboost/sdk/impl/cy$c;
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
    name = "c"
.end annotation


# instance fields
.field final synthetic d:Lcom/chartboost/sdk/impl/cy;

.field private e:I

.field private f:Z

.field private final g:Lcom/chartboost/sdk/impl/da;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;Lcom/chartboost/sdk/impl/da;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 450
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cy$c;->d:Lcom/chartboost/sdk/impl/cy;

    .line 451
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/cy$a;-><init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;)V

    .line 446
    const/4 v0, -0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    .line 447
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$c;->f:Z

    .line 452
    iput-object p3, p0, Lcom/chartboost/sdk/impl/cy$c;->g:Lcom/chartboost/sdk/impl/da;

    .line 453
    return-void
.end method

.method private b()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    .line 478
    iget v0, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    if-eq v0, v2, :cond_0

    .line 479
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$c;->d:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->f(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/chartboost/sdk/impl/dr;->a(Z)Ljava/lang/String;

    .line 481
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$c;->d:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->f(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/chartboost/sdk/impl/dr;->a(Z)Ljava/lang/String;

    move-result-object v0

    .line 482
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 483
    if-eq v1, v2, :cond_1

    .line 484
    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 487
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 491
    iget v0, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    if-nez v0, :cond_2

    .line 492
    iput-boolean v4, p0, Lcom/chartboost/sdk/impl/cy$c;->f:Z

    .line 493
    new-instance v0, Lcom/chartboost/sdk/impl/cw$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cw$a;-><init>()V

    .line 494
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cy$c;->d:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cw$a;)V

    .line 495
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cy$c;->g:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cw$a;->a()Lcom/chartboost/sdk/impl/cw;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->a(Lcom/chartboost/sdk/impl/cw;)V

    .line 496
    invoke-virtual {p0, v3}, Lcom/chartboost/sdk/impl/cy$c;->a(Z)V

    .line 498
    :cond_2
    return-void

    .line 488
    :catch_0
    move-exception v1

    .line 489
    new-instance v1, Ljava/net/ProtocolException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected a hex chunk size but was "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v1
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

    .line 457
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

    .line 458
    :cond_0
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/cy$c;->b:Z

    if-eqz v2, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 459
    :cond_1
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/cy$c;->f:Z

    if-nez v2, :cond_3

    .line 473
    :cond_2
    :goto_0
    return-wide v0

    .line 461
    :cond_3
    iget v2, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    if-eqz v2, :cond_4

    iget v2, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_5

    .line 462
    :cond_4
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/cy$c;->b()V

    .line 463
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/cy$c;->f:Z

    if-eqz v2, :cond_2

    .line 466
    :cond_5
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cy$c;->d:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/cy;->f(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v2

    iget v3, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    int-to-long v4, v3

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-interface {v2, p1, v4, v5}, Lcom/chartboost/sdk/impl/dr;->b(Lcom/chartboost/sdk/impl/dx;J)J

    move-result-wide v2

    .line 467
    cmp-long v0, v2, v0

    if-nez v0, :cond_6

    .line 468
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cy$c;->a()V

    .line 469
    new-instance v0, Ljava/io/IOException;

    const-string v1, "unexpected end of stream"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 471
    :cond_6
    iget v0, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    int-to-long v0, v0

    sub-long/2addr v0, v2

    long-to-int v0, v0

    iput v0, p0, Lcom/chartboost/sdk/impl/cy$c;->e:I

    .line 472
    invoke-virtual {p0, p1, v2, v3}, Lcom/chartboost/sdk/impl/cy$c;->a(Lcom/chartboost/sdk/impl/dx;J)V

    move-wide v0, v2

    .line 473
    goto :goto_0
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 506
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$c;->b:Z

    if-eqz v0, :cond_0

    .line 511
    :goto_0
    return-void

    .line 507
    :cond_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$c;->f:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$c;->d:Lcom/chartboost/sdk/impl/cy;

    const/16 v1, 0x64

    invoke-virtual {v0, p0, v1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/ee;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 508
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cy$c;->a()V

    .line 510
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$c;->b:Z

    goto :goto_0
.end method
