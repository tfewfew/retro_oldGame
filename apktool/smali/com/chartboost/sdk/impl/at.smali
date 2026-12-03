.class public Lcom/chartboost/sdk/impl/at;
.super Lcom/chartboost/sdk/d;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/at$1;,
        Lcom/chartboost/sdk/impl/at$a;,
        Lcom/chartboost/sdk/impl/at$b;
    }
.end annotation


# instance fields
.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/Libraries/e$a;",
            ">;"
        }
    .end annotation
.end field

.field private k:Lcom/chartboost/sdk/Libraries/i;

.field private l:Lcom/chartboost/sdk/Libraries/i;

.field private m:Lcom/chartboost/sdk/Libraries/i;

.field private n:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/chartboost/sdk/Libraries/i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 342
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/d;-><init>(Lcom/chartboost/sdk/Model/a;)V

    .line 343
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at;->j:Ljava/util/List;

    .line 345
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at;->l:Lcom/chartboost/sdk/Libraries/i;

    .line 346
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at;->m:Lcom/chartboost/sdk/Libraries/i;

    .line 347
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at;->k:Lcom/chartboost/sdk/Libraries/i;

    .line 348
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/at;)V
    .locals 0

    .prologue
    .line 41
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at;->h()V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->m:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->l:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->k:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/at;)Ljava/util/List;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->j:Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method protected a(Landroid/content/Context;)Lcom/chartboost/sdk/d$a;
    .locals 2

    .prologue
    .line 352
    new-instance v0, Lcom/chartboost/sdk/impl/at$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/chartboost/sdk/impl/at$a;-><init>(Lcom/chartboost/sdk/impl/at;Landroid/content/Context;Lcom/chartboost/sdk/impl/at$1;)V

    return-object v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 12

    .prologue
    const/4 v11, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 357
    invoke-super {p0, p1}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 403
    :goto_0
    return v1

    .line 360
    :cond_0
    const-string v0, "cells"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v3

    .line 361
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 362
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/at;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_0

    .line 368
    :cond_1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at;->n:Ljava/util/Map;

    move v0, v1

    .line 371
    :goto_1
    invoke-virtual {v3}, Lcom/chartboost/sdk/Libraries/e$a;->n()I

    move-result v4

    if-ge v0, v4, :cond_5

    .line 372
    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/Libraries/e$a;->c(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v4

    .line 374
    iget-object v5, p0, Lcom/chartboost/sdk/impl/at;->j:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    const-string v5, "type"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v5

    .line 377
    const-string v6, "regular"

    invoke-virtual {v5, v6}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 378
    const-string v5, "assets"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v4

    .line 379
    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 380
    new-instance v5, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v5, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    .line 381
    iget-object v6, p0, Lcom/chartboost/sdk/impl/at;->n:Ljava/util/Map;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    const-string v6, "icon"

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v5, v4, v6, v7}, Lcom/chartboost/sdk/Libraries/i;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 371
    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 384
    :cond_3
    const-string v6, "featured"

    invoke-virtual {v5, v6}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 385
    const-string v5, "assets"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v4

    .line 386
    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 387
    new-instance v5, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v5, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    .line 388
    iget-object v6, p0, Lcom/chartboost/sdk/impl/at;->n:Ljava/util/Map;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%d-%s"

    new-array v9, v11, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v1

    const-string v10, "portrait"

    aput-object v10, v9, v2

    invoke-static {v7, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    const-string v6, "portrait"

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v5, v4, v6, v7}, Lcom/chartboost/sdk/Libraries/i;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 391
    new-instance v5, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v5, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    .line 392
    iget-object v6, p0, Lcom/chartboost/sdk/impl/at;->n:Ljava/util/Map;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%d-%s"

    new-array v9, v11, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v1

    const-string v10, "landscape"

    aput-object v10, v9, v2

    invoke-static {v7, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    const-string v6, "landscape"

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v5, v4, v6, v7}, Lcom/chartboost/sdk/Libraries/i;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_2

    .line 395
    :cond_4
    const-string v4, "webview"

    invoke-virtual {v5, v4}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    .line 400
    :cond_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->k:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 401
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->l:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "header-center"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 402
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->m:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "header-tile"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    move v1, v2

    .line 403
    goto/16 :goto_0
.end method

.method public d()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 408
    invoke-super {p0}, Lcom/chartboost/sdk/d;->d()V

    .line 409
    iput-object v2, p0, Lcom/chartboost/sdk/impl/at;->j:Ljava/util/List;

    .line 410
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->n:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 411
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    goto :goto_0

    .line 412
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->n:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 413
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->k:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 414
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->l:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 415
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at;->m:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 416
    iput-object v2, p0, Lcom/chartboost/sdk/impl/at;->k:Lcom/chartboost/sdk/Libraries/i;

    .line 417
    iput-object v2, p0, Lcom/chartboost/sdk/impl/at;->m:Lcom/chartboost/sdk/Libraries/i;

    .line 418
    iput-object v2, p0, Lcom/chartboost/sdk/impl/at;->l:Lcom/chartboost/sdk/Libraries/i;

    .line 419
    return-void
.end method
