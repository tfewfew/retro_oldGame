.class public final Lcom/chartboost/sdk/impl/am;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.implements Lcom/chartboost/sdk/impl/bn$a;


# static fields
.field private static k:Landroid/os/Handler;


# instance fields
.field private a:Landroid/widget/RelativeLayout;

.field private b:Lcom/chartboost/sdk/impl/ak;

.field private c:Lcom/chartboost/sdk/impl/ak;

.field private d:Lcom/chartboost/sdk/impl/bh;

.field private e:Landroid/widget/TextView;

.field private f:Lcom/chartboost/sdk/impl/ah;

.field private g:Lcom/chartboost/sdk/impl/al;

.field private h:Lcom/chartboost/sdk/impl/ae;

.field private i:Z

.field private j:Z

.field private l:Ljava/lang/Runnable;

.field private m:Ljava/lang/Runnable;

.field private n:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 46
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    .line 47
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->j:Z

    .line 238
    new-instance v0, Lcom/chartboost/sdk/impl/am$2;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/am$2;-><init>(Lcom/chartboost/sdk/impl/am;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/am;->l:Ljava/lang/Runnable;

    .line 244
    new-instance v0, Lcom/chartboost/sdk/impl/am$3;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/am$3;-><init>(Lcom/chartboost/sdk/impl/am;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/am;->m:Ljava/lang/Runnable;

    .line 301
    new-instance v0, Lcom/chartboost/sdk/impl/am$4;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/am$4;-><init>(Lcom/chartboost/sdk/impl/am;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/am;->n:Ljava/lang/Runnable;

    .line 53
    iput-object p2, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    .line 54
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/am;->a(Landroid/content/Context;)V

    .line 55
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ae;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    return-object v0
.end method

.method private a(Landroid/content/Context;)V
    .locals 13

    .prologue
    const/high16 v12, 0x41200000    # 10.0f

    const/4 v11, 0x0

    const/4 v10, -0x2

    const/16 v9, 0x8

    const/4 v8, -0x1

    .line 58
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 59
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 60
    mul-float v2, v1, v12

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 62
    new-instance v3, Lcom/chartboost/sdk/impl/al;

    invoke-direct {v3, v0}, Lcom/chartboost/sdk/impl/al;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    .line 63
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v3

    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/impl/ae$a;->a(Landroid/view/View;)V

    .line 64
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v8, v10}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 65
    const/16 v4, 0xd

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 66
    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {p0, v4, v3}, Lcom/chartboost/sdk/impl/am;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    new-instance v3, Landroid/widget/RelativeLayout;

    invoke-direct {v3, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/am;->a:Landroid/widget/RelativeLayout;

    .line 70
    new-instance v3, Lcom/chartboost/sdk/impl/ak;

    invoke-direct {v3, v0}, Lcom/chartboost/sdk/impl/ak;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    .line 71
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v3, v9}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 72
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    const/16 v4, 0x15

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/impl/ak;->setGravity(I)V

    .line 73
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/ae;->t:Lcom/chartboost/sdk/Libraries/i;

    .line 74
    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    const-string v5, "video-click-button"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/impl/ae;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v4

    .line 75
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/i;->c()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v7

    div-float/2addr v6, v7

    const/high16 v7, 0x40c00000    # 6.0f

    mul-float/2addr v7, v1

    add-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v5, v8, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 78
    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 79
    iget-object v6, p0, Lcom/chartboost/sdk/impl/am;->a:Landroid/widget/RelativeLayout;

    iget-object v7, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v6, v7, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance v5, Lcom/chartboost/sdk/impl/am$1;

    invoke-direct {v5, p0, v0}, Lcom/chartboost/sdk/impl/am$1;-><init>(Lcom/chartboost/sdk/impl/am;Landroid/content/Context;)V

    iput-object v5, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    .line 90
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    iget v6, v4, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v7

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 92
    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v6

    div-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 93
    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5, v3, v6}, Lcom/chartboost/sdk/impl/ae;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V

    .line 94
    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v4, v6, v5}, Lcom/chartboost/sdk/impl/ak;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v4, v3}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 97
    new-instance v3, Lcom/chartboost/sdk/impl/ak;

    invoke-direct {v3, v0}, Lcom/chartboost/sdk/impl/ak;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    .line 98
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v3, v9}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 99
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v4, 0x42020000    # 32.5f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v3, v8, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 101
    const/16 v4, 0xc

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 102
    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->a:Landroid/widget/RelativeLayout;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v4, v5, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/impl/ak;->setGravity(I)V

    .line 104
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v3, v2, v2, v2, v2}, Lcom/chartboost/sdk/impl/ak;->setPadding(IIII)V

    .line 106
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    .line 107
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 108
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    const/4 v4, 0x2

    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 109
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    const-string v4, "00:00"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 111
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    const/16 v4, 0x10

    invoke-virtual {v3, v11, v11, v4, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 112
    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->setSingleLine()V

    .line 113
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42400000    # 48.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    iget-object v4, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    invoke-virtual {v4, v5, v3}, Lcom/chartboost/sdk/impl/ak;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    new-instance v3, Lcom/chartboost/sdk/impl/ah;

    invoke-direct {v3, v0}, Lcom/chartboost/sdk/impl/ah;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    .line 117
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-virtual {v0, v9}, Lcom/chartboost/sdk/impl/ah;->setVisibility(I)V

    .line 118
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    mul-float/2addr v1, v12

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v0, v8, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 120
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 121
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/impl/ak;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v8, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 124
    const/4 v1, 0x6

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 125
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v1

    invoke-virtual {v0, v9, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 126
    const/4 v1, 0x5

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 127
    const/4 v1, 0x7

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 128
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1, v0}, Lcom/chartboost/sdk/impl/am;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->a()V

    .line 130
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/am;Z)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/am;->d(Z)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ak;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ah;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ak;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    return-object v0
.end method

.method private d(Z)V
    .locals 1

    .prologue
    .line 185
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/am;->a(ZZ)V

    .line 186
    return-void

    .line 185
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/bh;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/al;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    return-object v0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/am;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/am;)Ljava/lang/Runnable;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->n:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic k()Landroid/os/Handler;
    .locals 1

    .prologue
    .line 34
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 268
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v0

    .line 269
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/am;->b(Z)V

    .line 270
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->requestLayout()V

    .line 271
    return-void
.end method

.method public a(I)V
    .locals 1

    .prologue
    .line 287
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/ak;->setBackgroundColor(I)V

    .line 288
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/ak;->setBackgroundColor(I)V

    .line 289
    return-void
.end method

.method public a(Landroid/media/MediaPlayer;)V
    .locals 1

    .prologue
    .line 144
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/al;->a(Landroid/media/MediaPlayer;)V

    .line 145
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 333
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/al;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 334
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/al;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 335
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/al;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 336
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/al;->setVideoURI(Landroid/net/Uri;)V

    .line 337
    return-void
.end method

.method public a(Z)V
    .locals 4

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 219
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 220
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 221
    if-eqz p1, :cond_1

    .line 222
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->j:Z

    if-nez v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ah;->setVisibility(I)V

    .line 225
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 226
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 235
    :goto_0
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    .line 236
    return-void

    .line 228
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ak;->clearAnimation()V

    .line 229
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ak;->clearAnimation()V

    .line 230
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 231
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/ah;->setVisibility(I)V

    .line 232
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 233
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    goto :goto_0
.end method

.method protected a(ZZ)V
    .locals 8

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 189
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 190
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 192
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->l:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->n()Z

    move-result v0

    if-nez v0, :cond_1

    .line 216
    :cond_0
    :goto_0
    return-void

    .line 195
    :cond_1
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    if-eq p1, v0, :cond_0

    .line 198
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    .line 200
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    if-eqz v0, :cond_3

    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v4, v5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    move-object v2, v0

    .line 201
    :goto_1
    const-wide/16 v4, 0x64

    if-eqz p2, :cond_4

    move v0, v1

    :goto_2
    int-to-long v6, v0

    mul-long/2addr v4, v6

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 202
    invoke-virtual {v2, v1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 203
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->j:Z

    if-nez v0, :cond_2

    .line 204
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 205
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ak;->startAnimation(Landroid/view/animation/Animation;)V

    .line 206
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 208
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/ah;->setVisibility(I)V

    .line 209
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 210
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ak;->startAnimation(Landroid/view/animation/Animation;)V

    .line 212
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    if-eqz v0, :cond_5

    .line 213
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->l:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 200
    :cond_3
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v5, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    move-object v2, v0

    goto :goto_1

    .line 201
    :cond_4
    const/4 v0, 0x2

    goto :goto_2

    .line 215
    :cond_5
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->m:Ljava/lang/Runnable;

    invoke-virtual {v2}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method public b()Landroid/view/View;
    .locals 0

    .prologue
    .line 275
    return-object p0
.end method

.method public b(Z)V
    .locals 3

    .prologue
    const/4 v1, -0x1

    .line 255
    if-eqz p1, :cond_1

    const/high16 v0, -0x1000000

    :goto_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/am;->setBackgroundColor(I)V

    .line 256
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 257
    if-nez p1, :cond_0

    .line 258
    const/4 v1, 0x6

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 259
    const/16 v1, 0x8

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 260
    const/4 v1, 0x5

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 261
    const/4 v1, 0x7

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 263
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    return-void

    .line 255
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c()Lcom/chartboost/sdk/impl/al;
    .locals 1

    .prologue
    .line 279
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    return-object v0
.end method

.method public c(Z)V
    .locals 2

    .prologue
    .line 298
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->e:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 299
    return-void

    .line 298
    :cond_0
    const/16 v0, 0x8

    goto :goto_0
.end method

.method public d()Lcom/chartboost/sdk/impl/ah;
    .locals 1

    .prologue
    .line 283
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->f:Lcom/chartboost/sdk/impl/ah;

    return-object v0
.end method

.method public e()V
    .locals 2

    .prologue
    .line 292
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->b:Lcom/chartboost/sdk/impl/ak;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    .line 293
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/am;->j:Z

    .line 294
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 295
    return-void
.end method

.method public f()V
    .locals 4

    .prologue
    .line 340
    const-string v0, "starting video ad playback, 0s / %d"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/al;->getDuration()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 342
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->start()V

    .line 343
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->n:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 344
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->n:Ljava/lang/Runnable;

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 345
    return-void
.end method

.method public g()V
    .locals 4

    .prologue
    .line 348
    const-string v0, "stopping video ad playback, %d / %d"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/al;->getCurrentPosition()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/al;->getDuration()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 350
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 351
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/al;->getCurrentPosition()I

    move-result v1

    iput v1, v0, Lcom/chartboost/sdk/impl/ae;->x:I

    .line 352
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->pause()V

    .line 355
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->postInvalidate()V

    .line 357
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->n:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 358
    return-void
.end method

.method public h()V
    .locals 2

    .prologue
    .line 361
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/al;->getCurrentPosition()I

    move-result v1

    iput v1, v0, Lcom/chartboost/sdk/impl/ae;->x:I

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->pause()V

    .line 364
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->n:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 365
    return-void
.end method

.method public i()V
    .locals 2

    .prologue
    .line 373
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/al;->setVisibility(I)V

    .line 374
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->invalidate()V

    .line 375
    return-void
.end method

.method public j()Z
    .locals 1

    .prologue
    .line 378
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->isPlaying()Z

    move-result v0

    return v0
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2
    .param p1, "arg0"    # Landroid/media/MediaPlayer;

    .prologue
    .line 166
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/al;->getDuration()I

    move-result v1

    iput v1, v0, Lcom/chartboost/sdk/impl/ae;->x:I

    .line 167
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae$a;->e()V

    .line 169
    :cond_0
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 149
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 150
    sget-object v0, Lcom/chartboost/sdk/impl/am;->k:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->n:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 151
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 6
    .param p1, "mp"    # Landroid/media/MediaPlayer;
    .param p2, "what"    # I
    .param p3, "extra"    # I

    .prologue
    const/4 v5, 0x0

    .line 179
    const-string v0, "VideoError"

    const-string v1, "Video onError what extra: %d %d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae$a;->j()V

    .line 181
    return v5
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1
    .param p1, "mp"    # Landroid/media/MediaPlayer;

    .prologue
    .line 173
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/am;->a(Landroid/media/MediaPlayer;)V

    .line 174
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae$a;->a()V

    .line 175
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v0, 0x1

    .line 155
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->g:Lcom/chartboost/sdk/impl/al;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/al;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :cond_1

    .line 156
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    if-eqz v1, :cond_0

    .line 157
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am;->h:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ae;->C:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/chartboost/sdk/impl/am;->i:Z

    invoke-static {v1, v2, v3}, Lcom/chartboost/sdk/Tracking/a;->d(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 158
    :cond_0
    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/am;->d(Z)V

    .line 161
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .prologue
    .line 134
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 135
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 137
    if-eqz p1, :cond_0

    .line 139
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/am;->a(Z)V

    .line 141
    :cond_0
    return-void
.end method
