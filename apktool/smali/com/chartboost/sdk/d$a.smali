.class public abstract Lcom/chartboost/sdk/d$a;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/bn$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "a"
.end annotation


# instance fields
.field protected a:Z

.field final synthetic b:Lcom/chartboost/sdk/d;

.field private c:Z


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/d;Landroid/content/Context;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 41
    iput-object p1, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    .line 42
    invoke-direct {p0, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 38
    iput-boolean v0, p0, Lcom/chartboost/sdk/d$a;->a:Z

    .line 39
    iput-boolean v0, p0, Lcom/chartboost/sdk/d$a;->c:Z

    .line 43
    invoke-static {p1, p0}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/d;Lcom/chartboost/sdk/d$a;)Lcom/chartboost/sdk/d$a;

    .line 44
    invoke-static {p1, v0}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/d;Z)Z

    .line 46
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/d$a;->setFocusableInTouchMode(Z)V

    .line 47
    invoke-virtual {p0}, Lcom/chartboost/sdk/d$a;->requestFocus()Z

    .line 48
    return-void
.end method

.method private b(II)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 64
    .line 65
    iget-boolean v2, p0, Lcom/chartboost/sdk/d$a;->c:Z

    if-eqz v2, :cond_0

    .line 80
    :goto_0
    return v1

    .line 67
    :cond_0
    iput-boolean v0, p0, Lcom/chartboost/sdk/d$a;->c:Z

    .line 69
    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v2

    .line 70
    iget-object v3, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    iget-boolean v3, v3, Lcom/chartboost/sdk/d;->h:Z

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 71
    iget-object v3, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    iput-object v2, v3, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 74
    :cond_1
    :goto_1
    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/d$a;->a(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    :goto_2
    iput-boolean v1, p0, Lcom/chartboost/sdk/d$a;->c:Z

    move v1, v0

    .line 80
    goto :goto_0

    .line 72
    :cond_2
    :try_start_1
    iget-object v3, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    iget-boolean v3, v3, Lcom/chartboost/sdk/d;->i:Z

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isLandscape()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 73
    iget-object v3, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    iput-object v2, v3, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 76
    :catch_0
    move-exception v0

    .line 77
    const-string v2, "CBViewProtocol"

    const-string v3, "Exception raised while layouting Subviews"

    invoke-static {v2, v3, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    goto :goto_2
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 87
    invoke-virtual {p0}, Lcom/chartboost/sdk/d$a;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/d$a;->a(Landroid/app/Activity;)Z

    .line 88
    return-void
.end method

.method protected abstract a(II)V
.end method

.method public a(Landroid/app/Activity;)Z
    .locals 4

    .prologue
    .line 103
    :try_start_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/d$a;->getWidth()I

    move-result v1

    .line 104
    invoke-virtual {p0}, Lcom/chartboost/sdk/d$a;->getHeight()I

    move-result v0

    .line 105
    if-eqz v1, :cond_0

    if-nez v0, :cond_2

    .line 106
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 107
    if-nez v0, :cond_1

    .line 108
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 109
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 110
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 115
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    if-nez v0, :cond_4

    .line 116
    :cond_3
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 117
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 118
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 119
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 122
    :cond_4
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v2

    .line 123
    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 129
    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/chartboost/sdk/d$a;->b(II)Z

    move-result v0

    return v0

    .line 112
    :catch_0
    move-exception v0

    .line 113
    const/4 v0, 0x0

    move v1, v0

    goto :goto_0

    :cond_5
    move v3, v0

    move v0, v1

    move v1, v3

    goto :goto_1
.end method

.method public b()Landroid/view/View;
    .locals 0

    .prologue
    .line 92
    return-object p0
.end method

.method public c()V
    .locals 0

    .prologue
    .line 97
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .prologue
    .line 134
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 135
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    iget-object v0, v0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 136
    sget-object v2, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    iget-object v0, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    iget-object v0, v0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 135
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/d$a;->b:Lcom/chartboost/sdk/d;

    iget-object v0, v0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 138
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 52
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    .line 53
    iget-boolean v0, p0, Lcom/chartboost/sdk/d$a;->a:Z

    if-eqz v0, :cond_0

    .line 61
    :goto_0
    return-void

    .line 56
    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v0

    .line 57
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 58
    invoke-direct {p0, p2, p1}, Lcom/chartboost/sdk/d$a;->b(II)Z

    goto :goto_0

    .line 60
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/d$a;->b(II)Z

    goto :goto_0
.end method
