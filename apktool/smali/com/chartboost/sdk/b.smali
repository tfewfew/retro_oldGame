.class public abstract Lcom/chartboost/sdk/b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/b$a;
    }
.end annotation


# static fields
.field protected static c:Landroid/os/Handler;


# instance fields
.field public a:Lcom/chartboost/sdk/Chartboost;

.field public b:Lcom/chartboost/sdk/CBPreferences;

.field private d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/chartboost/sdk/Model/a;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/chartboost/sdk/Model/a;",
            ">;"
        }
    .end annotation
.end field

.field private f:Lcom/chartboost/sdk/b$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/b;->c:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/Chartboost;)V
    .locals 1

    .prologue
    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 457
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/b;->f:Lcom/chartboost/sdk/b$a;

    .line 58
    iput-object p1, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    .line 59
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/b;->b:Lcom/chartboost/sdk/CBPreferences;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/b;->e:Ljava/util/Map;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/b;->d:Ljava/util/ArrayList;

    .line 62
    return-void
.end method

.method private final declared-synchronized p(Lcom/chartboost/sdk/Model/a;)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 155
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/Model/a;

    move-result-object v2

    .line 156
    if-eqz v2, :cond_1

    .line 157
    iget-boolean v1, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    if-nez v1, :cond_0

    iget-boolean v1, v2, Lcom/chartboost/sdk/Model/a;->f:Z

    if-eqz v1, :cond_0

    .line 159
    const/4 v1, 0x0

    iput-boolean v1, v2, Lcom/chartboost/sdk/Model/a;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    :goto_0
    monitor-exit p0

    return v0

    .line 162
    :cond_0
    :try_start_1
    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->TOO_MANY_CONNECTIONS:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 155
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 165
    :cond_1
    :try_start_2
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->n(Lcom/chartboost/sdk/Model/a;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v0, v1

    .line 166
    goto :goto_0
.end method


# virtual methods
.method protected abstract a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;
.end method

.method public a()V
    .locals 1

    .prologue
    .line 446
    iget-object v0, p0, Lcom/chartboost/sdk/b;->e:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 447
    return-void
.end method

.method protected final a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    .prologue
    .line 298
    const-string v0, "status"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x194

    if-ne v0, v1, :cond_0

    .line 299
    iget-object v0, p2, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Inavliad status code"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "status"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 300
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_AD_FOUND:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p2, v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 318
    :goto_0
    return-void

    .line 302
    :cond_0
    const-string v0, "status"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_1

    .line 303
    iget-object v0, p2, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Inavliad status code"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "status"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 304
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p2, v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_0

    .line 309
    :cond_1
    iget-object v0, p2, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->a:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_3

    .line 310
    const-string v0, "interstitial"

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p2, Lcom/chartboost/sdk/Model/a;->f:Z

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 316
    :cond_2
    :goto_1
    invoke-static {}, Lcom/chartboost/sdk/a;->a()Lcom/chartboost/sdk/a;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/a;->a:Lcom/chartboost/sdk/Model/a$a;

    invoke-virtual {p2, p1, v0}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a$a;)V

    goto :goto_0

    .line 311
    :cond_3
    iget-object v0, p2, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_4

    .line 312
    const-string v0, "more-apps"

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p2, Lcom/chartboost/sdk/Model/a;->f:Z

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_1

    .line 313
    :cond_4
    iget-object v0, p2, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_2

    .line 314
    const-string v0, "rewarded-video"

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p2, Lcom/chartboost/sdk/Model/a;->f:Z

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_1
.end method

.method protected a(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 92
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->o(Lcom/chartboost/sdk/Model/a;)V

    .line 93
    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/b$a;->d(Lcom/chartboost/sdk/Model/a;)V

    .line 94
    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->d:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 95
    return-void
.end method

.method protected a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 180
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->m(Lcom/chartboost/sdk/Model/a;)V

    .line 183
    iget-object v0, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v0

    .line 184
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/chartboost/sdk/c;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 185
    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/c;->a(Z)V

    .line 190
    :cond_0
    :goto_0
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->a:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_3

    .line 191
    const-string v0, "interstitial"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 197
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/chartboost/sdk/b$a;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 198
    return-void

    .line 186
    :cond_2
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/c;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 187
    invoke-virtual {v0, p1, v2}, Lcom/chartboost/sdk/c;->a(Lcom/chartboost/sdk/Model/a;Z)V

    goto :goto_0

    .line 192
    :cond_3
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_4

    .line 193
    const-string v0, "more-apps"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_1

    .line 194
    :cond_4
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_1

    .line 195
    const-string v0, "rewarded-video"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_1
.end method

.method protected final a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError;)V
    .locals 1

    .prologue
    .line 175
    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError;->c()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 176
    return-void
.end method

.method protected final a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    .prologue
    .line 326
    const-string v0, "location"

    iget-object v1, p2, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 327
    iget-boolean v0, p2, Lcom/chartboost/sdk/Model/a;->f:Z

    if-eqz v0, :cond_0

    .line 328
    const-string v0, "cache"

    const-string v1, "1"

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 329
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getValidContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/av;->b(Landroid/content/Context;)V

    .line 331
    new-instance v0, Lcom/chartboost/sdk/b$2;

    invoke-direct {v0, p0, p2}, Lcom/chartboost/sdk/b$2;-><init>(Lcom/chartboost/sdk/b;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/ay$c;)V

    .line 354
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 66
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/b;->a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    .line 67
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/b;->b(Lcom/chartboost/sdk/Model/a;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 79
    :goto_0
    return-void

    .line 70
    :cond_0
    sget-object v1, Lcom/chartboost/sdk/b;->c:Landroid/os/Handler;

    new-instance v2, Lcom/chartboost/sdk/b$1;

    invoke-direct {v2, p0, p1, v0}, Lcom/chartboost/sdk/b$1;-><init>(Lcom/chartboost/sdk/b;Ljava/lang/String;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method public final b()Lcom/chartboost/sdk/b$a;
    .locals 1

    .prologue
    .line 460
    iget-object v0, p0, Lcom/chartboost/sdk/b;->f:Lcom/chartboost/sdk/b$a;

    if-nez v0, :cond_0

    .line 461
    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->c()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/b;->f:Lcom/chartboost/sdk/b$a;

    .line 462
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/b;->f:Lcom/chartboost/sdk/b$a;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 83
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/b;->a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    .line 84
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/b;->b(Lcom/chartboost/sdk/Model/a;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 88
    :goto_0
    return-void

    .line 87
    :cond_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/b;->c(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0
.end method

.method protected b(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a;)Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 357
    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    .line 358
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p2, v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    move v0, v1

    .line 385
    :goto_0
    return v0

    .line 362
    :cond_1
    const-string v0, "assets"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 364
    if-nez v0, :cond_2

    .line 365
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p2, v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    move v0, v1

    .line 366
    goto :goto_0

    .line 369
    :cond_2
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v2

    .line 370
    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v2

    .line 372
    if-eqz v2, :cond_3

    .line 373
    const-string v2, "video-landscape"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 377
    :goto_1
    const-string v2, "id"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 379
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->a()Lcom/chartboost/sdk/impl/bd;

    move-result-object v2

    .line 380
    invoke-virtual {v2, v0}, Lcom/chartboost/sdk/impl/bd;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 381
    if-nez v0, :cond_4

    .line 382
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p2, v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    move v0, v1

    .line 383
    goto :goto_0

    .line 375
    :cond_3
    const-string v2, "video-portrait"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    goto :goto_1

    .line 385
    :cond_4
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected final b(Lcom/chartboost/sdk/Model/a;)Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 102
    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/chartboost/sdk/b$a;->i(Lcom/chartboost/sdk/Model/a;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 110
    :cond_0
    :goto_0
    return v0

    .line 105
    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->a()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "cbPrefSessionCount"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 106
    if-ne v2, v1, :cond_0

    .line 107
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->FIRST_SESSION_INTERSTITIALS_DISABLED:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    move v0, v1

    .line 108
    goto :goto_0
.end method

.method protected abstract c()Lcom/chartboost/sdk/b$a;
.end method

.method protected c(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    .prologue
    .line 115
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->e(Lcom/chartboost/sdk/Model/a;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 143
    :cond_0
    :goto_0
    return-void

    .line 118
    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/b$a;->h(Lcom/chartboost/sdk/Model/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/b;->p(Lcom/chartboost/sdk/Model/a;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 126
    iget-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    if-nez v0, :cond_2

    .line 127
    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/b$a;->g(Lcom/chartboost/sdk/Model/a;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 128
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->j:Z

    .line 129
    iget-object v0, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Model/a;)V

    .line 133
    :cond_2
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->d(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/av;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Model/a;)V

    .line 136
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->a:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_3

    .line 137
    const-string v0, "interstitial"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    iget-boolean v2, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 138
    :cond_3
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_4

    .line 139
    const-string v0, "more-apps"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    iget-boolean v2, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 140
    :cond_4
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_0

    .line 141
    const-string v0, "rewarded-video"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    iget-boolean v2, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0
.end method

.method public c(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 427
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->d(Ljava/lang/String;)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected d()Landroid/content/Context;
    .locals 3

    .prologue
    .line 485
    :try_start_0
    const-class v0, Lcom/chartboost/sdk/Chartboost;

    const-string v1, "getValidContext"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 486
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 487
    iget-object v1, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 492
    :goto_0
    return-object v0

    .line 488
    :catch_0
    move-exception v0

    .line 489
    const-string v1, "Error encountered getting valid context"

    invoke-static {p0, v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 490
    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->throwProguardError(Ljava/lang/Exception;)V

    .line 492
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0
.end method

.method public d(Ljava/lang/String;)Lcom/chartboost/sdk/Model/a;
    .locals 2

    .prologue
    .line 432
    iget-object v0, p0, Lcom/chartboost/sdk/b;->e:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Model/a;

    .line 433
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/b;->k(Lcom/chartboost/sdk/Model/a;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 436
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected abstract d(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/av;
.end method

.method public e(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 441
    iget-object v0, p0, Lcom/chartboost/sdk/b;->e:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    return-void
.end method

.method protected final e(Lcom/chartboost/sdk/Model/a;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 207
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->isSessionStarted()Z

    move-result v1

    if-nez v1, :cond_0

    .line 208
    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->SESSION_NOT_STARTED:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 225
    :goto_0
    return v0

    .line 213
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v1

    .line 214
    iget-boolean v2, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    if-nez v2, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/chartboost/sdk/c;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 215
    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->IMPRESSION_ALREADY_VISIBLE:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_0

    .line 220
    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Lcom/chartboost/sdk/impl/ax;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ax;->c()Z

    move-result v1

    if-nez v1, :cond_2

    .line 221
    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNET_UNAVAILABLE:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_0

    .line 225
    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected f(Lcom/chartboost/sdk/Model/a;)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 229
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->m(Lcom/chartboost/sdk/Model/a;)V

    .line 230
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v2, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-eq v0, v2, :cond_0

    .line 231
    invoke-virtual {p0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/b$a;->f(Lcom/chartboost/sdk/Model/a;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 249
    :goto_0
    return-void

    .line 235
    :cond_0
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v2, Lcom/chartboost/sdk/Model/a$b;->d:Lcom/chartboost/sdk/Model/a$b;

    if-ne v0, v2, :cond_2

    const/4 v0, 0x1

    .line 236
    :goto_1
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->h(Lcom/chartboost/sdk/Model/a;)V

    .line 238
    iget-object v2, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v2}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v2

    .line 239
    if-eqz v2, :cond_1

    .line 240
    invoke-virtual {v2}, Lcom/chartboost/sdk/c;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 241
    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/c;->a(Z)V

    .line 248
    :cond_1
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->g(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    :cond_2
    move v0, v1

    .line 235
    goto :goto_1

    .line 242
    :cond_3
    iget-boolean v1, p1, Lcom/chartboost/sdk/Model/a;->j:Z

    if-eqz v1, :cond_1

    .line 243
    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-eq v0, v1, :cond_1

    goto :goto_0
.end method

.method protected g(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 254
    iget-object v0, p0, Lcom/chartboost/sdk/b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Model/a;)V

    .line 255
    return-void
.end method

.method protected h(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 260
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->i(Lcom/chartboost/sdk/Model/a;)V

    .line 261
    return-void
.end method

.method public final i(Lcom/chartboost/sdk/Model/a;)V
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 269
    iget-boolean v2, p1, Lcom/chartboost/sdk/Model/a;->h:Z

    if-eqz v2, :cond_1

    .line 282
    :cond_0
    :goto_0
    return-void

    .line 271
    :cond_1
    iput-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->h:Z

    .line 273
    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v3, Lcom/chartboost/sdk/Model/a$b;->d:Lcom/chartboost/sdk/Model/a$b;

    if-ne v2, v3, :cond_4

    .line 275
    :goto_1
    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/chartboost/sdk/b;->d(Ljava/lang/String;)Lcom/chartboost/sdk/Model/a;

    move-result-object v2

    if-ne v2, p1, :cond_0

    .line 276
    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->g:Z

    if-eqz v0, :cond_3

    .line 277
    :cond_2
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->j(Lcom/chartboost/sdk/Model/a;)V

    .line 279
    :cond_3
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/b;->e(Ljava/lang/String;)V

    .line 280
    iput-boolean v1, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    goto :goto_0

    :cond_4
    move v0, v1

    .line 273
    goto :goto_1
.end method

.method protected abstract j(Lcom/chartboost/sdk/Model/a;)V
.end method

.method protected final k(Lcom/chartboost/sdk/Model/a;)Z
    .locals 6

    .prologue
    .line 288
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->b:Ljava/util/Date;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v0

    .line 289
    const-wide/32 v2, 0x15180

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public declared-synchronized l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/Model/a;
    .locals 3

    .prologue
    .line 398
    monitor-enter p0

    if-eqz p1, :cond_3

    .line 399
    :try_start_0
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "Default"

    move-object v1, v0

    .line 400
    :goto_0
    const/4 v0, 0x0

    move v2, v0

    :goto_1
    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    .line 401
    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Model/a;

    iget-object v0, v0, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, "Default"

    .line 403
    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 404
    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Model/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 407
    :goto_3
    monitor-exit p0

    return-object v0

    .line 399
    :cond_0
    :try_start_1
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    move-object v1, v0

    goto :goto_0

    .line 401
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Model/a;

    iget-object v0, v0, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 400
    :cond_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    .line 407
    :cond_3
    const/4 v0, 0x0

    goto :goto_3

    .line 398
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized m(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    .prologue
    .line 412
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/b;->l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    .line 413
    if-eqz v0, :cond_0

    .line 414
    iget-object v1, p0, Lcom/chartboost/sdk/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
    :cond_0
    monitor-exit p0

    return-void

    .line 412
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized n(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 419
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 420
    monitor-exit p0

    return-void

    .line 419
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public o(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    .prologue
    .line 451
    iget-object v0, p0, Lcom/chartboost/sdk/b;->e:Ljava/util/Map;

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    return-void
.end method
