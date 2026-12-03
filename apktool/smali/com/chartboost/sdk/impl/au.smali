.class public final Lcom/chartboost/sdk/impl/au;
.super Landroid/widget/Button;
.source "SourceFile"


# instance fields
.field private a:Landroid/graphics/Path;

.field private b:Landroid/graphics/Path;

.field private c:Landroid/graphics/Path;

.field private d:Landroid/graphics/RectF;

.field private e:Landroid/graphics/Paint;

.field private f:Landroid/graphics/Paint;

.field private g:Landroid/graphics/Shader;

.field private h:Landroid/graphics/Shader;

.field private i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/au;->a(Landroid/content/Context;)V

    .line 46
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->a:Landroid/graphics/Path;

    return-object v0
.end method

.method private a()V
    .locals 9

    .prologue
    const/4 v6, 0x0

    const/4 v8, 0x3

    const/4 v1, 0x0

    .line 174
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/au;->getHeight()I

    move-result v0

    .line 176
    iget v2, p0, Lcom/chartboost/sdk/impl/au;->i:I

    if-ne v0, v2, :cond_0

    .line 189
    :goto_0
    return-void

    .line 178
    :cond_0
    iput v0, p0, Lcom/chartboost/sdk/impl/au;->i:I

    .line 180
    new-array v5, v8, [I

    fill-array-data v5, :array_0

    .line 182
    new-instance v0, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/au;->getHeight()I

    move-result v2

    int-to-float v4, v2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->g:Landroid/graphics/Shader;

    .line 185
    new-array v5, v8, [I

    fill-array-data v5, :array_1

    .line 187
    new-instance v0, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/au;->getHeight()I

    move-result v2

    int-to-float v4, v2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->h:Landroid/graphics/Shader;

    goto :goto_0

    .line 180
    nop

    :array_0
    .array-data 4
        -0x13dd6
        -0x15e00
        -0x17c00
    .end array-data

    .line 185
    :array_1
    .array-data 4
        -0x17c00
        -0x15e00
        -0x13dd6
    .end array-data
.end method

.method private a(Landroid/content/Context;)V
    .locals 9

    .prologue
    const/4 v8, -0x1

    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    .line 60
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 61
    const/4 v1, 0x2

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p0, v1, v2}, Lcom/chartboost/sdk/impl/au;->setTextSize(IF)V

    .line 62
    mul-float v1, v3, v0

    mul-float v2, v3, v0

    mul-float/2addr v3, v0

    const v4, -0xffb48d

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/chartboost/sdk/impl/au;->setShadowLayer(FFFI)V

    .line 63
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v5}, Lcom/chartboost/sdk/impl/au;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 64
    invoke-virtual {p0, v8}, Lcom/chartboost/sdk/impl/au;->setTextColor(I)V

    .line 65
    invoke-virtual {p0, v5}, Lcom/chartboost/sdk/impl/au;->setClickable(Z)V

    .line 66
    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/au;->setGravity(I)V

    .line 67
    mul-float v1, v7, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-float v2, v6, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    mul-float v3, v7, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/chartboost/sdk/impl/au;->setPadding(IIII)V

    .line 69
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->a:Landroid/graphics/Path;

    .line 70
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->b:Landroid/graphics/Path;

    .line 71
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->c:Landroid/graphics/Path;

    .line 72
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->d:Landroid/graphics/RectF;

    .line 74
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->e:Landroid/graphics/Paint;

    .line 75
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->e:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 76
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->e:Landroid/graphics/Paint;

    const v1, -0x449c00

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 77
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 79
    iput v8, p0, Lcom/chartboost/sdk/impl/au;->i:I

    .line 80
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/au;->f:Landroid/graphics/Paint;

    .line 81
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->f:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 84
    new-instance v0, Lcom/chartboost/sdk/impl/au$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/au$1;-><init>(Lcom/chartboost/sdk/impl/au;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/au;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 171
    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/RectF;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->d:Landroid/graphics/RectF;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/au;)V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/au;->a()V

    return-void
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Shader;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->h:Landroid/graphics/Shader;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Shader;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->g:Landroid/graphics/Shader;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->f:Landroid/graphics/Paint;

    return-object v0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->b:Landroid/graphics/Path;

    return-object v0
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->c:Landroid/graphics/Path;

    return-object v0
.end method

.method static synthetic i(Lcom/chartboost/sdk/impl/au;)Landroid/graphics/Paint;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/au;->e:Landroid/graphics/Paint;

    return-object v0
.end method
