.class Lcom/chartboost/sdk/impl/ep$2;
.super Ljava/util/zip/Inflater;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ep;-><init>(Lcom/chartboost/sdk/impl/dr;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ep;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ep;)V
    .locals 0

    .prologue
    .line 60
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ep$2;->a:Lcom/chartboost/sdk/impl/ep;

    invoke-direct {p0}, Ljava/util/zip/Inflater;-><init>()V

    return-void
.end method


# virtual methods
.method public inflate([BII)I
    .locals 2
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .prologue
    .line 63
    invoke-super {p0, p1, p2, p3}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v0

    .line 64
    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ep$2;->needsDictionary()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 65
    sget-object v0, Lcom/chartboost/sdk/impl/et;->a:[B

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ep$2;->setDictionary([B)V

    .line 66
    invoke-super {p0, p1, p2, p3}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v0

    .line 68
    :cond_0
    return v0
.end method
