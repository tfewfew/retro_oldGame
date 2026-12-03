.class public Lcom/chartboost/sdk/impl/ae$a;
.super Lcom/chartboost/sdk/impl/ad$a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ae;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic e:Lcom/chartboost/sdk/impl/ae;

.field private j:Lcom/chartboost/sdk/impl/bh;

.field private k:Lcom/chartboost/sdk/impl/am;

.field private l:Lcom/chartboost/sdk/impl/ai;

.field private m:Lcom/chartboost/sdk/impl/ag;

.field private n:Lcom/chartboost/sdk/impl/aj;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/ae;Landroid/content/Context;)V
    .locals 4

    .prologue
    const/16 v2, 0x8

    .line 78
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    .line 79
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/ad$a;-><init>(Lcom/chartboost/sdk/impl/ad;Landroid/content/Context;)V

    .line 81
    new-instance v0, Lcom/chartboost/sdk/impl/ai;

    invoke-direct {v0, p2, p1}, Lcom/chartboost/sdk/impl/ai;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    .line 82
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ai;->setVisibility(I)V

    .line 83
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 85
    new-instance v0, Lcom/chartboost/sdk/impl/am;

    invoke-direct {v0, p2, p1}, Lcom/chartboost/sdk/impl/am;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    .line 86
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/am;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 89
    new-instance v0, Lcom/chartboost/sdk/impl/ag;

    invoke-direct {v0, p2, p1}, Lcom/chartboost/sdk/impl/ag;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    .line 90
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ag;->setVisibility(I)V

    .line 91
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 93
    new-instance v0, Lcom/chartboost/sdk/impl/aj;

    invoke-direct {v0, p2, p1}, Lcom/chartboost/sdk/impl/aj;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    .line 94
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/aj;->setVisibility(I)V

    .line 95
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 98
    new-instance v0, Lcom/chartboost/sdk/impl/ae$a$1;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/chartboost/sdk/impl/ae$a$1;-><init>(Lcom/chartboost/sdk/impl/ae$a;Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    .line 108
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bh;->setVisibility(I)V

    .line 109
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bp;->a(Landroid/view/View;)V

    .line 112
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "progress"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "background-color"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "progress"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "border-color"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "progress"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "progress-color"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "progress"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "radius"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->d()Lcom/chartboost/sdk/impl/ah;

    move-result-object v0

    .line 117
    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "progress"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "background-color"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/d;->a(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ah;->a(I)V

    .line 118
    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "progress"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "border-color"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/d;->a(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ah;->b(I)V

    .line 119
    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "progress"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "progress-color"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/d;->a(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ah;->c(I)V

    .line 120
    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "progress"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "radius"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->j()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ah;->b(F)V

    .line 123
    :cond_0
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "video-controls-background"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 124
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "video-controls-background"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/d;->a(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/am;->a(I)V

    .line 127
    :cond_1
    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/ae;->n:Z

    if-eqz v0, :cond_2

    .line 128
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "post-video-toaster"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "post-video-toaster"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    const-string v3, "tagline"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/ag;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    :cond_2
    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/ae;->m:Z

    if-eqz v0, :cond_3

    .line 133
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "confirmation"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "text"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "confirmation"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    const-string v3, "color"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chartboost/sdk/d;->a(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/ai;->a(Ljava/lang/String;I)V

    .line 137
    :cond_3
    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/ae;->o:Z

    if-eqz v0, :cond_4

    .line 138
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "post-video-reward-toaster"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "position"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "inside-top"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/chartboost/sdk/impl/aj$a;->a:Lcom/chartboost/sdk/impl/aj$a;

    .line 140
    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/aj;->a(Lcom/chartboost/sdk/impl/aj$a;)V

    .line 141
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "post-video-reward-toaster"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "text"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/aj;->a(Ljava/lang/String;)V

    .line 142
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 143
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->w:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/aj;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 146
    :cond_4
    invoke-static {p1}, Lcom/chartboost/sdk/impl/ae;->b(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "video-click-button"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 147
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->e()V

    .line 150
    :cond_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "video-progress-timer-enabled"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->i(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/am;->c(Z)V

    .line 152
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ae;->a()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    .line 153
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v0

    .line 155
    if-eqz v0, :cond_7

    .line 156
    invoke-static {p1}, Lcom/chartboost/sdk/impl/ae;->c(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "video-landscape"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 160
    :goto_1
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->a()Lcom/chartboost/sdk/impl/bd;

    move-result-object v1

    .line 161
    const-string v2, "id"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    .line 162
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 163
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/impl/ae;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 176
    :goto_2
    return-void

    .line 138
    :cond_6
    sget-object v0, Lcom/chartboost/sdk/impl/aj$a;->b:Lcom/chartboost/sdk/impl/aj$a;

    goto :goto_0

    .line 158
    :cond_7
    invoke-static {p1}, Lcom/chartboost/sdk/impl/ae;->d(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "video-portrait"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    goto :goto_1

    .line 167
    :cond_8
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->z:Ljava/lang/String;

    if-nez v0, :cond_9

    .line 168
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/bd;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/chartboost/sdk/impl/ae;->z:Ljava/lang/String;

    .line 169
    :cond_9
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ae;->z:Ljava/lang/String;

    if-nez v0, :cond_a

    .line 170
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/ae;->b(Lcom/chartboost/sdk/impl/ae;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_2

    .line 175
    :cond_a
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    iget-object v1, p1, Lcom/chartboost/sdk/impl/ae;->z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/am;->a(Ljava/lang/String;)V

    goto :goto_2
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/ae;Landroid/content/Context;Lcom/chartboost/sdk/impl/ae$1;)V
    .locals 0

    .prologue
    .line 69
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/ae$a;-><init>(Lcom/chartboost/sdk/impl/ae;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/aj;
    .locals 1

    .prologue
    .line 69
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ae$a;Z)V
    .locals 0

    .prologue
    .line 69
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ae$a;->b(Z)V

    return-void
.end method

.method private a(Lcom/chartboost/sdk/impl/ae$b;Z)V
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 329
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iput-object p1, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    .line 330
    sget-object v0, Lcom/chartboost/sdk/impl/ae$2;->a:[I

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ae$b;->ordinal()I

    move-result v3

    aget v0, v0, v3

    packed-switch v0, :pswitch_data_0

    .line 366
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae$a;->f()Z

    move-result v0

    .line 367
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 368
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1, v0, v2, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 370
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae$a;->a()V

    .line 371
    return-void

    .line 332
    :pswitch_0
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->p()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    :goto_1
    iget-object v4, p0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v3, v0, v4, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 333
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0, v1, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 334
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v2, v1, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 335
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2, v1, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 336
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    invoke-virtual {v0, v2, v1, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 337
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 338
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 339
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/am;->setEnabled(Z)V

    goto :goto_0

    :cond_1
    move v0, v2

    .line 332
    goto :goto_1

    .line 342
    :pswitch_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 343
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0, v2, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 344
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v1, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 345
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 346
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    invoke-virtual {v0, v2, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 347
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 348
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 349
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/am;->setEnabled(Z)V

    goto/16 :goto_0

    .line 352
    :pswitch_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 353
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0, v2, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 354
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v2, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 355
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 356
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    invoke-virtual {v0, v2, v3, p2}, Lcom/chartboost/sdk/impl/ae;->a(ZLandroid/view/View;Z)V

    .line 357
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 358
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bh;->setEnabled(Z)V

    .line 359
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/am;->setEnabled(Z)V

    .line 360
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->y:Z

    if-eqz v0, :cond_0

    .line 361
    invoke-direct {p0, v2}, Lcom/chartboost/sdk/impl/ae$a;->c(Z)V

    goto/16 :goto_0

    .line 330
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private a(Z)V
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 261
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v3, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v3, :cond_1

    .line 292
    :cond_0
    :goto_0
    return-void

    .line 263
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae;->f(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->o()V

    .line 266
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->m:Z

    if-eqz v0, :cond_2

    .line 267
    const-string v0, "integrated"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->C:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    sget-object v0, Lcom/chartboost/sdk/impl/ae$b;->a:Lcom/chartboost/sdk/impl/ae$b;

    invoke-direct {p0, v0, p1}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$b;Z)V

    goto :goto_0

    .line 272
    :cond_2
    sget-object v0, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    invoke-direct {p0, v0, p1}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$b;Z)V

    .line 273
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v3, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    .line 275
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v0, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    if-gt v0, v1, :cond_4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "timer"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v3, "delay"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 276
    const-string v3, "InterstitialVideoViewProtocol"

    const-string v4, "controls starting %s, setting timer"

    new-array v5, v1, [Ljava/lang/Object;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->l:Z

    if-eqz v0, :cond_3

    const-string v0, "visible"

    :goto_1
    aput-object v0, v5, v2

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 277
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v2, v2, Lcom/chartboost/sdk/impl/ae;->l:Z

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/am;->a(Z)V

    .line 278
    const-wide v2, 0x408f400000000000L    # 1000.0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v4, "timer"

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v4, "delay"

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/e$a;->g(Ljava/lang/String;)D

    move-result-wide v4

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    .line 279
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    new-instance v4, Lcom/chartboost/sdk/impl/ae$a$2;

    invoke-direct {v4, p0}, Lcom/chartboost/sdk/impl/ae$a$2;-><init>(Lcom/chartboost/sdk/impl/ae$a;)V

    invoke-static {v0, v4, v2, v3}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/impl/ae;Ljava/lang/Runnable;J)V

    .line 288
    :goto_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ae;->C:Ljava/lang/String;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v3, v3, Lcom/chartboost/sdk/impl/ae;->k:I

    invoke-static {v0, v2, v3}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;I)V

    .line 289
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->f()V

    .line 290
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v0, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    if-gt v0, v1, :cond_0

    .line 291
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae;->g(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->d()V

    goto/16 :goto_0

    .line 276
    :cond_3
    const-string v0, "hidden"

    goto :goto_1

    .line 286
    :cond_4
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->l:Z

    if-nez v0, :cond_5

    move v0, v1

    :goto_3
    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/impl/am;->a(Z)V

    goto :goto_2

    :cond_5
    move v0, v2

    goto :goto_3
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;
    .locals 1

    .prologue
    .line 69
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ae$a;Z)V
    .locals 0

    .prologue
    .line 69
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ae$a;->a(Z)V

    return-void
.end method

.method private b(Z)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 298
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->g()V

    .line 299
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->C:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Tracking/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-eq v0, v1, :cond_1

    .line 314
    :cond_0
    :goto_0
    return-void

    .line 305
    :cond_1
    if-eqz p1, :cond_0

    .line 307
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "post-video-reward-toaster"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v0, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    if-gt v0, v2, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->n:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->u:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->v:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 309
    invoke-direct {p0, v2}, Lcom/chartboost/sdk/impl/ae$a;->c(Z)V

    .line 312
    :cond_2
    sget-object v0, Lcom/chartboost/sdk/impl/ae$b;->c:Lcom/chartboost/sdk/impl/ae$b;

    invoke-direct {p0, v0, v2}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$b;Z)V

    goto :goto_0
.end method

.method private c(Z)V
    .locals 4

    .prologue
    .line 317
    if-eqz p1, :cond_0

    .line 318
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/aj;->a(Z)V

    .line 321
    :goto_0
    sget-object v0, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    new-instance v1, Lcom/chartboost/sdk/impl/ae$a$3;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/ae$a$3;-><init>(Lcom/chartboost/sdk/impl/ae$a;)V

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 326
    return-void

    .line 320
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->n:Lcom/chartboost/sdk/impl/aj;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/aj;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 449
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad$a;->a()V

    .line 450
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai;->a()V

    .line 451
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->a()V

    .line 452
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ag;->a()V

    .line 453
    return-void
.end method

.method protected a(FF)V
    .locals 5

    .prologue
    .line 426
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->l:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-eq v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->a:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_2

    .line 433
    :cond_1
    :goto_0
    return-void

    .line 430
    :cond_2
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae$a;->h()V

    .line 431
    const-string v0, "insterstitial"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ae;->j(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    float-to-int v3, p1

    float-to-int v4, p2

    invoke-static {v0, v1, v2, v3, v4}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0
.end method

.method protected a(II)V
    .locals 12

    .prologue
    const/4 v3, -0x2

    const/4 v11, 0x0

    const/4 v6, -0x1

    const/high16 v10, 0x40000000    # 2.0f

    .line 196
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/impl/ad$a;->a(II)V

    .line 198
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->a()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    .line 199
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v1

    .line 201
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 203
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 205
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 207
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 211
    iget-object v6, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->q:Lcom/chartboost/sdk/Libraries/i;

    :goto_0
    iget-object v7, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v7, v7, Lcom/chartboost/sdk/impl/ae;->E:F

    invoke-virtual {v6, v2, v0, v7}, Lcom/chartboost/sdk/impl/ae;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V

    .line 212
    iget-object v6, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    if-eqz v1, :cond_1

    const-string v0, "replay-portrait"

    :goto_1
    invoke-virtual {v6, v0}, Lcom/chartboost/sdk/impl/ae;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v6

    .line 213
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bh;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 214
    const/16 v7, 0x28

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae$a;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/chartboost/sdk/Libraries/CBUtility;->b(ILandroid/content/Context;)F

    move-result v7

    iget v8, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v8, v8

    div-float/2addr v8, v10

    add-float/2addr v7, v8

    iget v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v8, v8

    div-float/2addr v8, v10

    add-float/2addr v7, v8

    .line 215
    iget v8, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    int-to-float v8, v8

    iget v9, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v9, v9

    div-float/2addr v9, v10

    add-float/2addr v8, v9

    iget v9, v6, Landroid/graphics/Point;->x:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    iget v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v9, v9

    div-float/2addr v9, v10

    sub-float/2addr v8, v9

    sub-float v7, v8, v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 216
    iget v8, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v6, v6, Landroid/graphics/Point;->y:I

    add-int/2addr v6, v8

    int-to-float v6, v6

    iget v8, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v8, v8

    div-float/2addr v8, v10

    add-float/2addr v6, v8

    iget v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v8, v8

    div-float/2addr v8, v10

    sub-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 217
    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int v8, p1, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    iput v7, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 218
    invoke-static {v11, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v7, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int v7, p2, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 219
    iget-object v6, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v6}, Lcom/chartboost/sdk/impl/bh;->bringToFront()V

    .line 220
    if-eqz v1, :cond_2

    .line 221
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v6, v6, Lcom/chartboost/sdk/impl/ae;->q:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v1, v6}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/Libraries/i;)V

    .line 225
    :goto_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->c:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bh;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 226
    iget-object v6, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v6}, Lcom/chartboost/sdk/impl/ae;->p()Z

    move-result v6

    if-nez v6, :cond_3

    .line 228
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v0, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 229
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput v0, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 230
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iput v0, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 231
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iput v0, v3, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 233
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v0, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 234
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput v0, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 235
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iput v0, v4, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 236
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iput v0, v4, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 238
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->f:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0, v11}, Lcom/chartboost/sdk/impl/bg;->setVisibility(I)V

    .line 249
    :goto_3
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v0, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 250
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput v0, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 251
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iput v0, v5, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 252
    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iput v0, v5, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 254
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->l:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/ai;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/impl/am;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->m:Lcom/chartboost/sdk/impl/ag;

    invoke-virtual {v0, v5}, Lcom/chartboost/sdk/impl/ag;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bh;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    return-void

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->p:Lcom/chartboost/sdk/Libraries/i;

    goto/16 :goto_0

    .line 212
    :cond_1
    const-string v0, "replay-landscape"

    goto/16 :goto_1

    .line 223
    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->j:Lcom/chartboost/sdk/impl/bh;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v6, v6, Lcom/chartboost/sdk/impl/ae;->p:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v1, v6}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/Libraries/i;)V

    goto :goto_2

    .line 241
    :cond_3
    iput v11, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 242
    iput v11, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 243
    const/16 v6, 0xb

    invoke-virtual {v0, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 244
    iget-object v6, p0, Lcom/chartboost/sdk/impl/ae$a;->g:Lcom/chartboost/sdk/impl/bh;

    invoke-virtual {v6, v0}, Lcom/chartboost/sdk/impl/bh;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->f:Lcom/chartboost/sdk/impl/bg;

    const/16 v6, 0x8

    invoke-virtual {v0, v6}, Lcom/chartboost/sdk/impl/bg;->setVisibility(I)V

    goto :goto_3
.end method

.method public c()V
    .locals 1

    .prologue
    .line 395
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->l()V

    .line 396
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad$a;->c()V

    .line 397
    return-void
.end method

.method protected d()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 180
    invoke-super {p0}, Lcom/chartboost/sdk/impl/ad$a;->d()V

    .line 181
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->a:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->m:Z

    if-nez v0, :cond_0

    .line 182
    invoke-direct {p0, v2}, Lcom/chartboost/sdk/impl/ae$a;->a(Z)V

    .line 185
    :goto_0
    return-void

    .line 184
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    invoke-direct {p0, v0, v2}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$b;Z)V

    goto :goto_0
.end method

.method public e()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 188
    invoke-direct {p0, v1}, Lcom/chartboost/sdk/impl/ae$a;->b(Z)V

    .line 190
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v0, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    if-gt v0, v1, :cond_0

    .line 191
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae;->e(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->c()V

    .line 192
    :cond_0
    return-void
.end method

.method protected f()Z
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 374
    .line 375
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v3, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v3, :cond_3

    .line 377
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v0, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    if-gt v0, v2, :cond_3

    .line 378
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae;->h(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "close-"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->a()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "portrait"

    :goto_0
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v3, "delay"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const/high16 v3, -0x40800000    # -1.0f

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(F)F

    move-result v0

    .line 380
    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_1

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 381
    :goto_1
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iput v0, v3, Lcom/chartboost/sdk/impl/ae;->B:I

    .line 382
    if-ltz v0, :cond_2

    .line 383
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/am;->c()Lcom/chartboost/sdk/impl/al;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/al;->getCurrentPosition()I

    move-result v3

    if-le v0, v3, :cond_3

    move v0, v1

    .line 390
    :goto_2
    return v0

    .line 378
    :cond_0
    const-string v0, "landscape"

    goto :goto_0

    .line 380
    :cond_1
    const/4 v0, -0x1

    goto :goto_1

    :cond_2
    move v0, v1

    .line 386
    goto :goto_2

    :cond_3
    move v0, v2

    goto :goto_2
.end method

.method protected g()V
    .locals 3

    .prologue
    .line 401
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "cancel-popup"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "cancel-popup"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "text"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "cancel-popup"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->D:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "cancel-popup"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "confirm"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 404
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->h()V

    .line 406
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v0, v0, Lcom/chartboost/sdk/impl/ae;->k:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    .line 407
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->m()V

    .line 422
    :goto_0
    return-void

    .line 412
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_1

    .line 413
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Z)V

    .line 414
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->k:Lcom/chartboost/sdk/impl/am;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/am;->i()V

    .line 416
    :cond_1
    sget-object v0, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    new-instance v1, Lcom/chartboost/sdk/impl/ae$a$4;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/ae$a$4;-><init>(Lcom/chartboost/sdk/impl/ae$a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 421
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->C:Ljava/lang/String;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget v2, v2, Lcom/chartboost/sdk/impl/ae;->B:I

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0
.end method

.method protected h()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 436
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_0

    .line 437
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Z)V

    .line 438
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-virtual {v0, v2, v2}, Lcom/chartboost/sdk/impl/ae;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    .line 439
    return-void
.end method

.method protected i()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 442
    const-string v0, "integrated"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae;->C:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->c(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 443
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chartboost/sdk/impl/ae;->m:Z

    .line 444
    invoke-direct {p0, v2}, Lcom/chartboost/sdk/impl/ae$a;->a(Z)V

    .line 445
    return-void
.end method

.method public j()V
    .locals 2

    .prologue
    .line 456
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/ae;->c(Lcom/chartboost/sdk/impl/ae;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 457
    return-void
.end method
