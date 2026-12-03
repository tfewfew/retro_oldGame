.class public abstract Lcom/chartboost/sdk/impl/af$a;
.super Lcom/chartboost/sdk/d$a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/af;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "a"
.end annotation


# instance fields
.field private c:Z

.field protected f:Lcom/chartboost/sdk/impl/bg;

.field protected g:Lcom/chartboost/sdk/impl/bh;

.field protected h:Lcom/chartboost/sdk/impl/bp;

.field final synthetic i:Lcom/chartboost/sdk/impl/af;


# direct methods
.method protected constructor <init>(Lcom/chartboost/sdk/impl/af;Landroid/content/Context;)V
    .locals 3

    .prologue
    const/4 v0, 0x0

    const/4 v2, -0x1

    .line 47
    iput-object p1, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/d$a;-><init>(Lcom/chartboost/sdk/d;Landroid/content/Context;)V

    .line 49
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/af$a;->c:Z

    .line 51
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/af$a;->setBackgroundColor(I)V

    .line 52
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/af$a;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    new-instance v0, Lcom/chartboost/sdk/impl/bp;

    invoke-direct {v0, p2}, Lcom/chartboost/sdk/impl/bp;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->h:Lcom/chartboost/sdk/impl/bp;

    .line 56
    new-instance v0, Lcom/chartboost/sdk/impl/bg;

    invoke-direct {v0, p2}, Lcom/chartboost/sdk/impl/bg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->f:Lcom/chartboost/sdk/impl/bg;

    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->f:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 60
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->h:Lcom/chartboost/sdk/impl/bp;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/af$a;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    return-void
.end method


# virtual methods
.method protected a(II)V
    .locals 12

    .prologue
    const/4 v11, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v1, -0x2

    const/high16 v9, 0x40000000    # 2.0f

    .line 77
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/af$a;->c:Z

    if-nez v0, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/af$a;->d()V

    .line 79
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/af$a;->c:Z

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/af;->a()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v3

    .line 85
    if-eqz v3, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/af;->a(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    move-object v2, v0

    .line 86
    :goto_0
    if-eqz v3, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/af;->c(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    .line 88
    :goto_1
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 90
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 93
    const-string v1, "CBNativeInterstitialViewProtocol"

    const-string v6, "Laying out interstitial"

    invoke-static {v1, v6}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-virtual {v1, v4, v2, v10}, Lcom/chartboost/sdk/impl/af;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V

    .line 97
    int-to-float v1, p1

    iget v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v6, v6

    div-float/2addr v1, v6

    int-to-float v6, p2

    iget v7, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-static {v1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 99
    iget-object v6, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-static {v1, v10}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v6, Lcom/chartboost/sdk/impl/af;->E:F

    .line 100
    iget v1, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v1, v1

    iget-object v6, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget v6, v6, Lcom/chartboost/sdk/impl/af;->E:F

    mul-float/2addr v1, v6

    float-to-int v1, v1

    iput v1, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 101
    iget v1, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v1, v1

    iget-object v6, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget v6, v6, Lcom/chartboost/sdk/impl/af;->E:F

    mul-float/2addr v1, v6

    float-to-int v1, v1

    iput v1, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 103
    iget-object v6, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    if-eqz v3, :cond_3

    const-string v1, "frame-portrait"

    :goto_2
    invoke-virtual {v6, v1}, Lcom/chartboost/sdk/impl/af;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v1

    .line 104
    iget v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int v6, p1, v6

    int-to-float v6, v6

    div-float/2addr v6, v9

    iget v7, v1, Landroid/graphics/Point;->x:I

    int-to-float v7, v7

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v8

    div-float/2addr v7, v8

    iget-object v8, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget v8, v8, Lcom/chartboost/sdk/impl/af;->E:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 105
    iget v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int v6, p2, v6

    int-to-float v6, v6

    div-float/2addr v6, v9

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v7

    div-float/2addr v1, v7

    iget-object v7, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget v7, v7, Lcom/chartboost/sdk/impl/af;->E:F

    mul-float/2addr v1, v7

    add-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v4, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 108
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget v6, v6, Lcom/chartboost/sdk/impl/af;->E:F

    invoke-virtual {v1, v5, v0, v6}, Lcom/chartboost/sdk/impl/af;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V

    .line 109
    iget-object v6, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    if-eqz v3, :cond_4

    const-string v1, "close-portrait"

    :goto_3
    invoke-virtual {v6, v1}, Lcom/chartboost/sdk/impl/af;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v1

    .line 110
    iget v3, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    neg-int v3, v3

    int-to-float v3, v3

    mul-float/2addr v3, v10

    iget-object v6, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget v6, v6, Lcom/chartboost/sdk/impl/af;->E:F

    mul-float/2addr v3, v6

    iget v6, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    mul-int/lit8 v6, v6, 0x0

    int-to-float v6, v6

    iget-object v7, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    iget v7, v7, Lcom/chartboost/sdk/impl/af;->E:F

    mul-float/2addr v6, v7

    .line 111
    iget v7, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v8, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    add-int/2addr v7, v8

    iget v8, v1, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    add-float/2addr v3, v8

    iget v8, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v8, v8

    div-float/2addr v8, v9

    sub-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v3, v7

    .line 112
    iget v7, v4, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    add-float/2addr v1, v6

    iget v6, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v6, v6

    div-float/2addr v6, v9

    sub-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v1, v7

    .line 113
    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v6, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int v6, p1, v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v5, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 114
    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v3, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int v3, p2, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v5, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 115
    const/16 v1, 0xb

    invoke-virtual {v5, v1, v11}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 117
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->f:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v1, v4}, Lcom/chartboost/sdk/impl/bg;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1, v5}, Lcom/chartboost/sdk/impl/bh;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->f:Lcom/chartboost/sdk/impl/bg;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/impl/bg;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 122
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->f:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bg;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 123
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 124
    return-void

    .line 85
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/af;->b(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    move-object v2, v0

    goto/16 :goto_0

    .line 86
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/af;->d(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    goto/16 :goto_1

    .line 103
    :cond_3
    const-string v1, "frame-landscape"

    goto/16 :goto_2

    .line 109
    :cond_4
    const-string v1, "close-landscape"

    goto/16 :goto_3
.end method

.method protected a(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 138
    :goto_0
    invoke-static {}, Lcom/chartboost/sdk/impl/af;->q()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/af$a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 139
    invoke-static {}, Lcom/chartboost/sdk/impl/af;->r()I

    goto :goto_0

    .line 140
    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/af;->q()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setId(I)V

    .line 141
    invoke-static {}, Lcom/chartboost/sdk/impl/af;->r()I

    .line 142
    return-void
.end method

.method public c()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 132
    invoke-super {p0}, Lcom/chartboost/sdk/d$a;->c()V

    .line 133
    iput-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->f:Lcom/chartboost/sdk/impl/bg;

    .line 134
    iput-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->g:Lcom/chartboost/sdk/impl/bh;

    .line 135
    return-void
.end method

.method protected d()V
    .locals 2

    .prologue
    .line 66
    new-instance v0, Lcom/chartboost/sdk/impl/af$a$1;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/af$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/impl/af$a$1;-><init>(Lcom/chartboost/sdk/impl/af$a;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->g:Lcom/chartboost/sdk/impl/bh;

    .line 72
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/af$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 73
    return-void
.end method

.method protected g()V
    .locals 1

    .prologue
    .line 127
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$a;->i:Lcom/chartboost/sdk/impl/af;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/af;->e(Lcom/chartboost/sdk/impl/af;)V

    .line 128
    return-void
.end method
