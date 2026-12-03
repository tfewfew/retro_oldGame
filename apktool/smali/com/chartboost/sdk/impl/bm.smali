.class public final Lcom/chartboost/sdk/impl/bm;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/bn$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bm$1;
    }
.end annotation


# instance fields
.field private a:Landroid/widget/TextView;

.field private b:Lcom/chartboost/sdk/impl/bp;

.field private c:Lcom/chartboost/sdk/impl/bo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 25
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bm;->a(Landroid/content/Context;)V

    .line 26
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .locals 4

    .prologue
    const/16 v3, 0x11

    .line 34
    invoke-virtual {p0, v3}, Lcom/chartboost/sdk/impl/bm;->setGravity(I)V

    .line 36
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bm;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bm;->a:Landroid/widget/TextView;

    .line 37
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->a:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->a:Landroid/widget/TextView;

    const/4 v1, 0x2

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 39
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->a:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 40
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->a:Landroid/widget/TextView;

    const-string v1, "Loading..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 43
    new-instance v0, Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bm;->a:Landroid/widget/TextView;

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/bp;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bm;->b:Lcom/chartboost/sdk/impl/bp;

    .line 45
    new-instance v0, Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bm;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/bo;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bm;->c:Lcom/chartboost/sdk/impl/bo;

    .line 46
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->b:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;)V

    .line 47
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->c:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;)V

    .line 48
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bm;->a()V

    .line 49
    return-void
.end method


# virtual methods
.method public a()V
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v7, -0x2

    const/high16 v6, 0x42000000    # 32.0f

    const/4 v5, 0x0

    const/4 v4, -0x1

    .line 53
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->b:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bm;->removeView(Landroid/view/View;)V

    .line 54
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->c:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bm;->removeView(Landroid/view/View;)V

    .line 56
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bm;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 57
    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 58
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v2

    .line 60
    sget-object v3, Lcom/chartboost/sdk/impl/bm$1;->a:[I

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v2

    aget v2, v3, v2

    packed-switch v2, :pswitch_data_0

    .line 96
    invoke-virtual {p0, v8}, Lcom/chartboost/sdk/impl/bm;->setOrientation(I)V

    .line 97
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 99
    invoke-virtual {v2, v1, v1, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 100
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bm;->b:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v3, v2}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v2, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 103
    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 104
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->c:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    :goto_0
    return-void

    .line 62
    :pswitch_0
    invoke-virtual {p0, v5}, Lcom/chartboost/sdk/impl/bm;->setOrientation(I)V

    .line 63
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v2, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 65
    invoke-virtual {v2, v1, v1, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 66
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->c:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 69
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 70
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bm;->b:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v1, v0}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 73
    :pswitch_1
    invoke-virtual {p0, v8}, Lcom/chartboost/sdk/impl/bm;->setOrientation(I)V

    .line 74
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v2, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 76
    invoke-virtual {v2, v1, v1, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 77
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->c:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 80
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 81
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bm;->b:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v1, v0}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 84
    :pswitch_2
    invoke-virtual {p0, v5}, Lcom/chartboost/sdk/impl/bm;->setOrientation(I)V

    .line 85
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 87
    invoke-virtual {v2, v1, v1, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 88
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bm;->b:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v3, v2}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v2, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 92
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bm;->c:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/bm;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 60
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public b()Landroid/view/View;
    .locals 0

    .prologue
    .line 111
    return-object p0
.end method
