.class final Lcom/chartboost/sdk/impl/cy$d;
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
    name = "d"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/cy;

.field private b:Z

.field private c:J


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/cy;J)V
    .locals 0

    .prologue
    .line 243
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cy$d;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    iput-wide p2, p0, Lcom/chartboost/sdk/impl/cy$d;->c:J

    .line 245
    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/cy;JLcom/chartboost/sdk/impl/cy$1;)V
    .locals 0

    .prologue
    .line 239
    invoke-direct {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/cy$d;-><init>(Lcom/chartboost/sdk/impl/cy;J)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 263
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$d;->b:Z

    if-eqz v0, :cond_0

    .line 265
    :goto_0
    return-void

    .line 264
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$d;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dq;->a()V

    goto :goto_0
.end method

.method public a(Lcom/chartboost/sdk/impl/dx;J)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 252
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$d;->b:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 253
    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/dx;->l()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lcom/chartboost/sdk/impl/cs;->a(JJJ)V

    .line 254
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cy$d;->c:J

    cmp-long v0, p2, v0

    if-lez v0, :cond_1

    .line 255
    new-instance v0, Ljava/net/ProtocolException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "expected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/chartboost/sdk/impl/cy$d;->c:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes but received "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 258
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$d;->a:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/dq;->a(Lcom/chartboost/sdk/impl/dx;J)V

    .line 259
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cy$d;->c:J

    sub-long/2addr v0, p2

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/cy$d;->c:J

    .line 260
    return-void
.end method

.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 268
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$d;->b:Z

    if-eqz v0, :cond_0

    .line 272
    :goto_0
    return-void

    .line 269
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cy$d;->b:Z

    .line 270
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cy$d;->c:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    new-instance v0, Ljava/net/ProtocolException;

    const-string v1, "unexpected end of stream"

    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 271
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$d;->a:Lcom/chartboost/sdk/impl/cy;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;I)I

    goto :goto_0
.end method
