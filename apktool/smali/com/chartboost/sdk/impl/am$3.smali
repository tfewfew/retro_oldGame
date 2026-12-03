.class Lcom/chartboost/sdk/impl/am$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/am;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/am;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/am;)V
    .locals 0

    .prologue
    .line 244
    iput-object p1, p0, Lcom/chartboost/sdk/impl/am$3;->a:Lcom/chartboost/sdk/impl/am;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    const/16 v1, 0x8

    .line 246
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$3;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->b(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ak;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 247
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$3;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->c(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ah;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ah;->setVisibility(I)V

    .line 248
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$3;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->d(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ak;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 249
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$3;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->e(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/bh;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 250
    return-void
.end method
