.class public Lcom/chartboost/sdk/impl/bd;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Observer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bd$c;,
        Lcom/chartboost/sdk/impl/bd$b;,
        Lcom/chartboost/sdk/impl/bd$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String;

.field private static b:Lcom/chartboost/sdk/impl/bd;


# instance fields
.field private c:Lcom/chartboost/sdk/Chartboost;

.field private d:Lcom/chartboost/sdk/Libraries/g;

.field private e:Lcom/chartboost/sdk/impl/l;

.field private f:Lcom/chartboost/sdk/impl/ax;

.field private g:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/chartboost/sdk/impl/bd$b;",
            ">;"
        }
    .end annotation
.end field

.field private h:Lcom/chartboost/sdk/impl/bd$a;

.field private i:Lcom/chartboost/sdk/impl/bd$a;

.field private j:Lcom/chartboost/sdk/impl/ay$c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 49
    const-class v0, Lcom/chartboost/sdk/impl/bd;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .prologue
    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    new-instance v0, Lcom/chartboost/sdk/impl/bd$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bd$1;-><init>(Lcom/chartboost/sdk/impl/bd;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->j:Lcom/chartboost/sdk/impl/ay$c;

    .line 93
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Chartboost;

    .line 94
    new-instance v0, Lcom/chartboost/sdk/Libraries/g;

    const-string v1, "CBVideoDirectory"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/g;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    .line 95
    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Lcom/chartboost/sdk/impl/ax;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->f:Lcom/chartboost/sdk/impl/ax;

    .line 96
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    .line 97
    sget-object v0, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->h:Lcom/chartboost/sdk/impl/bd$a;

    .line 98
    sget-object v0, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->i:Lcom/chartboost/sdk/impl/bd$a;

    .line 99
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->a()Lcom/chartboost/sdk/impl/l;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->e:Lcom/chartboost/sdk/impl/l;

    .line 101
    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Lcom/chartboost/sdk/impl/ax;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/ax;->addObserver(Ljava/util/Observer;)V

    .line 104
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bd;->b()V

    .line 105
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bd;)Lcom/chartboost/sdk/Libraries/g;
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bd;Lcom/chartboost/sdk/impl/bd$a;)Lcom/chartboost/sdk/impl/bd$a;
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bd;->h:Lcom/chartboost/sdk/impl/bd$a;

    return-object p1
.end method

.method public static a()Lcom/chartboost/sdk/impl/bd;
    .locals 1

    .prologue
    .line 83
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->b:Lcom/chartboost/sdk/impl/bd;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lcom/chartboost/sdk/impl/bd;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bd;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->b:Lcom/chartboost/sdk/impl/bd;

    .line 86
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->b:Lcom/chartboost/sdk/impl/bd;

    return-object v0
.end method

.method private a(Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 7

    .prologue
    .line 178
    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->e()V

    .line 180
    if-eqz p1, :cond_4

    .line 181
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 182
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 183
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v3

    .line 184
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->n()I

    move-result v4

    if-ge v0, v4, :cond_3

    .line 185
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->c(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v4

    .line 186
    const-string v5, "id"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "video"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 184
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 188
    :cond_1
    const-string v5, "id"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 189
    const-string v6, "video"

    invoke-virtual {v4, v6}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 190
    iget-object v6, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v6, v5}, Lcom/chartboost/sdk/Libraries/g;->b(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 191
    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    :cond_2
    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 194
    :cond_3
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v4, "synchronizeVideos: Delete and Download new videos"

    invoke-static {v0, v4}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    invoke-direct {p0, v1, v3}, Lcom/chartboost/sdk/impl/bd;->a(Ljava/util/HashMap;[Ljava/lang/String;)V

    .line 198
    invoke-direct {p0, v2}, Lcom/chartboost/sdk/impl/bd;->a(Ljava/util/HashMap;)V

    .line 200
    :cond_4
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bd;Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 0

    .prologue
    .line 47
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bd;->a(Lcom/chartboost/sdk/Libraries/e$a;)V

    return-void
.end method

.method private declared-synchronized a(Ljava/util/HashMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 226
    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v1, "downloadVideos: Downloading videos from server"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 227
    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 228
    new-instance v4, Lcom/chartboost/sdk/impl/bd$c;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/chartboost/sdk/impl/bd$c;-><init>(Lcom/chartboost/sdk/impl/bd;Lcom/chartboost/sdk/impl/bd$1;)V

    .line 229
    new-instance v0, Lcom/chartboost/sdk/impl/bd$b;

    const/4 v2, 0x0

    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/bd$b;-><init>(Lcom/chartboost/sdk/impl/bd;ILjava/lang/String;Lcom/chartboost/sdk/impl/bd$c;Ljava/lang/String;)V

    .line 230
    new-instance v1, Lcom/chartboost/sdk/impl/d;

    const/16 v2, 0x9c4

    const/4 v3, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v7}, Lcom/chartboost/sdk/impl/d;-><init>(IIF)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bd$b;->a(Lcom/chartboost/sdk/impl/o;)Lcom/chartboost/sdk/impl/k;

    .line 233
    invoke-static {v4, v0}, Lcom/chartboost/sdk/impl/bd$c;->a(Lcom/chartboost/sdk/impl/bd$c;Lcom/chartboost/sdk/impl/bd$b;)Lcom/chartboost/sdk/impl/bd$b;

    .line 234
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bd$b;->a(Ljava/lang/Object;)Lcom/chartboost/sdk/impl/k;

    .line 235
    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bd;->i:Lcom/chartboost/sdk/impl/bd$a;

    .line 236
    sget-object v1, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "######## Volley Request adding it to queue "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, v5}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->e:Lcom/chartboost/sdk/impl/l;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/k;)Lcom/chartboost/sdk/impl/k;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 226
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 240
    :cond_0
    :try_start_1
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v1, "######## Done"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    monitor-exit p0

    return-void
.end method

.method private a(Ljava/util/HashMap;[Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 208
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v1, "deleteVideos: Deleteing videos in cache"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 210
    array-length v1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_1

    aget-object v2, p2, v0

    .line 211
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 212
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/Libraries/g;->c(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 213
    if-eqz v2, :cond_0

    .line 214
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/Libraries/g;->c(Ljava/io/File;)V

    .line 210
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 218
    :cond_1
    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bd;Lcom/chartboost/sdk/impl/bd$a;)Lcom/chartboost/sdk/impl/bd$a;
    .locals 0

    .prologue
    .line 47
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bd;->i:Lcom/chartboost/sdk/impl/bd$a;

    return-object p1
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bd;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic d()Ljava/lang/String;
    .locals 1

    .prologue
    .line 47
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    return-object v0
.end method

.method private declared-synchronized e()V
    .locals 4

    .prologue
    .line 345
    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v1, "Process Request called"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 346
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->h:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    if-ne v0, v1, :cond_1

    .line 347
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->e:Lcom/chartboost/sdk/impl/l;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/Object;)V

    .line 348
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 349
    sget-object v0, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->i:Lcom/chartboost/sdk/impl/bd$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    :cond_0
    monitor-exit p0

    return-void

    .line 352
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->i:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 354
    :cond_3
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v1, "Process Request called to get videos from server"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 355
    sget-object v0, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bd;->i:Lcom/chartboost/sdk/impl/bd$a;

    .line 356
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 357
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bd;->e:Lcom/chartboost/sdk/impl/l;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chartboost/sdk/impl/k;

    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/k;)Lcom/chartboost/sdk/impl/k;

    .line 358
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 345
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 330
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Libraries/g;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Libraries/g;->c(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 333
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public declared-synchronized b()V
    .locals 8

    .prologue
    const/4 v0, 0x0

    .line 111
    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v2, "Calling Prfetch Video"

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd;->h:Lcom/chartboost/sdk/impl/bd$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, v2, :cond_0

    .line 150
    :goto_0
    monitor-exit p0

    return-void

    .line 118
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 119
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 120
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->e:Lcom/chartboost/sdk/impl/l;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/Object;)V

    .line 121
    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bd;->i:Lcom/chartboost/sdk/impl/bd$a;

    .line 122
    sget-object v1, Lcom/chartboost/sdk/impl/bd;->a:Ljava/lang/String;

    const-string v2, "prefetchVideo: Clearing all volley request for new start"

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    :cond_1
    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bd;->h:Lcom/chartboost/sdk/impl/bd$a;

    .line 129
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 130
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v2

    .line 131
    if-eqz v2, :cond_2

    .line 132
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    :goto_1
    if-ge v0, v3, :cond_2

    aget-object v4, v2, v0

    .line 133
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 132
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 137
    :cond_2
    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->d()V

    .line 140
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v2, "/api/video-prefetch"

    const-string v3, "https://live.chartboost.com"

    const-string v4, "video"

    invoke-direct {v0, v2, v3, v4}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v2, "local-videos"

    invoke-virtual {v0, v2, v1}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 142
    const/4 v1, 0x2

    new-array v1, v1, [Lcom/chartboost/sdk/Libraries/f$k;

    const/4 v2, 0x0

    const-string v3, "status"

    sget-object v4, Lcom/chartboost/sdk/Libraries/a;->a:Lcom/chartboost/sdk/Libraries/f$a;

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/f;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$k;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "videos"

    const/4 v4, 0x2

    new-array v4, v4, [Lcom/chartboost/sdk/Libraries/f$k;

    const/4 v5, 0x0

    const-string v6, "video"

    invoke-static {}, Lcom/chartboost/sdk/Libraries/f;->a()Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/chartboost/sdk/Libraries/f;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$k;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "id"

    invoke-static {}, Lcom/chartboost/sdk/Libraries/f;->a()Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/chartboost/sdk/Libraries/f;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$k;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v4}, Lcom/chartboost/sdk/Libraries/f;->a([Lcom/chartboost/sdk/Libraries/f$k;)Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v4

    invoke-static {v4}, Lcom/chartboost/sdk/Libraries/f;->b(Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/f;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$k;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/f;->a([Lcom/chartboost/sdk/Libraries/f$k;)Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/f$a;)V

    .line 147
    const-string v1, "/api/video-prefetch"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;)V

    .line 148
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->b(Z)V

    .line 149
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd;->j:Lcom/chartboost/sdk/impl/ay$c;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/ay$c;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 111
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public c()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 247
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/g;->a()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 0
    .param p1, "observable"    # Ljava/util/Observable;
    .param p2, "data"    # Ljava/lang/Object;

    .prologue
    .line 339
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bd;->e()V

    .line 340
    return-void
.end method
