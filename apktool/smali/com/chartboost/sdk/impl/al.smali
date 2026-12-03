.class public Lcom/chartboost/sdk/impl/al;
.super Landroid/widget/VideoView;
.source "SourceFile"


# instance fields
.field private a:I

.field private b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 13
    invoke-direct {p0, p1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    .line 10
    iput v0, p0, Lcom/chartboost/sdk/impl/al;->a:I

    iput v0, p0, Lcom/chartboost/sdk/impl/al;->b:I

    .line 14
    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaPlayer;)V
    .locals 1

    .prologue
    .line 36
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    iput v0, p0, Lcom/chartboost/sdk/impl/al;->a:I

    .line 37
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    iput v0, p0, Lcom/chartboost/sdk/impl/al;->b:I

    .line 38
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    const/4 v0, 0x0

    .line 22
    invoke-static {v0, p1}, Lcom/chartboost/sdk/impl/al;->getDefaultSize(II)I

    move-result v2

    .line 23
    invoke-static {v0, p2}, Lcom/chartboost/sdk/impl/al;->getDefaultSize(II)I

    move-result v1

    .line 25
    iget v0, p0, Lcom/chartboost/sdk/impl/al;->a:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/chartboost/sdk/impl/al;->b:I

    if-lez v0, :cond_0

    .line 26
    iget v0, p0, Lcom/chartboost/sdk/impl/al;->b:I

    int-to-float v0, v0

    iget v3, p0, Lcom/chartboost/sdk/impl/al;->a:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    int-to-float v3, v2

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 27
    iget v3, p0, Lcom/chartboost/sdk/impl/al;->a:I

    int-to-float v3, v3

    iget v4, p0, Lcom/chartboost/sdk/impl/al;->b:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    int-to-float v1, v1

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 32
    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/chartboost/sdk/impl/al;->setMeasuredDimension(II)V

    .line 33
    return-void

    :cond_0
    move v0, v1

    move v1, v2

    goto :goto_0
.end method
