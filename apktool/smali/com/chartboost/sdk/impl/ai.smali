.class public final Lcom/chartboost/sdk/impl/ai;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/bn$a;


# instance fields
.field private a:Landroid/widget/LinearLayout;

.field private b:Lcom/chartboost/sdk/impl/bg;

.field private c:Landroid/widget/TextView;

.field private d:Lcom/chartboost/sdk/impl/bh;

.field private e:Lcom/chartboost/sdk/impl/ae;

.field private f:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V
    .locals 1

    .prologue
    .line 31
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 28
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/chartboost/sdk/impl/ai;->f:I

    .line 32
    iput-object p2, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    .line 33
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ai;->a(Landroid/content/Context;)V

    .line 34
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/impl/bh;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->d:Lcom/chartboost/sdk/impl/bh;

    return-object v0
.end method

.method private a(Landroid/content/Context;)V
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/16 v7, 0x11

    const/4 v6, 0x0

    const/4 v5, -0x2

    .line 37
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 38
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 39
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 41
    invoke-virtual {p0, v8}, Lcom/chartboost/sdk/impl/ai;->setOrientation(I)V

    .line 43
    invoke-virtual {p0, v7}, Lcom/chartboost/sdk/impl/ai;->setGravity(I)V

    .line 45
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/ai;->a:Landroid/widget/LinearLayout;

    .line 46
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->a:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 47
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->a:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 48
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->a:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 50
    new-instance v2, Lcom/chartboost/sdk/impl/bg;

    invoke-direct {v2, v0}, Lcom/chartboost/sdk/impl/bg;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/ai;->b:Lcom/chartboost/sdk/impl/bg;

    .line 51
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->b:Lcom/chartboost/sdk/impl/bg;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bg;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 52
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->b:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0, v6, v6, v1, v6}, Lcom/chartboost/sdk/impl/bg;->setPadding(IIII)V

    .line 53
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 54
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget v4, v4, Lcom/chartboost/sdk/impl/ae;->E:F

    invoke-virtual {v2, v0, v3, v4}, Lcom/chartboost/sdk/impl/ae;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V

    .line 56
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/ai;->c:Landroid/widget/TextView;

    .line 57
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->c:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 58
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->c:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 59
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->c:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 61
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->a:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->b:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->a:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->c:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v0, Lcom/chartboost/sdk/impl/ai$1;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, p0, v2}, Lcom/chartboost/sdk/impl/ai$1;-><init>(Lcom/chartboost/sdk/impl/ai;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->d:Lcom/chartboost/sdk/impl/bh;

    .line 71
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v6, v6, v6, v1}, Lcom/chartboost/sdk/impl/bh;->setPadding(IIII)V

    .line 72
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->d:Lcom/chartboost/sdk/impl/bh;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bh;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 73
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1, v1, v1, v1}, Lcom/chartboost/sdk/impl/bh;->setPadding(IIII)V

    .line 74
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 75
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget v3, v3, Lcom/chartboost/sdk/impl/ae;->E:F

    invoke-virtual {v1, v0, v2, v3}, Lcom/chartboost/sdk/impl/ae;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V

    .line 77
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 78
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->b:Lcom/chartboost/sdk/impl/bg;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bg;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 79
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 80
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->d:Lcom/chartboost/sdk/impl/bh;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 82
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->a:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Lcom/chartboost/sdk/impl/ai;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {p0, v1, v0}, Lcom/chartboost/sdk/impl/ai;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->a()V

    .line 85
    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/impl/ae;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 4

    .prologue
    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->p()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ai;->a(Z)V

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->c:Landroid/widget/TextView;

    const/4 v1, 0x2

    const/high16 v2, 0x41800000    # 16.0f

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    iget v3, v3, Lcom/chartboost/sdk/impl/ae;->E:F

    invoke-static {v3}, Landroid/util/FloatMath;->sqrt(F)F

    move-result v3

    mul-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 102
    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 93
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->c:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iput p2, p0, Lcom/chartboost/sdk/impl/ai;->f:I

    .line 95
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->p()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ai;->a(Z)V

    .line 96
    return-void
.end method

.method public a(Z)V
    .locals 1

    .prologue
    .line 89
    if-eqz p1, :cond_0

    const/high16 v0, -0x1000000

    :goto_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ai;->setBackgroundColor(I)V

    .line 90
    return-void

    .line 89
    :cond_0
    iget v0, p0, Lcom/chartboost/sdk/impl/ai;->f:I

    goto :goto_0
.end method

.method public b()Landroid/view/View;
    .locals 0

    .prologue
    .line 106
    return-object p0
.end method
