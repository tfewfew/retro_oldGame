.class public final Lcom/chartboost/sdk/impl/dy;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lcom/chartboost/sdk/impl/ed;)Lcom/chartboost/sdk/impl/dq;
    .locals 1

    .prologue
    .line 33
    new-instance v0, Lcom/chartboost/sdk/impl/dz;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/dz;-><init>(Lcom/chartboost/sdk/impl/ed;)V

    return-object v0
.end method

.method public static a(Lcom/chartboost/sdk/impl/ee;)Lcom/chartboost/sdk/impl/dr;
    .locals 1

    .prologue
    .line 29
    new-instance v0, Lcom/chartboost/sdk/impl/ea;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ea;-><init>(Lcom/chartboost/sdk/impl/ee;)V

    return-object v0
.end method

.method public static a(Ljava/io/OutputStream;)Lcom/chartboost/sdk/impl/ed;
    .locals 1

    .prologue
    .line 60
    new-instance v0, Lcom/chartboost/sdk/impl/dy$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/dy$1;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method public static a(Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/ee;
    .locals 1

    .prologue
    .line 105
    new-instance v0, Lcom/chartboost/sdk/impl/dy$2;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/dy$2;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static a(Lcom/chartboost/sdk/impl/dx;JJLjava/io/OutputStream;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v6, 0x0

    .line 39
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/dx;->b:J

    move-wide v2, p1

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/chartboost/sdk/impl/ef;->a(JJJ)V

    .line 42
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dx;->a:Lcom/chartboost/sdk/impl/eb;

    .line 43
    :goto_0
    iget v1, v0, Lcom/chartboost/sdk/impl/eb;->c:I

    iget v2, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    sub-int/2addr v1, v2

    int-to-long v2, v1

    cmp-long v1, p1, v2

    if-ltz v1, :cond_0

    .line 44
    iget v1, v0, Lcom/chartboost/sdk/impl/eb;->c:I

    iget v2, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    sub-int/2addr v1, v2

    int-to-long v2, v1

    sub-long/2addr p1, v2

    .line 45
    iget-object v0, v0, Lcom/chartboost/sdk/impl/eb;->d:Lcom/chartboost/sdk/impl/eb;

    goto :goto_0

    .line 49
    :cond_0
    :goto_1
    cmp-long v1, p3, v6

    if-lez v1, :cond_1

    .line 50
    iget v1, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    int-to-long v2, v1

    add-long/2addr v2, p1

    long-to-int v1, v2

    .line 51
    iget v2, v0, Lcom/chartboost/sdk/impl/eb;->c:I

    sub-int/2addr v2, v1

    int-to-long v2, v2

    invoke-static {v2, v3, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 52
    iget-object v3, v0, Lcom/chartboost/sdk/impl/eb;->a:[B

    invoke-virtual {p5, v3, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 53
    int-to-long v2, v2

    sub-long/2addr p3, v2

    move-wide p1, v6

    .line 55
    goto :goto_1

    .line 56
    :cond_1
    return-void
.end method
