.class Lcom/chartboost/sdk/impl/bi$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bi;-><init>(Landroid/content/Context;Landroid/os/Bundle;Lcom/chartboost/sdk/impl/bi$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bi;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bi;)V
    .locals 0

    .prologue
    .line 107
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bi$2;->a:Lcom/chartboost/sdk/impl/bi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "arg0"    # Landroid/content/DialogInterface;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bi$2;->a:Lcom/chartboost/sdk/impl/bi;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bi;->a(Lcom/chartboost/sdk/impl/bi;)Lcom/chartboost/sdk/impl/bi$b;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bi$2;->a:Lcom/chartboost/sdk/impl/bi;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/bi$b;->a(Lcom/chartboost/sdk/impl/bi;)V

    .line 111
    return-void
.end method
