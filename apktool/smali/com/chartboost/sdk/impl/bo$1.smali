.class Lcom/chartboost/sdk/impl/bo$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bo;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bo;)V
    .locals 0

    .prologue
    .line 32
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 34
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v0

    .line 35
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bo;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 36
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v3, v1

    const v4, 0x3c888889

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Lcom/chartboost/sdk/impl/bo;->a(Lcom/chartboost/sdk/impl/bo;F)F

    .line 38
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bo;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 39
    :goto_0
    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 41
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bo;->a(Lcom/chartboost/sdk/impl/bo;)F

    move-result v1

    cmpl-float v1, v1, v0

    if-lez v1, :cond_0

    .line 42
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Lcom/chartboost/sdk/impl/bo;->b(Lcom/chartboost/sdk/impl/bo;F)F

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bo;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 45
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bo;->invalidate()V

    .line 46
    :cond_1
    return-void

    .line 38
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo$1;->a:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bo;->getHeight()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0
.end method
