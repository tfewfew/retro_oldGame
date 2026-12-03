.class Lcom/chartboost/sdk/impl/bh$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bh;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bh;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bh;)V
    .locals 0

    .prologue
    .line 30
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Z)V
    .locals 3

    .prologue
    const/high16 v2, 0x77000000

    .line 64
    if-eqz p1, :cond_3

    .line 65
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->b(Lcom/chartboost/sdk/impl/bh;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 66
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 67
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 70
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->invalidate()V

    .line 71
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;Z)Z

    .line 83
    :cond_1
    :goto_1
    return-void

    .line 68
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_0

    .line 74
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->b(Lcom/chartboost/sdk/impl/bh;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 75
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 76
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    .line 79
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->invalidate()V

    .line 80
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;Z)Z

    goto :goto_1

    .line 77
    :cond_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 78
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    goto :goto_2
.end method

.method private a(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    .line 56
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;)Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 57
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;)Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;)Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 59
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;)Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 60
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/bh$1;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 34
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 51
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0

    .line 36
    :pswitch_0
    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/bh$1;->a(Z)V

    goto :goto_1

    .line 39
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/bh$1;->a(Z)V

    goto :goto_0

    .line 42
    :pswitch_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bh;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bh;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 43
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh$1;->a:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/impl/bh;->a(Landroid/view/MotionEvent;)V

    .line 44
    :cond_0
    invoke-direct {p0, v2}, Lcom/chartboost/sdk/impl/bh$1;->a(Z)V

    goto :goto_0

    .line 48
    :pswitch_3
    invoke-direct {p0, v2}, Lcom/chartboost/sdk/impl/bh$1;->a(Z)V

    goto :goto_0

    .line 34
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method
