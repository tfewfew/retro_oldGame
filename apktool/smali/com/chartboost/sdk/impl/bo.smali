.class public final Lcom/chartboost/sdk/impl/bo;
.super Lcom/chartboost/sdk/impl/bk;
.source "SourceFile"


# instance fields
.field private a:Landroid/os/Handler;

.field private b:F

.field private c:J

.field private d:Landroid/graphics/Paint;

.field private e:Landroid/graphics/Paint;

.field private f:Landroid/graphics/Path;

.field private g:Landroid/graphics/Path;

.field private h:Landroid/graphics/RectF;

.field private i:Landroid/graphics/RectF;

.field private j:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 50
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bk;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Lcom/chartboost/sdk/impl/bo$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bo$1;-><init>(Lcom/chartboost/sdk/impl/bo;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    .line 51
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bo;->a(Landroid/content/Context;)V

    .line 52
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bo;)F
    .locals 1

    .prologue
    .line 18
    iget v0, p0, Lcom/chartboost/sdk/impl/bo;->b:F

    return v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bo;F)F
    .locals 1

    .prologue
    .line 18
    iget v0, p0, Lcom/chartboost/sdk/impl/bo;->b:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/chartboost/sdk/impl/bo;->b:F

    return v0
.end method

.method private a(Landroid/content/Context;)V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, -0x1

    .line 67
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 68
    const/4 v1, 0x0

    iput v1, p0, Lcom/chartboost/sdk/impl/bo;->b:F

    .line 69
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    .line 70
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v4, 0x412e848000000000L    # 1000000.0

    div-double/2addr v2, v4

    double-to-long v2, v2

    iput-wide v2, p0, Lcom/chartboost/sdk/impl/bo;->c:J

    .line 72
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bo;->d:Landroid/graphics/Paint;

    .line 73
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->d:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 74
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->d:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->d:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 76
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 78
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bo;->e:Landroid/graphics/Paint;

    .line 79
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->e:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 81
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 83
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bo;->f:Landroid/graphics/Path;

    .line 84
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    .line 86
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    .line 87
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bo;->h:Landroid/graphics/RectF;

    .line 88
    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bo;F)F
    .locals 1

    .prologue
    .line 18
    iget v0, p0, Lcom/chartboost/sdk/impl/bo;->b:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chartboost/sdk/impl/bo;->b:F

    return v0
.end method


# virtual methods
.method protected a(Landroid/graphics/Canvas;)V
    .locals 9

    .prologue
    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v7, 0x3fc00000    # 1.5f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v5, 0x0

    .line 92
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bo;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    .line 95
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v3

    .line 96
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 97
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isReverse()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    const/high16 v0, 0x43340000    # 180.0f

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bo;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v6

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bo;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v6

    invoke-virtual {p1, v0, v2, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->h:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bo;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bo;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v5, v5, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 102
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->h:Landroid/graphics/RectF;

    mul-float v2, v7, v1

    mul-float v4, v7, v1

    invoke-virtual {v0, v2, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 103
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bo;->getWidth()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    div-float/2addr v0, v6

    .line 104
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->h:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bo;->d:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->h:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 108
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    mul-float v2, v8, v1

    mul-float/2addr v1, v8

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 109
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    :goto_1
    div-float/2addr v0, v6

    .line 110
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->f:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 111
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->f:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v0, v0, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 114
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 115
    :goto_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 116
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 117
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 118
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 119
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    mul-float v2, v0, v6

    invoke-virtual {v1, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 120
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v5, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 127
    :goto_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 130
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 131
    const/4 v1, 0x1

    .line 133
    :try_start_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->f:Landroid/graphics/Path;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    :goto_4
    if-eqz v1, :cond_8

    .line 141
    neg-float v1, v0

    iget v2, p0, Lcom/chartboost/sdk/impl/bo;->b:F

    add-float/2addr v1, v2

    :goto_5
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    :goto_6
    add-float/2addr v2, v0

    cmpg-float v2, v1, v2

    if-gez v2, :cond_8

    .line 142
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    .line 143
    :goto_7
    add-float/2addr v2, v1

    .line 146
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 147
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 148
    iget-object v4, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    invoke-virtual {p1, v4, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 153
    :goto_8
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bo;->e:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 156
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 141
    mul-float v2, v6, v0

    add-float/2addr v1, v2

    goto :goto_5

    .line 103
    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bo;->getHeight()I

    move-result v0

    goto/16 :goto_0

    .line 109
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    goto/16 :goto_1

    .line 114
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    goto/16 :goto_2

    .line 122
    :cond_4
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v5, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 123
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 124
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    mul-float v2, v0, v6

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 125
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->g:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_3

    .line 134
    :catch_0
    move-exception v1

    .line 137
    const/4 v1, 0x0

    goto :goto_4

    .line 141
    :cond_5
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    goto :goto_6

    .line 142
    :cond_6
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    goto :goto_7

    .line 150
    :cond_7
    iget-object v4, p0, Lcom/chartboost/sdk/impl/bo;->i:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_8

    .line 159
    :cond_8
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 162
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 165
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v2

    double-to-long v0, v0

    .line 166
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/bo;->c:J

    sub-long/2addr v0, v2

    .line 167
    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x10

    sub-long v0, v4, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 169
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 170
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 171
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .prologue
    .line 186
    invoke-super {p0}, Lcom/chartboost/sdk/impl/bk;->onAttachedToWindow()V

    .line 187
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 188
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 189
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 193
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 194
    invoke-super {p0}, Lcom/chartboost/sdk/impl/bk;->onDetachedFromWindow()V

    .line 195
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 2
    .param p1, "visibility"    # I

    .prologue
    .line 177
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/bk;->onWindowVisibilityChanged(I)V

    .line 178
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 180
    if-nez p1, :cond_0

    .line 181
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bo;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bo;->j:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 182
    :cond_0
    return-void
.end method
