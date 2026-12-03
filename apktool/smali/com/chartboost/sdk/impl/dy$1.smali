.class final Lcom/chartboost/sdk/impl/dy$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ed;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/dy;->a(Ljava/io/OutputStream;)Lcom/chartboost/sdk/impl/ed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/io/OutputStream;

.field private b:Lcom/chartboost/sdk/impl/dt;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .prologue
    .line 60
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dy$1;->a:Ljava/io/OutputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    sget-object v0, Lcom/chartboost/sdk/impl/dt;->a:Lcom/chartboost/sdk/impl/dt;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dy$1;->b:Lcom/chartboost/sdk/impl/dt;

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
    .line 84
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dy$1;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 85
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/dx;J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v2, 0x0

    .line 65
    iget-wide v0, p1, Lcom/chartboost/sdk/impl/dx;->b:J

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lcom/chartboost/sdk/impl/ef;->a(JJJ)V

    .line 66
    :cond_0
    :goto_0
    cmp-long v0, p2, v2

    if-lez v0, :cond_1

    .line 67
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dy$1;->b:Lcom/chartboost/sdk/impl/dt;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dt;->b()V

    .line 68
    iget-object v0, p1, Lcom/chartboost/sdk/impl/dx;->a:Lcom/chartboost/sdk/impl/eb;

    .line 69
    iget v1, v0, Lcom/chartboost/sdk/impl/eb;->c:I

    iget v4, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    sub-int/2addr v1, v4

    int-to-long v4, v1

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v1, v4

    .line 70
    iget-object v4, p0, Lcom/chartboost/sdk/impl/dy$1;->a:Ljava/io/OutputStream;

    iget-object v5, v0, Lcom/chartboost/sdk/impl/eb;->a:[B

    iget v6, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    invoke-virtual {v4, v5, v6, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 72
    iget v4, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    add-int/2addr v4, v1

    iput v4, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    .line 73
    int-to-long v4, v1

    sub-long/2addr p2, v4

    .line 74
    iget-wide v4, p1, Lcom/chartboost/sdk/impl/dx;->b:J

    int-to-long v6, v1

    sub-long/2addr v4, v6

    iput-wide v4, p1, Lcom/chartboost/sdk/impl/dx;->b:J

    .line 76
    iget v1, v0, Lcom/chartboost/sdk/impl/eb;->b:I

    iget v4, v0, Lcom/chartboost/sdk/impl/eb;->c:I

    if-ne v1, v4, :cond_0

    .line 77
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/eb;->a()Lcom/chartboost/sdk/impl/eb;

    move-result-object v1

    iput-object v1, p1, Lcom/chartboost/sdk/impl/dx;->a:Lcom/chartboost/sdk/impl/eb;

    .line 78
    sget-object v1, Lcom/chartboost/sdk/impl/ec;->a:Lcom/chartboost/sdk/impl/ec;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/ec;->a(Lcom/chartboost/sdk/impl/eb;)V

    goto :goto_0

    .line 81
    :cond_1
    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 88
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dy$1;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 89
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sink("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dy$1;->a:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
