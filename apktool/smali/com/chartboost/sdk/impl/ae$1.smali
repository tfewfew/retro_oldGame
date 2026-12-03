.class Lcom/chartboost/sdk/impl/ae$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/bi$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ae;->m()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ae;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ae;)V
    .locals 0

    .prologue
    .line 485
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ae$1;->a:Lcom/chartboost/sdk/impl/ae;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/bi;)V
    .locals 1

    .prologue
    .line 488
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$1;->a:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    .line 489
    if-eqz v0, :cond_0

    .line 490
    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->f()V

    .line 491
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/bi;I)V
    .locals 2

    .prologue
    .line 495
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$1;->a:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    .line 496
    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    .line 497
    if-eqz v0, :cond_0

    .line 498
    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->f()V

    .line 507
    :cond_0
    :goto_0
    return-void

    .line 501
    :cond_1
    if-eqz v0, :cond_2

    .line 502
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$a;Z)V

    .line 503
    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->i()V

    .line 505
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$1;->a:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae;->k(Lcom/chartboost/sdk/impl/ae;)V

    goto :goto_0
.end method
