.class public Lcom/chartboost/sdk/impl/ad$a;
.super Lcom/chartboost/sdk/impl/af$a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field protected c:Lcom/chartboost/sdk/impl/bh;

.field final synthetic d:Lcom/chartboost/sdk/impl/ad;


# direct methods
.method protected constructor <init>(Lcom/chartboost/sdk/impl/ad;Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 23
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/af$a;-><init>(Lcom/chartboost/sdk/impl/af;Landroid/content/Context;)V

    .line 25
    new-instance v0, Lcom/chartboost/sdk/impl/ad$a$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/chartboost/sdk/impl/ad$a$1;-><init>(Lcom/chartboost/sdk/impl/ad$a;Landroid/content/Context;Lcom/chartboost/sdk/impl/ad;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->c:Lcom/chartboost/sdk/impl/bh;

    .line 32
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ad$a;->a(Landroid/view/View;)V

    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ad$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 35
    return-void
.end method


# virtual methods
.method protected a(FF)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    invoke-virtual {v0, v1, v1}, Lcom/chartboost/sdk/impl/ad;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    .line 39
    return-void
.end method

.method protected a(II)V
    .locals 7

    .prologue
    const/4 v3, -0x2

    const/high16 v6, 0x40000000    # 2.0f

    .line 43
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/impl/af$a;->a(II)V

    .line 44
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ad;->a()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    .line 45
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v1

    .line 48
    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ad;->a(Lcom/chartboost/sdk/impl/ad;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    .line 49
    :goto_0
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 52
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    iget v4, v4, Lcom/chartboost/sdk/impl/ad;->E:F

    invoke-virtual {v3, v2, v0, v4}, Lcom/chartboost/sdk/impl/ad;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V

    .line 53
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    if-eqz v1, :cond_1

    const-string v1, "ad-portrait"

    :goto_1
    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/ad;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v1

    .line 54
    iget v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int v3, p1, v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    iget v4, v1, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v5

    div-float/2addr v4, v5

    iget-object v5, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    iget v5, v5, Lcom/chartboost/sdk/impl/ad;->E:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 55
    iget v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int v3, p2, v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v4

    div-float/2addr v1, v4

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    iget v4, v4, Lcom/chartboost/sdk/impl/ad;->E:F

    mul-float/2addr v1, v4

    add-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 57
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ad$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bh;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ad$a;->c:Lcom/chartboost/sdk/impl/bh;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bh;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 59
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ad$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 60
    return-void

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->d:Lcom/chartboost/sdk/impl/ad;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ad;->b(Lcom/chartboost/sdk/impl/ad;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    goto :goto_0

    .line 53
    :cond_1
    const-string v1, "ad-landscape"

    goto :goto_1
.end method

.method public c()V
    .locals 1

    .prologue
    .line 64
    invoke-super {p0}, Lcom/chartboost/sdk/impl/af$a;->c()V

    .line 65
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ad$a;->c:Lcom/chartboost/sdk/impl/bh;

    .line 66
    return-void
.end method
