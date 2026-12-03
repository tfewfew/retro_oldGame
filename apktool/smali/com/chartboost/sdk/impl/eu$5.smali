.class Lcom/chartboost/sdk/impl/eu$5;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/eu;->a(ILjava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/util/List;

.field final synthetic c:Z

.field final synthetic d:Lcom/chartboost/sdk/impl/eu;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/sdk/impl/eu;Ljava/lang/String;[Ljava/lang/Object;ILjava/util/List;Z)V
    .locals 0

    .prologue
    .line 790
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$5;->d:Lcom/chartboost/sdk/impl/eu;

    iput p4, p0, Lcom/chartboost/sdk/impl/eu$5;->a:I

    iput-object p5, p0, Lcom/chartboost/sdk/impl/eu$5;->b:Ljava/util/List;

    iput-boolean p6, p0, Lcom/chartboost/sdk/impl/eu$5;->c:Z

    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    .prologue
    .line 792
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$5;->d:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->h(Lcom/chartboost/sdk/impl/eu;)Lcom/chartboost/sdk/impl/er;

    move-result-object v0

    iget v1, p0, Lcom/chartboost/sdk/impl/eu$5;->a:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$5;->b:Ljava/util/List;

    iget-boolean v3, p0, Lcom/chartboost/sdk/impl/eu$5;->c:Z

    invoke-interface {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/er;->a(ILjava/util/List;Z)Z

    move-result v0

    .line 794
    if-eqz v0, :cond_0

    :try_start_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$5;->d:Lcom/chartboost/sdk/impl/eu;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/eu;->h:Lcom/chartboost/sdk/impl/ei;

    iget v2, p0, Lcom/chartboost/sdk/impl/eu$5;->a:I

    sget-object v3, Lcom/chartboost/sdk/impl/eg;->l:Lcom/chartboost/sdk/impl/eg;

    invoke-interface {v1, v2, v3}, Lcom/chartboost/sdk/impl/ei;->a(ILcom/chartboost/sdk/impl/eg;)V

    .line 795
    :cond_0
    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/eu$5;->c:Z

    if-eqz v0, :cond_2

    .line 796
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$5;->d:Lcom/chartboost/sdk/impl/eu;

    monitor-enter v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 797
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$5;->d:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->i(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Set;

    move-result-object v0

    iget v2, p0, Lcom/chartboost/sdk/impl/eu$5;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 798
    monitor-exit v1

    .line 802
    :cond_2
    :goto_0
    return-void

    .line 798
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 800
    :catch_0
    move-exception v0

    goto :goto_0
.end method
