.class Lcom/chartboost/sdk/impl/au$1;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/au;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:Z

.field final synthetic b:Lcom/chartboost/sdk/impl/au;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/au;)V
    .locals 1

    .prologue
    .line 84
    iput-object p1, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 85
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/au$1;->a:Z

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v0, 0x0

    const/high16 v6, 0x40000000    # 2.0f

    .line 89
    iget-object v1, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/au;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->density:F

    .line 91
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/au$1;->getState()[I

    move-result-object v3

    move v1, v0

    .line 92
    :goto_0
    array-length v4, v3

    if-ge v0, v4, :cond_1

    .line 93
    aget v4, v3, v0

    const v5, 0x10100a7

    if-ne v4, v5, :cond_0

    .line 94
    const/4 v1, 0x1

    .line 92
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 97
    :cond_1
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float v3, v0, v2

    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->a(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->b(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/au$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 102
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->a(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v0

    iget-object v4, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v4}, Lcom/chartboost/sdk/impl/au;->b(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/RectF;

    move-result-object v4

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v4, v3, v3, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 105
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->c(Lcom/chartboost/sdk/impl/au;)V

    .line 106
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->f(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v4

    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->d(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Shader;

    move-result-object v0

    :goto_1
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->a(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v0

    iget-object v4, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v4}, Lcom/chartboost/sdk/impl/au;->f(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 110
    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr v0, v2

    .line 112
    iget-object v2, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/au;->g(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 113
    iget-object v2, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/au;->b(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/RectF;

    move-result-object v2

    div-float v4, v0, v6

    div-float v5, v0, v6

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 114
    iget-object v2, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/au;->g(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v2

    iget-object v4, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v4}, Lcom/chartboost/sdk/impl/au;->b(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/RectF;

    move-result-object v4

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v4, v3, v3, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 116
    iget-object v2, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/au;->h(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 117
    iget-object v2, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/au;->b(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v4, 0x0

    div-float/2addr v0, v6

    invoke-virtual {v2, v4, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 118
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->h(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/au;->b(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/RectF;

    move-result-object v2

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v3, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 121
    if-nez v1, :cond_2

    .line 122
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->i(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->h(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/au;->i(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 127
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->i(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v0

    const v1, -0x449c00

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 128
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->g(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/au;->i(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 129
    return-void

    .line 106
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->e(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Shader;

    move-result-object v0

    goto/16 :goto_1
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 145
    const/4 v0, 0x1

    return v0
.end method

.method public isStateful()Z
    .locals 1

    .prologue
    .line 167
    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 6
    .param p1, "states"    # [I

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 151
    move v0, v1

    move v2, v1

    .line 152
    :goto_0
    array-length v4, p1

    if-ge v0, v4, :cond_1

    .line 153
    aget v4, p1, v0

    const v5, 0x10100a7

    if-ne v4, v5, :cond_0

    move v2, v3

    .line 152
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 156
    :cond_1
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/au$1;->a:Z

    if-eq v0, v2, :cond_2

    .line 157
    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/au$1;->a:Z

    .line 158
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/au$1;->invalidateSelf()V

    .line 162
    :goto_1
    return v3

    :cond_2
    move v3, v1

    goto :goto_1
.end method

.method public setAlpha(I)V
    .locals 1
    .param p1, "alpha"    # I

    .prologue
    .line 133
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->i(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 134
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->f(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 135
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    .param p1, "cf"    # Landroid/graphics/ColorFilter;

    .prologue
    .line 139
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->i(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 140
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au$1;->b:Lcom/chartboost/sdk/impl/au;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/au;->f(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 141
    return-void
.end method
