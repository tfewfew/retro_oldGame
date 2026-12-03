.class public Lcom/chartboost/sdk/impl/ah;
.super Lcom/chartboost/sdk/impl/bk;
.source "SourceFile"


# instance fields
.field private a:Landroid/graphics/Paint;

.field private b:Landroid/graphics/Paint;

.field private c:Landroid/graphics/Path;

.field private d:Landroid/graphics/RectF;

.field private e:Landroid/graphics/RectF;

.field private f:I

.field private g:F

.field private h:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bk;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ah;->a(Landroid/content/Context;)V

    .line 30
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 44
    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/ah;->f:I

    .line 45
    const/4 v0, -0x1

    .line 46
    const v1, -0x33000001    # -1.3421772E8f

    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 49
    const/high16 v3, 0x40900000    # 4.5f

    mul-float/2addr v3, v2

    iput v3, p0, Lcom/chartboost/sdk/impl/ah;->g:F

    .line 51
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/ah;->a:Landroid/graphics/Paint;

    .line 52
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ah;->a:Landroid/graphics/Paint;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->a:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 54
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->a:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->a:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 57
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->b:Landroid/graphics/Paint;

    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->b:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->b:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 60
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->b:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 62
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->c:Landroid/graphics/Path;

    .line 64
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->e:Landroid/graphics/RectF;

    .line 65
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->d:Landroid/graphics/RectF;

    .line 66
    return-void
.end method


# virtual methods
.method public a(F)V
    .locals 2

    .prologue
    .line 116
    iput p1, p0, Lcom/chartboost/sdk/impl/ah;->h:F

    .line 117
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 118
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->invalidate()V

    .line 119
    :cond_0
    return-void
.end method

.method public a(I)V
    .locals 0

    .prologue
    .line 97
    iput p1, p0, Lcom/chartboost/sdk/impl/ah;->f:I

    .line 98
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->invalidate()V

    .line 99
    return-void
.end method

.method protected a(Landroid/graphics/Canvas;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 70
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 73
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah;->d:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 74
    const/4 v1, 0x1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 75
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah;->d:Landroid/graphics/RectF;

    int-to-float v2, v0

    int-to-float v0, v0

    invoke-virtual {v1, v2, v0}, Landroid/graphics/RectF;->inset(FF)V

    .line 76
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->c:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 77
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->c:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah;->d:Landroid/graphics/RectF;

    iget v2, p0, Lcom/chartboost/sdk/impl/ah;->g:F

    iget v3, p0, Lcom/chartboost/sdk/impl/ah;->g:F

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 79
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 80
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->c:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 83
    iget v0, p0, Lcom/chartboost/sdk/impl/ah;->f:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 86
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->e:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah;->d:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 87
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->e:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah;->e:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ah;->e:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/chartboost/sdk/impl/ah;->h:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ah;->e:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 88
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->e:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 90
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 93
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->d:Landroid/graphics/RectF;

    iget v1, p0, Lcom/chartboost/sdk/impl/ah;->g:F

    iget v2, p0, Lcom/chartboost/sdk/impl/ah;->g:F

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ah;->a:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 94
    return-void
.end method

.method public b(F)V
    .locals 0

    .prologue
    .line 122
    iput p1, p0, Lcom/chartboost/sdk/impl/ah;->g:F

    .line 123
    return-void
.end method

.method public b(I)V
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->a:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->invalidate()V

    .line 104
    return-void
.end method

.method public c(I)V
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->b:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 108
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->invalidate()V

    .line 109
    return-void
.end method
