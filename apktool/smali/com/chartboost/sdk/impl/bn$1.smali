.class Lcom/chartboost/sdk/impl/bn$1;
.super Landroid/view/OrientationEventListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bn;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/Model/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/CBPreferences;

.field final synthetic b:Lcom/chartboost/sdk/impl/bn;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bn;Landroid/content/Context;ILcom/chartboost/sdk/CBPreferences;)V
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    iput-object p4, p0, Lcom/chartboost/sdk/impl/bn$1;->a:Lcom/chartboost/sdk/CBPreferences;

    invoke-direct {p0, p2, p3}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 2
    .param p1, "orientation"    # I

    .prologue
    .line 49
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn$1;->a:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v0

    .line 50
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bn;->a(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 57
    :goto_0
    return-void

    .line 51
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-static {v1, v0}, Lcom/chartboost/sdk/impl/bn;->a(Lcom/chartboost/sdk/impl/bn;Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;)Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    .line 52
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bn;->b(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/impl/bn$a;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 53
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bn;->b(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/impl/bn$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bn$a;->a()V

    .line 54
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bn;->c(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/impl/bm;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bn;->c(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/impl/bm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bm;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bn;->c(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/impl/bm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bm;->a()V

    .line 56
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn$1;->b:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->invalidate()V

    goto :goto_0
.end method
