.class public Lcom/chartboost/sdk/impl/ae;
.super Lcom/chartboost/sdk/impl/ad;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ae$2;,
        Lcom/chartboost/sdk/impl/ae$a;,
        Lcom/chartboost/sdk/impl/ae$b;
    }
.end annotation


# instance fields
.field protected A:Ljava/lang/String;

.field protected B:I

.field private F:Z

.field private G:Z

.field private H:Z

.field protected j:Lcom/chartboost/sdk/impl/ae$b;

.field protected k:I

.field protected l:Z

.field protected m:Z

.field protected n:Z

.field protected o:Z

.field protected p:Lcom/chartboost/sdk/Libraries/i;

.field protected q:Lcom/chartboost/sdk/Libraries/i;

.field protected r:Lcom/chartboost/sdk/Libraries/i;

.field protected s:Lcom/chartboost/sdk/Libraries/i;

.field protected t:Lcom/chartboost/sdk/Libraries/i;

.field protected u:Lcom/chartboost/sdk/Libraries/i;

.field protected v:Lcom/chartboost/sdk/Libraries/i;

.field protected w:Lcom/chartboost/sdk/Libraries/i;

.field protected x:I

.field public y:Z

.field protected z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 461
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ad;-><init>(Lcom/chartboost/sdk/Model/a;)V

    .line 37
    sget-object v0, Lcom/chartboost/sdk/impl/ae$b;->a:Lcom/chartboost/sdk/impl/ae$b;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    .line 56
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->F:Z

    .line 58
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ae;->G:Z

    .line 59
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ae;->H:Z

    .line 60
    iput v1, p0, Lcom/chartboost/sdk/impl/ae;->x:I

    .line 62
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ae;->y:Z

    .line 67
    iput v1, p0, Lcom/chartboost/sdk/impl/ae;->B:I

    .line 463
    sget-object v0, Lcom/chartboost/sdk/impl/ae$b;->a:Lcom/chartboost/sdk/impl/ae$b;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    .line 465
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->p:Lcom/chartboost/sdk/Libraries/i;

    .line 466
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->q:Lcom/chartboost/sdk/Libraries/i;

    .line 467
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    .line 468
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    .line 469
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->t:Lcom/chartboost/sdk/Libraries/i;

    .line 470
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    .line 471
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->v:Lcom/chartboost/sdk/Libraries/i;

    .line 472
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae;->w:Lcom/chartboost/sdk/Libraries/i;

    .line 474
    iput v1, p0, Lcom/chartboost/sdk/impl/ae;->k:I

    .line 475
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->e:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ae;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    .prologue
    .line 27
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ae;Ljava/lang/Runnable;J)V
    .locals 0

    .prologue
    .line 27
    invoke-virtual {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/ae;->a(Ljava/lang/Runnable;J)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->d:Lcom/chartboost/sdk/Libraries/e$a;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ae;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    .prologue
    .line 27
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->d:Lcom/chartboost/sdk/Libraries/e$a;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/ae;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    .prologue
    .line 27
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->d:Lcom/chartboost/sdk/Libraries/e$a;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->e:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->e:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->e:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->d:Lcom/chartboost/sdk/Libraries/e$a;

    return-object v0
.end method

.method static synthetic i(Lcom/chartboost/sdk/impl/ae;)V
    .locals 0

    .prologue
    .line 27
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->h()V

    return-void
.end method

.method static synthetic j(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->e:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method static synthetic k(Lcom/chartboost/sdk/impl/ae;)V
    .locals 0

    .prologue
    .line 27
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->h()V

    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;)Lcom/chartboost/sdk/d$a;
    .locals 2

    .prologue
    .line 513
    new-instance v0, Lcom/chartboost/sdk/impl/ae$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/chartboost/sdk/impl/ae$a;-><init>(Lcom/chartboost/sdk/impl/ae;Landroid/content/Context;Lcom/chartboost/sdk/impl/ae$1;)V

    return-object v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 549
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/ad;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 576
    :goto_0
    return v0

    .line 552
    :cond_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "video-landscape"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "replay-landscape"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 553
    :cond_1
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->i:Z

    .line 555
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->p:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "replay-landscape"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 556
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->q:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "replay-portrait"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 557
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->t:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "video-click-button"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 558
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "post-video-reward-icon"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 559
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->v:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "post-video-button"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 560
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "video-confirmation-button"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 561
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "video-confirmation-icon"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 562
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->w:Lcom/chartboost/sdk/Libraries/i;

    const-string v2, "post-video-reward-icon"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 564
    const-string v0, "ux"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v2, "video-controls-togglable"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->i(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->l:Z

    .line 566
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "post-video-toaster"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v2, "title"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "post-video-toaster"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v2, "tagline"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 567
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ae;->n:Z

    .line 568
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "confirmation"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v2, "text"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "confirmation"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v2, "color"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 569
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ae;->m:Z

    .line 570
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "post-video-reward-toaster"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 571
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ae;->o:Z

    :cond_5
    move v0, v1

    .line 576
    goto/16 :goto_0
.end method

.method public d()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 596
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad;->d()V

    .line 597
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->p:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 598
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->q:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 599
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->t:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 600
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 601
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->v:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 602
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 603
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 604
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->w:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 605
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->p:Lcom/chartboost/sdk/Libraries/i;

    .line 606
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->q:Lcom/chartboost/sdk/Libraries/i;

    .line 607
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->t:Lcom/chartboost/sdk/Libraries/i;

    .line 608
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    .line 609
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->v:Lcom/chartboost/sdk/Libraries/i;

    .line 610
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    .line 611
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    .line 612
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ae;->w:Lcom/chartboost/sdk/Libraries/i;

    .line 613
    return-void
.end method

.method public synthetic e()Lcom/chartboost/sdk/d$a;
    .locals 1

    .prologue
    .line 27
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    return-object v0
.end method

.method protected i()V
    .locals 1

    .prologue
    .line 582
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->m:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->r:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->s:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v0

    if-nez v0, :cond_1

    .line 584
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->m:Z

    .line 587
    :cond_1
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->F:Z

    if-eqz v0, :cond_2

    .line 588
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad;->i()V

    .line 592
    :goto_0
    return-void

    .line 590
    :cond_2
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_0
.end method

.method public j()Z
    .locals 1

    .prologue
    .line 518
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae$a;->g()V

    .line 519
    const/4 v0, 0x1

    return v0
.end method

.method public k()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 524
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad;->k()V

    .line 525
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->G:Z

    if-eqz v0, :cond_0

    .line 526
    const-string v0, "InterstitialVideoViewProtocol"

    const-string v1, "Video onResume"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 527
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->c()Lcom/chartboost/sdk/impl/al;

    move-result-object v0

    iget v1, p0, Lcom/chartboost/sdk/impl/ae;->x:I

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/al;->seekTo(I)V

    .line 528
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->H:Z

    if-nez v0, :cond_0

    .line 529
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->f()V

    .line 531
    :cond_0
    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/ae;->H:Z

    .line 532
    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/ae;->G:Z

    .line 533
    return-void
.end method

.method public l()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 537
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad;->l()V

    .line 538
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ae;->G:Z

    if-nez v0, :cond_1

    .line 539
    const-string v0, "InterstitialVideoViewProtocol"

    const-string v1, "Video onPause"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 540
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->j()Z

    move-result v0

    if-nez v0, :cond_0

    .line 541
    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/ae;->H:Z

    .line 542
    :cond_0
    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/ae;->G:Z

    .line 543
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->h()V

    .line 545
    :cond_1
    return-void
.end method

.method public m()V
    .locals 4

    .prologue
    .line 480
    new-instance v0, Lcom/chartboost/sdk/impl/bi$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bi$a;-><init>()V

    .line 481
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "cancel-popup"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bi$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bi$a;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "cancel-popup"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    const-string v3, "text"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bi$a;->b(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bi$a;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "cancel-popup"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    const-string v3, "confirm"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bi$a;->d(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bi$a;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "cancel-popup"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    const-string v3, "cancel"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bi$a;->c(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bi$a;

    .line 485
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ae$a;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/chartboost/sdk/impl/ae$1;

    invoke-direct {v2, p0}, Lcom/chartboost/sdk/impl/ae$1;-><init>(Lcom/chartboost/sdk/impl/ae;)V

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/bi$a;->a(Landroid/content/Context;Lcom/chartboost/sdk/impl/bi$b;)Lcom/chartboost/sdk/impl/bi;

    .line 509
    return-void
.end method

.method public n()Z
    .locals 2

    .prologue
    .line 616
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public o()Lcom/chartboost/sdk/impl/ae$a;
    .locals 1

    .prologue
    .line 621
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad;->e()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ae$a;

    return-object v0
.end method

.method protected p()Z
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 625
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v3

    .line 626
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 627
    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    div-float v2, v4, v2

    .line 628
    const v4, 0x44188000    # 610.0f

    cmpg-float v2, v2, v4

    if-gez v2, :cond_0

    move v2, v0

    .line 629
    :goto_0
    if-eqz v3, :cond_1

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/ae;->h:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v3, Lcom/chartboost/sdk/impl/ae$b;->c:Lcom/chartboost/sdk/impl/ae$b;

    if-eq v2, v3, :cond_1

    :goto_1
    return v0

    :cond_0
    move v2, v1

    .line 628
    goto :goto_0

    :cond_1
    move v0, v1

    .line 629
    goto :goto_1
.end method
