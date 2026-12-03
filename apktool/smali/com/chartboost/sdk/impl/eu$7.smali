.class Lcom/chartboost/sdk/impl/eu$7;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/eu;->c(ILcom/chartboost/sdk/impl/eg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/chartboost/sdk/impl/eg;

.field final synthetic c:Lcom/chartboost/sdk/impl/eu;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/sdk/impl/eu;Ljava/lang/String;[Ljava/lang/Object;ILcom/chartboost/sdk/impl/eg;)V
    .locals 0

    .prologue
    .line 833
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$7;->c:Lcom/chartboost/sdk/impl/eu;

    iput p4, p0, Lcom/chartboost/sdk/impl/eu$7;->a:I

    iput-object p5, p0, Lcom/chartboost/sdk/impl/eu$7;->b:Lcom/chartboost/sdk/impl/eg;

    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .prologue
    .line 835
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$7;->c:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->h(Lcom/chartboost/sdk/impl/eu;)Lcom/chartboost/sdk/impl/er;

    move-result-object v0

    iget v1, p0, Lcom/chartboost/sdk/impl/eu$7;->a:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$7;->b:Lcom/chartboost/sdk/impl/eg;

    invoke-interface {v0, v1, v2}, Lcom/chartboost/sdk/impl/er;->a(ILcom/chartboost/sdk/impl/eg;)V

    .line 836
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$7;->c:Lcom/chartboost/sdk/impl/eu;

    monitor-enter v1

    .line 837
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$7;->c:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->i(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Set;

    move-result-object v0

    iget v2, p0, Lcom/chartboost/sdk/impl/eu$7;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 838
    monitor-exit v1

    .line 839
    return-void

    .line 838
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
