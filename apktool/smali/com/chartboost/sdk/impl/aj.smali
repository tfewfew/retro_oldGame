.class public final Lcom/chartboost/sdk/impl/aj;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/bn$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/aj$2;,
        Lcom/chartboost/sdk/impl/aj$a;
    }
.end annotation


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ak;

.field private b:Landroid/widget/LinearLayout;

.field private c:Lcom/chartboost/sdk/impl/bg;

.field private d:Landroid/widget/TextView;

.field private e:Lcom/chartboost/sdk/impl/ae;

.field private f:Lcom/chartboost/sdk/impl/aj$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V
    .locals 1

    .prologue
    .line 43
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 44
    iput-object p2, p0, Lcom/chartboost/sdk/impl/aj;->e:Lcom/chartboost/sdk/impl/ae;

    .line 45
    sget-object v0, Lcom/chartboost/sdk/impl/aj$a;->b:Lcom/chartboost/sdk/impl/aj$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/aj;->f:Lcom/chartboost/sdk/impl/aj$a;

    .line 46
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/aj;->a(Landroid/content/Context;)V

    .line 47
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/aj;)Lcom/chartboost/sdk/impl/ae;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->e:Lcom/chartboost/sdk/impl/ae;

    return-object v0
.end method

.method private a(Landroid/content/Context;)V
    .locals 6

    .prologue
    const/16 v5, 0x11

    const/4 v4, -0x1

    .line 84
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 85
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 86
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 88
    invoke-virtual {p0, v5}, Lcom/chartboost/sdk/impl/aj;->setGravity(I)V

    .line 90
    new-instance v2, Lcom/chartboost/sdk/impl/ak;

    invoke-direct {v2, v0}, Lcom/chartboost/sdk/impl/ak;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    .line 91
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v2, v4}, Lcom/chartboost/sdk/impl/ak;->a(I)V

    .line 92
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    const v3, -0x33000001    # -1.3421772E8f

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/ak;->setBackgroundColor(I)V

    .line 93
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Lcom/chartboost/sdk/impl/aj;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/aj;->b:Landroid/widget/LinearLayout;

    .line 96
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->b:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 99
    const/16 v2, 0x24

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v2

    .line 100
    new-instance v3, Lcom/chartboost/sdk/impl/bg;

    invoke-direct {v3, v0}, Lcom/chartboost/sdk/impl/bg;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/aj;->c:Lcom/chartboost/sdk/impl/bg;

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->c:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0, v1, v1, v1, v1}, Lcom/chartboost/sdk/impl/bg;->setPadding(IIII)V

    .line 102
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 103
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->c:Lcom/chartboost/sdk/impl/bg;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/bg;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 105
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    .line 106
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    div-int/lit8 v3, v1, 0x2

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 107
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    const v2, -0xe8eaeb

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 108
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    const/4 v2, 0x2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 109
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 110
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 112
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->b:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->c:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->b:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->b:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/aj;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->a()V

    .line 117
    return-void
.end method

.method private a(ZJ)V
    .locals 8

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 144
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->e:Lcom/chartboost/sdk/impl/ae;

    iput-boolean p1, v0, Lcom/chartboost/sdk/impl/ae;->y:Z

    .line 145
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getVisibility()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_2

    .line 181
    :cond_1
    :goto_0
    return-void

    .line 148
    :cond_2
    new-instance v5, Lcom/chartboost/sdk/impl/aj$1;

    invoke-direct {v5, p0, p1}, Lcom/chartboost/sdk/impl/aj$1;-><init>(Lcom/chartboost/sdk/impl/aj;Z)V

    .line 157
    if-eqz p1, :cond_3

    .line 158
    invoke-virtual {p0, v3}, Lcom/chartboost/sdk/impl/aj;->setVisibility(I)V

    .line 160
    :cond_3
    const/16 v0, 0x30

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/chartboost/sdk/Libraries/CBUtility;->b(ILandroid/content/Context;)F

    move-result v0

    .line 161
    const/4 v2, 0x0

    .line 162
    sget-object v4, Lcom/chartboost/sdk/impl/aj$2;->a:[I

    iget-object v6, p0, Lcom/chartboost/sdk/impl/aj;->f:Lcom/chartboost/sdk/impl/aj$a;

    invoke-virtual {v6}, Lcom/chartboost/sdk/impl/aj$a;->ordinal()I

    move-result v6

    aget v4, v4, v6

    packed-switch v4, :pswitch_data_0

    move-object v0, v2

    .line 176
    :goto_1
    invoke-virtual {v0, p2, p3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 177
    if-eqz p1, :cond_c

    move v1, v3

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 178
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/aj;->startAnimation(Landroid/view/animation/Animation;)V

    .line 179
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->g:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    sget-object v0, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    invoke-virtual {v0, v5, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 164
    :pswitch_0
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    if-eqz p1, :cond_4

    neg-float v4, v0

    :goto_3
    if-eqz p1, :cond_5

    move v0, v1

    :goto_4
    invoke-direct {v2, v1, v1, v4, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    move-object v0, v2

    .line 165
    goto :goto_1

    :cond_4
    move v4, v1

    .line 164
    goto :goto_3

    :cond_5
    neg-float v0, v0

    goto :goto_4

    .line 167
    :pswitch_1
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    if-eqz p1, :cond_7

    move v4, v0

    :goto_5
    if-eqz p1, :cond_6

    move v0, v1

    :cond_6
    invoke-direct {v2, v1, v1, v4, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    move-object v0, v2

    .line 168
    goto :goto_1

    :cond_7
    move v4, v1

    .line 167
    goto :goto_5

    .line 170
    :pswitch_2
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    if-eqz p1, :cond_8

    neg-float v4, v0

    :goto_6
    if-eqz p1, :cond_9

    move v0, v1

    :goto_7
    invoke-direct {v2, v4, v0, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    move-object v0, v2

    .line 171
    goto :goto_1

    :cond_8
    move v4, v1

    .line 170
    goto :goto_6

    :cond_9
    neg-float v0, v0

    goto :goto_7

    .line 173
    :pswitch_3
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    if-eqz p1, :cond_b

    move v4, v0

    :goto_8
    if-eqz p1, :cond_a

    move v0, v1

    :cond_a
    invoke-direct {v2, v4, v0, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    move-object v0, v2

    goto :goto_1

    :cond_b
    move v4, v1

    goto :goto_8

    .line 177
    :cond_c
    const/4 v1, 0x1

    goto :goto_2

    .line 162
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method public a()V
    .locals 0

    .prologue
    .line 131
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/i;)V
    .locals 2

    .prologue
    .line 120
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->c:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/bg;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 121
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->c:Lcom/chartboost/sdk/impl/bg;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bg;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 122
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/aj$a;)V
    .locals 5

    .prologue
    const/16 v4, 0x30

    const/4 v3, -0x1

    .line 50
    if-nez p1, :cond_0

    .line 51
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "the given side cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/aj;->f:Lcom/chartboost/sdk/impl/aj$a;

    .line 53
    const/4 v0, 0x0

    .line 55
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/aj;->setClickable(Z)V

    .line 57
    sget-object v1, Lcom/chartboost/sdk/impl/aj$2;->a:[I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aj;->f:Lcom/chartboost/sdk/impl/aj$a;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/aj$a;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 80
    :goto_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/aj;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    return-void

    .line 59
    :pswitch_0
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v1

    invoke-direct {v0, v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 60
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 61
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/ak;->b(I)V

    goto :goto_0

    .line 64
    :pswitch_1
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v1

    invoke-direct {v0, v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 65
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 66
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/ak;->b(I)V

    goto :goto_0

    .line 69
    :pswitch_2
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v1

    invoke-direct {v0, v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 70
    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 71
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/ak;->b(I)V

    goto :goto_0

    .line 74
    :pswitch_3
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aj;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v1

    invoke-direct {v0, v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 75
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 76
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aj;->a:Lcom/chartboost/sdk/impl/ak;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/ak;->b(I)V

    goto :goto_0

    .line 57
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 125
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aj;->d:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    return-void
.end method

.method public a(Z)V
    .locals 2

    .prologue
    .line 140
    const-wide/16 v0, 0x1fe

    invoke-direct {p0, p1, v0, v1}, Lcom/chartboost/sdk/impl/aj;->a(ZJ)V

    .line 141
    return-void
.end method

.method public b()Landroid/view/View;
    .locals 0

    .prologue
    .line 135
    return-object p0
.end method
