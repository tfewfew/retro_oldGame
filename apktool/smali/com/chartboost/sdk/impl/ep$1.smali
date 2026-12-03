.class Lcom/chartboost/sdk/impl/ep$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ee;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ep;-><init>(Lcom/chartboost/sdk/impl/dr;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/dr;

.field final synthetic b:Lcom/chartboost/sdk/impl/ep;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ep;Lcom/chartboost/sdk/impl/dr;)V
    .locals 0

    .prologue
    .line 39
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ep$1;->b:Lcom/chartboost/sdk/impl/ep;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/ep$1;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 42
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ep$1;->b:Lcom/chartboost/sdk/impl/ep;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ep;->a(Lcom/chartboost/sdk/impl/ep;)I

    move-result v2

    if-nez v2, :cond_1

    .line 46
    :cond_0
    :goto_0
    return-wide v0

    .line 43
    :cond_1
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ep$1;->a:Lcom/chartboost/sdk/impl/dr;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ep$1;->b:Lcom/chartboost/sdk/impl/ep;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ep;->a(Lcom/chartboost/sdk/impl/ep;)I

    move-result v3

    int-to-long v4, v3

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-interface {v2, p1, v4, v5}, Lcom/chartboost/sdk/impl/dr;->b(Lcom/chartboost/sdk/impl/dx;J)J

    move-result-wide v2

    .line 44
    cmp-long v4, v2, v0

    if-eqz v4, :cond_0

    .line 45
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ep$1;->b:Lcom/chartboost/sdk/impl/ep;

    invoke-static {v0, v2, v3}, Lcom/chartboost/sdk/impl/ep;->a(Lcom/chartboost/sdk/impl/ep;J)I

    move-wide v0, v2

    .line 46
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
    .line 50
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ep$1;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->close()V

    .line 51
    return-void
.end method
