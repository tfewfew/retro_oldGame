.class public abstract Lcom/chartboost/sdk/d;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/d$b;,
        Lcom/chartboost/sdk/d$a;
    }
.end annotation


# static fields
.field public static a:Landroid/os/Handler;


# instance fields
.field protected b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/d$b;",
            ">;"
        }
    .end annotation
.end field

.field protected c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/d$b;",
            ">;"
        }
    .end annotation
.end field

.field protected d:Lcom/chartboost/sdk/Libraries/e$a;

.field protected e:Lcom/chartboost/sdk/Model/a;

.field protected f:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field protected h:Z

.field protected i:Z

.field private j:Z

.field private k:Lcom/chartboost/sdk/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/d;->b:Ljava/util/List;

    .line 155
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/d;->c:Ljava/util/List;

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    .line 164
    iput-boolean v1, p0, Lcom/chartboost/sdk/d;->h:Z

    iput-boolean v1, p0, Lcom/chartboost/sdk/d;->i:Z

    .line 167
    iput-object p1, p0, Lcom/chartboost/sdk/d;->e:Lcom/chartboost/sdk/Model/a;

    .line 168
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    .line 169
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 170
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/d;->j:Z

    .line 171
    return-void
.end method

.method public static a(Ljava/lang/String;)I
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 342
    if-eqz p0, :cond_2

    .line 345
    :try_start_0
    const-string v1, "#"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    .line 346
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v1, 0x9

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 347
    const-string v1, "#"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, v0

    .line 348
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_0

    .line 349
    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 350
    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 348
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 352
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 354
    :cond_1
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 359
    :cond_2
    :goto_1
    return v0

    .line 355
    :catch_0
    move-exception v1

    .line 356
    const-string v2, "CBViewProtocol"

    const-string v3, "error parsing color"

    invoke-static {v2, v3, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1
.end method

.method static synthetic a(Lcom/chartboost/sdk/d;Lcom/chartboost/sdk/d$a;)Lcom/chartboost/sdk/d$a;
    .locals 0

    .prologue
    .line 24
    iput-object p1, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    return-object p1
.end method

.method static synthetic a(Lcom/chartboost/sdk/d;Z)Z
    .locals 0

    .prologue
    .line 24
    iput-boolean p1, p0, Lcom/chartboost/sdk/d;->j:Z

    return p1
.end method


# virtual methods
.method public a()Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 1

    .prologue
    .line 174
    iget-object v0, p0, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    return-object v0
.end method

.method protected abstract a(Landroid/content/Context;)Lcom/chartboost/sdk/d$a;
.end method

.method protected a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 1

    .prologue
    .line 284
    iget-object v0, p0, Lcom/chartboost/sdk/d;->e:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 285
    return-void
.end method

.method public a(Lcom/chartboost/sdk/d$b;)V
    .locals 1

    .prologue
    .line 194
    invoke-interface {p1}, Lcom/chartboost/sdk/d$b;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lcom/chartboost/sdk/d;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/d;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 197
    iget-object v0, p0, Lcom/chartboost/sdk/d;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 198
    invoke-virtual {p0}, Lcom/chartboost/sdk/d;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 203
    :cond_1
    :goto_0
    return-void

    .line 201
    :cond_2
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_0
.end method

.method protected a(Ljava/lang/Runnable;J)V
    .locals 2

    .prologue
    .line 336
    iget-object v0, p0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 337
    sget-object v0, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 338
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 1

    .prologue
    .line 302
    iget-object v0, p0, Lcom/chartboost/sdk/d;->e:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/Model/a;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    .line 303
    return-void
.end method

.method public a(ZLandroid/view/View;)V
    .locals 1

    .prologue
    .line 307
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/chartboost/sdk/d;->a(ZLandroid/view/View;Z)V

    .line 308
    return-void
.end method

.method public a(ZLandroid/view/View;Z)V
    .locals 4

    .prologue
    const-wide/16 v2, 0x1fe

    const/16 v0, 0x8

    .line 312
    if-eqz p1, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    if-nez p1, :cond_2

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-ne v1, v0, :cond_2

    .line 332
    :cond_1
    :goto_0
    return-void

    .line 315
    :cond_2
    if-nez p3, :cond_4

    .line 316
    if-eqz p1, :cond_3

    const/4 v0, 0x0

    :cond_3
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 317
    invoke-virtual {p2, p1}, Landroid/view/View;->setClickable(Z)V

    goto :goto_0

    .line 320
    :cond_4
    new-instance v0, Lcom/chartboost/sdk/d$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/chartboost/sdk/d$1;-><init>(Lcom/chartboost/sdk/d;ZLandroid/view/View;)V

    .line 329
    invoke-static {p1, p2, v2, v3}, Lcom/chartboost/sdk/impl/be;->a(ZLandroid/view/View;J)V

    .line 330
    iget-object v1, p0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    sget-object v1, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 1

    .prologue
    .line 179
    const-string v0, "assets"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/d;->d:Lcom/chartboost/sdk/Libraries/e$a;

    .line 180
    iget-object v0, p0, Lcom/chartboost/sdk/d;->d:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 182
    const/4 v0, 0x0

    .line 184
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public b(Lcom/chartboost/sdk/d$b;)V
    .locals 1

    .prologue
    .line 278
    iget-object v0, p0, Lcom/chartboost/sdk/d;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    iget-object v0, p0, Lcom/chartboost/sdk/d;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 280
    return-void
.end method

.method public b()Z
    .locals 1

    .prologue
    .line 208
    iget-object v0, p0, Lcom/chartboost/sdk/d;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 209
    const/4 v0, 0x0

    .line 212
    :goto_0
    return v0

    .line 211
    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/d;->i()V

    .line 212
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public c()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 220
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->c()Landroid/app/Activity;

    move-result-object v1

    .line 221
    if-nez v1, :cond_1

    .line 222
    iput-object v0, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    .line 224
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_HOST_ACTIVITY:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    .line 241
    :cond_0
    :goto_0
    return-object v0

    .line 227
    :cond_1
    iget-boolean v2, p0, Lcom/chartboost/sdk/d;->i:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lcom/chartboost/sdk/d;->h:Z

    if-nez v2, :cond_2

    .line 228
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->WRONG_ORIENTATION:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    goto :goto_0

    .line 230
    :cond_2
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v2

    iput-object v2, p0, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 231
    iget-object v2, p0, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isLandscape()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lcom/chartboost/sdk/d;->i:Z

    if-eqz v2, :cond_4

    :cond_3
    iget-object v2, p0, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-boolean v2, p0, Lcom/chartboost/sdk/d;->h:Z

    if-nez v2, :cond_5

    .line 233
    :cond_4
    iget-object v2, p0, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v2

    iput-object v2, p0, Lcom/chartboost/sdk/d;->f:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 235
    :cond_5
    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/d;->a(Landroid/content/Context;)Lcom/chartboost/sdk/d$a;

    move-result-object v2

    iput-object v2, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    .line 237
    iget-object v2, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/d$a;->a(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 240
    iput-object v0, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    .line 241
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    goto :goto_0
.end method

.method public d()V
    .locals 3

    .prologue
    .line 251
    invoke-virtual {p0}, Lcom/chartboost/sdk/d;->f()V

    .line 253
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 254
    sget-object v2, Lcom/chartboost/sdk/d;->a:Landroid/os/Handler;

    iget-object v0, p0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 253
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 255
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/d;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 256
    return-void
.end method

.method public e()Lcom/chartboost/sdk/d$a;
    .locals 1

    .prologue
    .line 260
    iget-object v0, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    return-object v0
.end method

.method public f()V
    .locals 1

    .prologue
    .line 265
    iget-object v0, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d$a;->c()V

    .line 268
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/d;->k:Lcom/chartboost/sdk/d$a;

    .line 269
    return-void
.end method

.method public g()Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    .prologue
    .line 273
    iget-object v0, p0, Lcom/chartboost/sdk/d;->d:Lcom/chartboost/sdk/Libraries/e$a;

    return-object v0
.end method

.method protected h()V
    .locals 1

    .prologue
    .line 289
    iget-boolean v0, p0, Lcom/chartboost/sdk/d;->j:Z

    if-eqz v0, :cond_0

    .line 293
    :goto_0
    return-void

    .line 291
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/d;->j:Z

    .line 292
    iget-object v0, p0, Lcom/chartboost/sdk/d;->e:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->a()V

    goto :goto_0
.end method

.method protected i()V
    .locals 1

    .prologue
    .line 297
    iget-object v0, p0, Lcom/chartboost/sdk/d;->e:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->b()V

    .line 298
    return-void
.end method

.method public j()Z
    .locals 1

    .prologue
    .line 364
    const/4 v0, 0x0

    return v0
.end method

.method public k()V
    .locals 0

    .prologue
    .line 369
    return-void
.end method

.method public l()V
    .locals 0

    .prologue
    .line 374
    return-void
.end method
