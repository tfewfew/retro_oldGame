.class Lcom/chartboost/sdk/impl/dx$1;
.super Ljava/io/OutputStream;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/dx;->d()Ljava/io/OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/dx;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/dx;)V
    .locals 0

    .prologue
    .line 63
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dx$1;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .prologue
    .line 76
    return-void
.end method

.method public flush()V
    .locals 0

    .prologue
    .line 73
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    .prologue
    .line 65
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dx$1;->a:Lcom/chartboost/sdk/impl/dx;

    int-to-byte v1, p1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dx;->c(I)Lcom/chartboost/sdk/impl/dx;

    .line 66
    return-void
.end method

.method public write([BII)V
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "byteCount"    # I

    .prologue
    .line 69
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dx$1;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/dx;->c([BII)Lcom/chartboost/sdk/impl/dx;

    .line 70
    return-void
.end method
