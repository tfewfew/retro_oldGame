.class public Lcom/chartboost/sdk/impl/as;
.super Lcom/chartboost/sdk/b;
.source "SourceFile"


# static fields
.field private static d:Lcom/chartboost/sdk/impl/as;


# instance fields
.field private e:Lcom/chartboost/sdk/Model/a;

.field private f:Lcom/chartboost/sdk/Model/a;


# direct methods
.method private constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 30
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/b;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    .line 21
    iput-object v1, p0, Lcom/chartboost/sdk/impl/as;->e:Lcom/chartboost/sdk/Model/a;

    .line 24
    iput-object v1, p0, Lcom/chartboost/sdk/impl/as;->f:Lcom/chartboost/sdk/Model/a;

    .line 31
    return-void
.end method

.method public static e()Lcom/chartboost/sdk/impl/as;
    .locals 2

    .prologue
    .line 37
    sget-object v0, Lcom/chartboost/sdk/impl/as;->d:Lcom/chartboost/sdk/impl/as;

    if-nez v0, :cond_1

    .line 38
    const-class v1, Lcom/chartboost/sdk/impl/as;

    monitor-enter v1

    .line 39
    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/as;->d:Lcom/chartboost/sdk/impl/as;

    if-nez v0, :cond_0

    .line 40
    new-instance v0, Lcom/chartboost/sdk/impl/as;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/as;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/as;->d:Lcom/chartboost/sdk/impl/as;

    .line 42
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    :cond_1
    sget-object v0, Lcom/chartboost/sdk/impl/as;->d:Lcom/chartboost/sdk/impl/as;

    return-object v0

    .line 42
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;
    .locals 4

    .prologue
    .line 61
    new-instance v0, Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, p2, v2, v3}, Lcom/chartboost/sdk/Model/a;-><init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V

    return-object v0
.end method

.method public a()V
    .locals 1

    .prologue
    .line 102
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/as;->f:Lcom/chartboost/sdk/Model/a;

    .line 103
    return-void
.end method

.method public c()Lcom/chartboost/sdk/b$a;
    .locals 1

    .prologue
    .line 122
    new-instance v0, Lcom/chartboost/sdk/impl/as$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/as$1;-><init>(Lcom/chartboost/sdk/impl/as;)V

    return-object v0
.end method

.method public d(Ljava/lang/String;)Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as;->f:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method protected d(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/av;
    .locals 4

    .prologue
    .line 66
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "/more/get"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    sget-object v1, Lcom/chartboost/sdk/impl/k$a;->c:Lcom/chartboost/sdk/impl/k$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/k$a;)V

    .line 68
    sget-object v1, Lcom/chartboost/sdk/Model/b;->c:Lcom/chartboost/sdk/Libraries/f$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/f$a;)V

    .line 69
    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 112
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/as;->f:Lcom/chartboost/sdk/Model/a;

    .line 113
    return-void
.end method

.method public f()V
    .locals 1

    .prologue
    .line 48
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/as;->a(Ljava/lang/String;)V

    .line 49
    return-void
.end method

.method public g()V
    .locals 1

    .prologue
    .line 52
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/as;->b(Ljava/lang/String;)V

    .line 53
    return-void
.end method

.method public h()Z
    .locals 1

    .prologue
    .line 56
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/as;->c(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected j(Lcom/chartboost/sdk/Model/a;)V
    .locals 4

    .prologue
    .line 74
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "/more/show"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 76
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/as;->d()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->b(Landroid/content/Context;)V

    .line 77
    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "ad_id"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 79
    if-eqz v1, :cond_0

    .line 80
    const-string v2, "ad_id"

    invoke-virtual {v0, v2, v1}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 81
    :cond_0
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/av;->j()V

    .line 82
    const-string v0, "more-apps"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    return-void
.end method

.method public declared-synchronized l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/Model/a;
    .locals 1

    .prologue
    .line 87
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as;->e:Lcom/chartboost/sdk/Model/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized m(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 92
    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/chartboost/sdk/impl/as;->e:Lcom/chartboost/sdk/Model/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    monitor-exit p0

    return-void

    .line 92
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized n(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 97
    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/as;->e:Lcom/chartboost/sdk/Model/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    monitor-exit p0

    return-void

    .line 97
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public o(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 117
    iput-object p1, p0, Lcom/chartboost/sdk/impl/as;->f:Lcom/chartboost/sdk/Model/a;

    .line 118
    return-void
.end method
