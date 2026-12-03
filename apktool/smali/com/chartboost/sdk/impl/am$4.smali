.class Lcom/chartboost/sdk/impl/am$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/am;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/am;

.field private b:I


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/am;)V
    .locals 1

    .prologue
    .line 301
    iput-object p1, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 302
    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/am$4;->b:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 305
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->f(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/al;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 306
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->f(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/al;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/al;->getCurrentPosition()I

    move-result v0

    .line 307
    if-lez v0, :cond_0

    .line 308
    iget-object v1, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/am;->a(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ae;

    move-result-object v1

    iput v0, v1, Lcom/chartboost/sdk/impl/ae;->x:I

    .line 310
    :cond_0
    int-to-float v1, v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/am;->f(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/al;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/al;->getDuration()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 311
    iget-object v2, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/am;->c(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ah;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/impl/ah;->a(F)V

    .line 312
    div-int/lit16 v0, v0, 0x3e8

    .line 314
    iget v1, p0, Lcom/chartboost/sdk/impl/am$4;->b:I

    if-eq v1, v0, :cond_1

    .line 315
    iput v0, p0, Lcom/chartboost/sdk/impl/am$4;->b:I

    .line 316
    div-int/lit8 v1, v0, 0x3c

    .line 317
    rem-int/lit8 v0, v0, 0x3c

    .line 318
    iget-object v2, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/am;->g(Lcom/chartboost/sdk/impl/am;)Landroid/widget/TextView;

    move-result-object v2

    const-string v3, "%02d:%02d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->a(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae$a;->f()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->a(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    .line 324
    iget-object v0, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/am;->a(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/am;->a(Lcom/chartboost/sdk/impl/am;)Lcom/chartboost/sdk/impl/ae;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v1

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v6, v1}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;)V

    .line 327
    :cond_2
    invoke-static {}, Lcom/chartboost/sdk/impl/am;->k()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/am;->h(Lcom/chartboost/sdk/impl/am;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 328
    invoke-static {}, Lcom/chartboost/sdk/impl/am;->k()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am$4;->a:Lcom/chartboost/sdk/impl/am;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/am;->h(Lcom/chartboost/sdk/impl/am;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 329
    return-void
.end method
