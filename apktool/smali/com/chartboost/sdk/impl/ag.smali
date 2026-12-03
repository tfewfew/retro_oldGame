.class public final Lcom/chartboost/sdk/impl/ag;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/bn$a;


# instance fields
.field private a:Landroid/widget/RelativeLayout;

.field private b:Lcom/chartboost/sdk/impl/bg;

.field private c:Lcom/chartboost/sdk/impl/bh;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/TextView;

.field private f:Lcom/chartboost/sdk/impl/ae;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V
    .locals 0

    .prologue
    .line 30
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 31
    iput-object p2, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    .line 32
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ag;->a(Landroid/content/Context;)V

    .line 33
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ag;)Lcom/chartboost/sdk/impl/ae;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    return-object v0
.end method

.method private a(Landroid/content/Context;)V
    .locals 9

    .prologue
    const/16 v8, 0x11

    const/4 v7, 0x0

    const v6, -0xe8eaeb

    const/4 v5, 0x1

    const/4 v4, -0x2

    .line 36
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ag;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 37
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ag;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 38
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 40
    invoke-virtual {p0, v5}, Lcom/chartboost/sdk/impl/ag;->setGravity(I)V

    .line 41
    invoke-virtual {p0, v5}, Lcom/chartboost/sdk/impl/ag;->setOrientation(I)V

    .line 43
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/ag;->a:Landroid/widget/RelativeLayout;

    .line 45
    new-instance v2, Lcom/chartboost/sdk/impl/bg;

    invoke-direct {v2, v0}, Lcom/chartboost/sdk/impl/bg;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/ag;->b:Lcom/chartboost/sdk/impl/bg;

    .line 46
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ag;->b:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v2, v1, v1, v1, v1}, Lcom/chartboost/sdk/impl/bg;->setPadding(IIII)V

    .line 47
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 48
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ag;->b:Lcom/chartboost/sdk/impl/bg;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/bg;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 49
    :cond_0
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 51
    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 53
    new-instance v3, Lcom/chartboost/sdk/impl/ag$1;

    invoke-direct {v3, p0, v0}, Lcom/chartboost/sdk/impl/ag$1;-><init>(Lcom/chartboost/sdk/impl/ag;Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/ag;->c:Lcom/chartboost/sdk/impl/bh;

    .line 59
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1, v1, v1, v1}, Lcom/chartboost/sdk/impl/bh;->setPadding(IIII)V

    .line 60
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->v:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->c:Lcom/chartboost/sdk/impl/bh;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/ae;->v:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 62
    :cond_1
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 64
    const/16 v3, 0xb

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 66
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ag;->a:Landroid/widget/RelativeLayout;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ag;->b:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v3, v4, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ag;->a:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ag;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v2, v3, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ag;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    .line 70
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 71
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 72
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 73
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v7, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 75
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ag;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    .line 76
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 77
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 78
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 79
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v7, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 81
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ag;->addView(Landroid/view/View;)V

    .line 82
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ag;->addView(Landroid/view/View;)V

    .line 83
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ag;->addView(Landroid/view/View;)V

    .line 84
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ag;->a()V

    .line 85
    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    .prologue
    const/4 v3, 0x2

    .line 90
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    const/high16 v1, 0x41900000    # 18.0f

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    iget v2, v2, Lcom/chartboost/sdk/impl/ae;->E:F

    invoke-static {v2}, Landroid/util/FloatMath;->sqrt(F)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 91
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    const/high16 v1, 0x41800000    # 16.0f

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ag;->f:Lcom/chartboost/sdk/impl/ae;

    iget v2, v2, Lcom/chartboost/sdk/impl/ae;->E:F

    invoke-static {v2}, Landroid/util/FloatMath;->sqrt(F)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 92
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->d:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag;->e:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    return-void
.end method

.method public b()Landroid/view/View;
    .locals 0

    .prologue
    .line 96
    return-object p0
.end method
