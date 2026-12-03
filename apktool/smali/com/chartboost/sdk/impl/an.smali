.class public abstract Lcom/chartboost/sdk/impl/an;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/at$b;


# instance fields
.field protected a:Landroid/view/View$OnClickListener;

.field private b:Landroid/graphics/Rect;

.field private c:Landroid/graphics/Paint;

.field private d:Landroid/graphics/Paint;

.field private e:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/an;->b:Landroid/graphics/Rect;

    .line 24
    iput-object v1, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    .line 25
    iput-object v1, p0, Lcom/chartboost/sdk/impl/an;->d:Landroid/graphics/Paint;

    .line 26
    iput-object v1, p0, Lcom/chartboost/sdk/impl/an;->e:Landroid/graphics/Rect;

    .line 27
    iput-object v1, p0, Lcom/chartboost/sdk/impl/an;->a:Landroid/view/View$OnClickListener;

    .line 31
    return-void
.end method

.method private a(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 49
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->d:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/an;->d:Landroid/graphics/Paint;

    .line 51
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->d:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 52
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->d:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->e:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    iget v0, p2, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/an;->e:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    if-ne v0, v2, :cond_1

    iget v0, p2, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/an;->e:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    if-eq v0, v2, :cond_3

    .line 60
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->e:Landroid/graphics/Rect;

    if-nez v0, :cond_2

    .line 61
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/an;->e:Landroid/graphics/Rect;

    .line 62
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->e:Landroid/graphics/Rect;

    invoke-virtual {v0, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 63
    iget-object v8, p0, Lcom/chartboost/sdk/impl/an;->d:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget v2, p2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v3

    const v5, -0x161617

    const v6, -0x232324

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 67
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->d:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 68
    return-void
.end method

.method private b(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 7

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    .line 72
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 73
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    .line 74
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    const v1, -0xb0b0c

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    iget v0, p2, Landroid/graphics/Rect;->left:I

    int-to-float v1, v0

    iget v0, p2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v0

    iget v0, p2, Landroid/graphics/Rect;->right:I

    int-to-float v3, v0

    iget v0, p2, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    add-float v4, v0, v6

    iget-object v5, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 83
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    iget v0, p2, Landroid/graphics/Rect;->left:I

    int-to-float v1, v0

    iget v0, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    sub-float v2, v0, v6

    iget v0, p2, Landroid/graphics/Rect;->right:I

    int-to-float v3, v0

    iget v0, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    iget-object v5, p0, Lcom/chartboost/sdk/impl/an;->c:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 85
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v3, 0x0

    .line 37
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->b:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/an;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/an;->a()I

    move-result v2

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->b:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/impl/an;->a(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 39
    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->b:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/impl/an;->b(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 40
    return-void
.end method
