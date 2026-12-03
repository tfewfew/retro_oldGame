.class Lcom/chartboost/sdk/impl/aj$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/aj;->a(ZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/chartboost/sdk/impl/aj;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/aj;Z)V
    .locals 0

    .prologue
    .line 148
    iput-object p1, p0, Lcom/chartboost/sdk/impl/aj$1;->b:Lcom/chartboost/sdk/impl/aj;

    iput-boolean p2, p0, Lcom/chartboost/sdk/impl/aj$1;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 150
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/aj$1;->a:Z

    if-nez v0, :cond_0

    .line 151
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj$1;->b:Lcom/chartboost/sdk/impl/aj;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/aj;->setVisibility(I)V

    .line 152
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj$1;->b:Lcom/chartboost/sdk/impl/aj;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/aj;->clearAnimation()V

    .line 154
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj$1;->b:Lcom/chartboost/sdk/impl/aj;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/aj;->a(Lcom/chartboost/sdk/impl/aj;)Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->g:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 155
    return-void
.end method
