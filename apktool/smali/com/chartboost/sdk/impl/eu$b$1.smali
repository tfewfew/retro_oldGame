.class Lcom/chartboost/sdk/impl/eu$b$1;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/eu$b;->a(ZZIIILjava/util/List;Lcom/chartboost/sdk/impl/ek;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ev;

.field final synthetic b:Lcom/chartboost/sdk/impl/eu$b;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/sdk/impl/eu$b;Ljava/lang/String;[Ljava/lang/Object;Lcom/chartboost/sdk/impl/ev;)V
    .locals 0

    .prologue
    .line 617
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$b$1;->b:Lcom/chartboost/sdk/impl/eu$b;

    iput-object p4, p0, Lcom/chartboost/sdk/impl/eu$b$1;->a:Lcom/chartboost/sdk/impl/ev;

    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .prologue
    .line 620
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b$1;->b:Lcom/chartboost/sdk/impl/eu$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->f(Lcom/chartboost/sdk/impl/eu;)Lcom/chartboost/sdk/impl/eo;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b$1;->a:Lcom/chartboost/sdk/impl/ev;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/eo;->a(Lcom/chartboost/sdk/impl/ev;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 624
    return-void

    .line 621
    :catch_0
    move-exception v0

    .line 622
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
