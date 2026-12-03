.class public Lcom/chartboost/sdk/impl/az;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Observer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/az$b;,
        Lcom/chartboost/sdk/impl/az$a;
    }
.end annotation


# static fields
.field private static c:Lcom/chartboost/sdk/impl/az;

.field private static e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static k:J


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ax;

.field private b:Landroid/os/Handler;

.field private d:Lcom/chartboost/sdk/impl/l;

.field private f:Lcom/chartboost/sdk/Tracking/a;

.field private g:Lcom/chartboost/sdk/Libraries/g;

.field private h:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap",
            "<",
            "Lcom/chartboost/sdk/impl/ay;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap",
            "<",
            "Lcom/chartboost/sdk/impl/ay;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private j:Landroid/os/CountDownTimer;

.field private volatile l:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/az;->e:Ljava/util/List;

    .line 79
    const-wide/32 v0, 0x3a980

    sput-wide v0, Lcom/chartboost/sdk/impl/az;->k:J

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->a:Lcom/chartboost/sdk/impl/ax;

    .line 81
    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/az;->l:Z

    .line 101
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/chartboost/sdk/impl/az$a;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/az$a;-><init>(Lcom/chartboost/sdk/impl/az;)V

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/aa;->a(Landroid/content/Context;Lcom/chartboost/sdk/impl/x;)Lcom/chartboost/sdk/impl/l;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->d:Lcom/chartboost/sdk/impl/l;

    .line 102
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->b:Landroid/os/Handler;

    .line 103
    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Lcom/chartboost/sdk/impl/ax;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->a:Lcom/chartboost/sdk/impl/ax;

    .line 104
    new-instance v0, Lcom/chartboost/sdk/Libraries/g;

    const-string v1, "CBRequestManager"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/g;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->g:Lcom/chartboost/sdk/Libraries/g;

    .line 105
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->h:Ljava/util/concurrent/ConcurrentHashMap;

    .line 106
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->i:Ljava/util/concurrent/ConcurrentHashMap;

    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->a:Lcom/chartboost/sdk/impl/ax;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/ax;->addObserver(Ljava/util/Observer;)V

    .line 108
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Tracking/a;)Lcom/chartboost/sdk/Tracking/a;
    .locals 0

    .prologue
    .line 55
    iput-object p1, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    return-object p1
.end method

.method private a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ay;
    .locals 3

    .prologue
    .line 521
    const/4 v0, 0x0

    .line 522
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 523
    iget-object v1, p0, Lcom/chartboost/sdk/impl/az;->g:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v1, p1}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    .line 524
    if-eqz v1, :cond_0

    const-string v2, "isEncryptedCBRequest"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 525
    const-string v0, "isEncryptedCBRequest"

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->i(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 526
    invoke-static {v1}, Lcom/chartboost/sdk/impl/bc;->b(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/bc;

    move-result-object v0

    .line 532
    :cond_0
    :goto_0
    return-object v0

    .line 528
    :cond_1
    invoke-static {v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/av;

    move-result-object v0

    goto :goto_0
.end method

.method public static a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/az;
    .locals 2

    .prologue
    .line 86
    sget-object v0, Lcom/chartboost/sdk/impl/az;->c:Lcom/chartboost/sdk/impl/az;

    if-nez v0, :cond_1

    .line 87
    const-class v1, Lcom/chartboost/sdk/impl/az;

    monitor-enter v1

    .line 88
    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/az;->c:Lcom/chartboost/sdk/impl/az;

    if-nez v0, :cond_0

    .line 89
    new-instance v0, Lcom/chartboost/sdk/impl/az;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/az;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chartboost/sdk/impl/az;->c:Lcom/chartboost/sdk/impl/az;

    .line 91
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    :cond_1
    sget-object v0, Lcom/chartboost/sdk/impl/az;->c:Lcom/chartboost/sdk/impl/az;

    return-object v0

    .line 91
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/impl/l;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->d:Lcom/chartboost/sdk/impl/l;

    return-object v0
.end method

.method private a(Lcom/chartboost/sdk/impl/ay;)V
    .locals 3

    .prologue
    .line 500
    if-eqz p1, :cond_1

    .line 501
    const/4 v1, 0x0

    .line 502
    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/ay;->l:Z

    if-eqz v0, :cond_3

    .line 503
    instance-of v0, p1, Lcom/chartboost/sdk/impl/av;

    if-eqz v0, :cond_2

    move-object v0, p1

    .line 504
    check-cast v0, Lcom/chartboost/sdk/impl/av;

    .line 505
    iget-object v2, p0, Lcom/chartboost/sdk/impl/az;->g:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/av;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/io/File;Lcom/chartboost/sdk/Libraries/e$a;)Ljava/io/File;

    move-result-object v0

    .line 511
    :goto_0
    iget-boolean v1, p1, Lcom/chartboost/sdk/impl/ay;->l:Z

    if-nez v1, :cond_0

    iget-boolean v1, p1, Lcom/chartboost/sdk/impl/ay;->s:Z

    if-eqz v1, :cond_1

    :cond_0
    if-eqz v0, :cond_1

    .line 512
    iget-object v1, p0, Lcom/chartboost/sdk/impl/az;->h:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    :cond_1
    return-void

    .line 506
    :cond_2
    instance-of v0, p1, Lcom/chartboost/sdk/impl/bc;

    if-eqz v0, :cond_3

    move-object v0, p1

    .line 507
    check-cast v0, Lcom/chartboost/sdk/impl/bc;

    .line 508
    iget-object v2, p0, Lcom/chartboost/sdk/impl/az;->g:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bc;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/io/File;Lcom/chartboost/sdk/Libraries/e$a;)Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_3
    move-object v0, v1

    goto :goto_0
.end method

.method private a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V
    .locals 7

    .prologue
    const/4 v3, 0x0

    .line 145
    if-nez p1, :cond_0

    .line 168
    :goto_0
    return-void

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_1

    .line 149
    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    .line 153
    :cond_1
    const/4 v0, 0x5

    new-array v1, v0, [Lcom/chartboost/sdk/Libraries/e$b;

    const/4 v0, 0x0

    const-string v2, "endpoint"

    iget-object v4, p1, Lcom/chartboost/sdk/impl/ay;->a:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v2

    aput-object v2, v1, v0

    const/4 v2, 0x1

    const-string v4, "statuscode"

    if-nez p2, :cond_2

    const-string v0, "None"

    :goto_1
    invoke-static {v4, v0}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v0

    aput-object v0, v1, v2

    const/4 v2, 0x2

    const-string v4, "error"

    if-nez p3, :cond_3

    const-string v0, "None"

    :goto_2
    invoke-static {v4, v0}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v0

    aput-object v0, v1, v2

    const/4 v2, 0x3

    const-string v4, "errorDescription"

    if-nez p3, :cond_4

    const-string v0, "None"

    :goto_3
    invoke-static {v4, v0}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v0

    aput-object v0, v1, v2

    const/4 v0, 0x4

    const-string v2, "retryCount"

    iget v4, p1, Lcom/chartboost/sdk/impl/ay;->r:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/e;->a([Lcom/chartboost/sdk/Libraries/e$b;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v4

    .line 160
    const-string v0, "request_manager"

    const-string v1, "request"

    if-eqz p4, :cond_5

    const-string v2, "success"

    :goto_4
    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/e$a;->e()Lorg/json/JSONObject;

    move-result-object v6

    move-object v4, v3

    move-object v5, v3

    invoke-static/range {v0 .. v6}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_0

    .line 153
    :cond_2
    iget v0, p2, Lcom/chartboost/sdk/impl/i;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_3
    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->a()Lcom/chartboost/sdk/Model/CBError$a;

    move-result-object v0

    goto :goto_2

    :cond_4
    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 160
    :cond_5
    const-string v2, "failure"

    goto :goto_4
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/az;Z)Z
    .locals 0

    .prologue
    .line 55
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/az;->l:Z

    return p1
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/az;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->h:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static b()V
    .locals 3

    .prologue
    .line 229
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 230
    const-class v1, Lcom/chartboost/sdk/Libraries/c;

    monitor-enter v1

    .line 231
    :try_start_0
    sget-object v2, Lcom/chartboost/sdk/impl/az;->e:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 232
    sget-object v2, Lcom/chartboost/sdk/impl/az;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 233
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 234
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 235
    invoke-static {}, Lcom/chartboost/sdk/impl/aw;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 233
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 237
    :cond_0
    return-void
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/Libraries/g;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->g:Lcom/chartboost/sdk/Libraries/g;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/Tracking/a;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/az;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->i:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/az;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->b:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public a()Lcom/chartboost/sdk/impl/l;
    .locals 1

    .prologue
    .line 114
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->d:Lcom/chartboost/sdk/impl/l;

    return-object v0
.end method

.method protected a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/ay$c;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/chartboost/sdk/impl/ay;",
            "Lcom/chartboost/sdk/impl/ay$c;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 177
    instance-of v0, p1, Lcom/chartboost/sdk/impl/bc;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/impl/bc;->l()[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 179
    if-eqz p2, :cond_0

    .line 180
    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$a;->f:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v2, "app public key is not set"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    .line 181
    invoke-direct {p0, p1, v4, v0, v3}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    .line 182
    invoke-interface {p2, p1, v0, v4}, Lcom/chartboost/sdk/impl/ay$c;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V

    .line 209
    :cond_0
    :goto_0
    return-void

    .line 187
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->a:Lcom/chartboost/sdk/impl/ax;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ax;->c()Z

    move-result v0

    if-nez v0, :cond_3

    .line 188
    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$a;->b:Lcom/chartboost/sdk/Model/CBError$a;

    invoke-direct {v0, v1, v4}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    .line 189
    iput-boolean v3, p1, Lcom/chartboost/sdk/impl/ay;->k:Z

    .line 190
    iget-boolean v1, p1, Lcom/chartboost/sdk/impl/ay;->t:Z

    if-eqz v1, :cond_2

    .line 191
    iput-boolean v3, p1, Lcom/chartboost/sdk/impl/ay;->t:Z

    .line 192
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/ay;)V

    .line 194
    :cond_2
    invoke-direct {p0, p1, v4, v0, v3}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    .line 195
    if-eqz p2, :cond_0

    .line 196
    invoke-interface {p2, p1, v0, v4}, Lcom/chartboost/sdk/impl/ay$c;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V

    goto :goto_0

    .line 200
    :cond_3
    iget-boolean v0, p1, Lcom/chartboost/sdk/impl/ay;->t:Z

    if-eqz v0, :cond_4

    .line 201
    iput-boolean v3, p1, Lcom/chartboost/sdk/impl/ay;->t:Z

    .line 202
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/ay;)V

    .line 207
    :cond_4
    new-instance v0, Lcom/chartboost/sdk/impl/az$b;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/az$b;-><init>(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/ay;)V

    .line 208
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public a(Ljava/lang/Runnable;)V
    .locals 4

    .prologue
    .line 214
    const/4 v0, 0x0

    .line 215
    const-class v1, Lcom/chartboost/sdk/Libraries/c;

    monitor-enter v1

    .line 216
    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/Libraries/c;->c()Lcom/chartboost/sdk/Libraries/c$a;

    move-result-object v2

    .line 217
    sget-object v3, Lcom/chartboost/sdk/Libraries/c$a;->a:Lcom/chartboost/sdk/Libraries/c$a;

    if-eq v2, v3, :cond_0

    sget-object v3, Lcom/chartboost/sdk/Libraries/c$a;->b:Lcom/chartboost/sdk/Libraries/c$a;

    if-ne v2, v3, :cond_2

    .line 218
    :cond_0
    sget-object v2, Lcom/chartboost/sdk/impl/az;->e:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 223
    if-eqz v0, :cond_1

    .line 224
    invoke-static {}, Lcom/chartboost/sdk/impl/aw;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 225
    :cond_1
    return-void

    .line 220
    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    .line 222
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized c()V
    .locals 7

    .prologue
    const/4 v0, 0x0

    .line 434
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/az;->h:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/az;->h:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 435
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->h:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ay;

    .line 436
    if-eqz v0, :cond_0

    .line 437
    iget-boolean v2, v0, Lcom/chartboost/sdk/impl/ay;->k:Z

    if-nez v2, :cond_0

    .line 438
    iget v2, v0, Lcom/chartboost/sdk/impl/ay;->r:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lcom/chartboost/sdk/impl/ay;->r:I

    .line 439
    iget-object v2, v0, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Lcom/chartboost/sdk/impl/ay$c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 434
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 444
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/az;->g:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/g;->a()[Ljava/lang/String;

    move-result-object v1

    .line 445
    if-eqz v1, :cond_3

    .line 446
    array-length v2, v1

    :goto_1
    if-ge v0, v2, :cond_3

    aget-object v3, v1, v0

    .line 447
    invoke-direct {p0, v3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ay;

    move-result-object v4

    .line 448
    if-eqz v4, :cond_2

    .line 449
    iget-object v5, p0, Lcom/chartboost/sdk/impl/az;->h:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/az;->g:Lcom/chartboost/sdk/Libraries/g;

    invoke-virtual {v6, v3}, Lcom/chartboost/sdk/Libraries/g;->c(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v5, v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    const/4 v3, 0x0

    iput-boolean v3, v4, Lcom/chartboost/sdk/impl/ay;->t:Z

    .line 451
    iget v3, v4, Lcom/chartboost/sdk/impl/ay;->r:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v4, Lcom/chartboost/sdk/impl/ay;->r:I

    .line 452
    iget-object v3, v4, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    invoke-virtual {v4, v3}, Lcom/chartboost/sdk/impl/ay;->a(Lcom/chartboost/sdk/impl/ay$c;)V

    .line 446
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 458
    :cond_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/az;->d()V

    .line 459
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/az;->e()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 460
    monitor-exit p0

    return-void
.end method

.method public d()V
    .locals 9

    .prologue
    .line 467
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 468
    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    .line 470
    :cond_0
    monitor-enter p0

    .line 471
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->i:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/az;->l:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_2

    .line 473
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Tracking/a;->m()Lcom/chartboost/sdk/Libraries/g;

    move-result-object v1

    .line 474
    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/g;->a()[Ljava/lang/String;

    move-result-object v2

    .line 475
    if-eqz v2, :cond_2

    .line 476
    array-length v3, v2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v3, :cond_2

    aget-object v4, v2, v0

    .line 477
    iget-object v5, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    invoke-virtual {v5, v4}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 478
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/chartboost/sdk/impl/az;->l:Z

    .line 479
    invoke-virtual {v1, v4}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v5

    .line 480
    invoke-virtual {v5}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 481
    const-string v6, "CBRequestManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "### Flushing out "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "track events from cache to server..."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 482
    iget-object v6, p0, Lcom/chartboost/sdk/impl/az;->f:Lcom/chartboost/sdk/Tracking/a;

    invoke-virtual {v6, v5}, Lcom/chartboost/sdk/Tracking/a;->a(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/av;

    move-result-object v5

    .line 483
    iget-object v6, p0, Lcom/chartboost/sdk/impl/az;->i:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v4}, Lcom/chartboost/sdk/Libraries/g;->c(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v6, v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    invoke-virtual {v5}, Lcom/chartboost/sdk/impl/ay;->j()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 476
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 489
    :catch_0
    move-exception v0

    .line 490
    :try_start_2
    const-string v1, "CBRequestManager"

    const-string v2, "Error executing saved requests"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 493
    :cond_2
    monitor-exit p0

    .line 494
    return-void

    .line 493
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public e()V
    .locals 6

    .prologue
    .line 538
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->j:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    .line 539
    new-instance v0, Lcom/chartboost/sdk/impl/az$1;

    sget-wide v2, Lcom/chartboost/sdk/impl/az;->k:J

    const-wide/16 v4, 0x3e8

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/az$1;-><init>(Lcom/chartboost/sdk/impl/az;JJ)V

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az$1;->start()Landroid/os/CountDownTimer;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->j:Landroid/os/CountDownTimer;

    .line 547
    :cond_0
    return-void
.end method

.method public f()V
    .locals 2

    .prologue
    .line 550
    const-string v0, "CBRequestManager"

    const-string v1, "Timer stopped:"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 551
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->j:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 552
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->j:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 553
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az;->j:Landroid/os/CountDownTimer;

    .line 555
    :cond_0
    return-void
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "observable"    # Ljava/util/Observable;
    .param p2, "data"    # Ljava/lang/Object;

    .prologue
    .line 559
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az;->j:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 560
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/az;->f()V

    .line 561
    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/az;->c()V

    .line 562
    return-void
.end method
