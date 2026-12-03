.class Lcom/chartboost/sdk/impl/eu$6;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/eu;->a(ILcom/chartboost/sdk/impl/dr;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/chartboost/sdk/impl/dx;

.field final synthetic c:I

.field final synthetic d:Z

.field final synthetic e:Lcom/chartboost/sdk/impl/eu;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/sdk/impl/eu;Ljava/lang/String;[Ljava/lang/Object;ILcom/chartboost/sdk/impl/dx;IZ)V
    .locals 0

    .prologue
    .line 816
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$6;->e:Lcom/chartboost/sdk/impl/eu;

    iput p4, p0, Lcom/chartboost/sdk/impl/eu$6;->a:I

    iput-object p5, p0, Lcom/chartboost/sdk/impl/eu$6;->b:Lcom/chartboost/sdk/impl/dx;

    iput p6, p0, Lcom/chartboost/sdk/impl/eu$6;->c:I

    iput-boolean p7, p0, Lcom/chartboost/sdk/impl/eu$6;->d:Z

    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    .prologue
    .line 819
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$6;->e:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->h(Lcom/chartboost/sdk/impl/eu;)Lcom/chartboost/sdk/impl/er;

    move-result-object v0

    iget v1, p0, Lcom/chartboost/sdk/impl/eu$6;->a:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$6;->b:Lcom/chartboost/sdk/impl/dx;

    iget v3, p0, Lcom/chartboost/sdk/impl/eu$6;->c:I

    iget-boolean v4, p0, Lcom/chartboost/sdk/impl/eu$6;->d:Z

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/chartboost/sdk/impl/er;->a(ILcom/chartboost/sdk/impl/dr;IZ)Z

    move-result v0

    .line 820
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$6;->e:Lcom/chartboost/sdk/impl/eu;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/eu;->h:Lcom/chartboost/sdk/impl/ei;

    iget v2, p0, Lcom/chartboost/sdk/impl/eu$6;->a:I

    sget-object v3, Lcom/chartboost/sdk/impl/eg;->l:Lcom/chartboost/sdk/impl/eg;

    invoke-interface {v1, v2, v3}, Lcom/chartboost/sdk/impl/ei;->a(ILcom/chartboost/sdk/impl/eg;)V

    .line 821
    :cond_0
    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/eu$6;->d:Z

    if-eqz v0, :cond_2

    .line 822
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$6;->e:Lcom/chartboost/sdk/impl/eu;

    monitor-enter v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 823
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$6;->e:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->i(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Set;

    move-result-object v0

    iget v2, p0, Lcom/chartboost/sdk/impl/eu$6;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 824
    monitor-exit v1

    .line 828
    :cond_2
    :goto_0
    return-void

    .line 824
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 826
    :catch_0
    move-exception v0

    goto :goto_0
.end method
