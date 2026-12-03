.class Lcom/chartboost/sdk/impl/dz$1;
.super Ljava/io/OutputStream;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/dz;->d()Ljava/io/OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/dz;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/dz;)V
    .locals 0

    .prologue
    .line 97
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method

.method private a()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 127
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dz;->a(Lcom/chartboost/sdk/impl/dz;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 130
    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 118
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dz;->close()V

    .line 119
    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 112
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dz;->a(Lcom/chartboost/sdk/impl/dz;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dz;->a()V

    .line 115
    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".outputStream()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write(I)V
    .locals 2
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 99
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz$1;->a()V

    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    int-to-byte v1, p1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dx;->c(I)Lcom/chartboost/sdk/impl/dx;

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    .line 102
    return-void
.end method

.method public write([BII)V
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "byteCount"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 105
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz$1;->a()V

    .line 106
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/dx;->c([BII)Lcom/chartboost/sdk/impl/dx;

    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz$1;->a:Lcom/chartboost/sdk/impl/dz;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    .line 108
    return-void
.end method
