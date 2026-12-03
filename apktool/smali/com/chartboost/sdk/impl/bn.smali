.class public final Lcom/chartboost/sdk/impl/bn;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bn$a;
    }
.end annotation


# instance fields
.field private a:Lcom/chartboost/sdk/impl/bn$a;

.field private b:Lcom/chartboost/sdk/impl/bf;

.field private c:Lcom/chartboost/sdk/impl/bf;

.field private d:Lcom/chartboost/sdk/impl/bm;

.field private e:Landroid/view/OrientationEventListener;

.field private f:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

.field private g:Lcom/chartboost/sdk/Model/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    .prologue
    const/4 v0, 0x0

    const/4 v2, -0x1

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 24
    iput-object v0, p0, Lcom/chartboost/sdk/impl/bn;->f:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    .line 27
    iput-object v0, p0, Lcom/chartboost/sdk/impl/bn;->g:Lcom/chartboost/sdk/Model/a;

    .line 31
    iput-object p2, p0, Lcom/chartboost/sdk/impl/bn;->g:Lcom/chartboost/sdk/Model/a;

    .line 32
    new-instance v0, Lcom/chartboost/sdk/impl/bf;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/bf;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bn;->b:Lcom/chartboost/sdk/impl/bf;

    .line 33
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->b:Lcom/chartboost/sdk/impl/bf;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/bn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 35
    new-instance v0, Lcom/chartboost/sdk/impl/bf;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/bf;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bn;->c:Lcom/chartboost/sdk/impl/bf;

    .line 36
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->c:Lcom/chartboost/sdk/impl/bf;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/bn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->c:Lcom/chartboost/sdk/impl/bf;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bf;->setVisibility(I)V

    .line 40
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v1

    sget-object v2, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq v1, v2, :cond_0

    .line 42
    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bn;->f:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    .line 47
    new-instance v1, Lcom/chartboost/sdk/impl/bn$1;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2, v0}, Lcom/chartboost/sdk/impl/bn$1;-><init>(Lcom/chartboost/sdk/impl/bn;Landroid/content/Context;ILcom/chartboost/sdk/CBPreferences;)V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bn;->e:Landroid/view/OrientationEventListener;

    .line 59
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->e:Landroid/view/OrientationEventListener;

    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->enable()V

    .line 61
    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->f:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bn;Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;)Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;
    .locals 0

    .prologue
    .line 15
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bn;->f:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    return-object p1
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/impl/bn$a;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->a:Lcom/chartboost/sdk/impl/bn$a;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/bn;)Lcom/chartboost/sdk/impl/bm;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 64
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->a:Lcom/chartboost/sdk/impl/bn$a;

    if-nez v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->g:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->i()Lcom/chartboost/sdk/impl/bn$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bn;->a:Lcom/chartboost/sdk/impl/bn$a;

    .line 66
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->a:Lcom/chartboost/sdk/impl/bn$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bn$a;->b()Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/bn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->a:Lcom/chartboost/sdk/impl/bn$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bn$a;->a()V

    .line 70
    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bn;->c()V

    .line 71
    return-void
.end method

.method public b()V
    .locals 6

    .prologue
    const/4 v5, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 74
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->g:Lcom/chartboost/sdk/Model/a;

    iget-boolean v0, v0, Lcom/chartboost/sdk/Model/a;->k:Z

    if-nez v0, :cond_1

    move v0, v1

    .line 75
    :goto_0
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->g:Lcom/chartboost/sdk/Model/a;

    iput-boolean v1, v3, Lcom/chartboost/sdk/Model/a;->k:Z

    .line 76
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    if-nez v3, :cond_2

    .line 77
    new-instance v3, Lcom/chartboost/sdk/impl/bm;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bn;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/chartboost/sdk/impl/bm;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    .line 78
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/impl/bm;->setVisibility(I)V

    .line 79
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v4}, Lcom/chartboost/sdk/impl/bn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    :goto_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bn;->g()Z

    move-result v3

    if-nez v3, :cond_0

    .line 91
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/impl/bm;->setVisibility(I)V

    .line 92
    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bn;->e()Lcom/chartboost/sdk/impl/bf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bf;->a()V

    .line 94
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    invoke-static {v1, v0}, Lcom/chartboost/sdk/impl/be;->a(ZLandroid/view/View;)V

    .line 97
    :cond_0
    return-void

    :cond_1
    move v0, v2

    .line 74
    goto :goto_0

    .line 82
    :cond_2
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->c:Lcom/chartboost/sdk/impl/bf;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/bf;->bringToFront()V

    .line 83
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->c:Lcom/chartboost/sdk/impl/bf;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/impl/bf;->setVisibility(I)V

    .line 84
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->c:Lcom/chartboost/sdk/impl/bf;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/bf;->a()V

    .line 85
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->b:Lcom/chartboost/sdk/impl/bf;

    invoke-static {v2, v3}, Lcom/chartboost/sdk/impl/be;->a(ZLandroid/view/View;)V

    .line 86
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/bm;->bringToFront()V

    .line 87
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/bm;->a()V

    goto :goto_1
.end method

.method public c()V
    .locals 2

    .prologue
    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bm;->clearAnimation()V

    .line 102
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bm;->setVisibility(I)V

    .line 104
    :cond_0
    return-void
.end method

.method public d()V
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->e:Landroid/view/OrientationEventListener;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->e:Landroid/view/OrientationEventListener;

    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->disable()V

    .line 109
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bn;->e:Landroid/view/OrientationEventListener;

    .line 111
    :cond_0
    return-void
.end method

.method public e()Lcom/chartboost/sdk/impl/bf;
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->b:Lcom/chartboost/sdk/impl/bf;

    return-object v0
.end method

.method public f()Landroid/view/View;
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->a:Lcom/chartboost/sdk/impl/bn$a;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->a:Lcom/chartboost/sdk/impl/bn$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bn$a;->b()Landroid/view/View;

    move-result-object v0

    goto :goto_0
.end method

.method public g()Z
    .locals 1

    .prologue
    .line 131
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->d:Lcom/chartboost/sdk/impl/bm;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bm;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public h()Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 135
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bn;->g:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 114
    const/4 v0, 0x1

    return v0
.end method
