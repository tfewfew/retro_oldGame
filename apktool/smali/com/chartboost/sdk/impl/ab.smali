.class public Lcom/chartboost/sdk/impl/ab;
.super Lcom/chartboost/sdk/b;
.source "SourceFile"


# static fields
.field private static d:Lcom/chartboost/sdk/impl/ab;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .prologue
    .line 26
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/b;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    .line 27
    return-void
.end method

.method public static e()Lcom/chartboost/sdk/impl/ab;
    .locals 1

    .prologue
    .line 33
    sget-object v0, Lcom/chartboost/sdk/impl/ab;->d:Lcom/chartboost/sdk/impl/ab;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Lcom/chartboost/sdk/impl/ab;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/ab;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/ab;->d:Lcom/chartboost/sdk/impl/ab;

    .line 36
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/ab;->d:Lcom/chartboost/sdk/impl/ab;

    return-object v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;
    .locals 3

    .prologue
    .line 41
    new-instance v0, Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->a:Lcom/chartboost/sdk/Model/a$c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, p1, v2}, Lcom/chartboost/sdk/Model/a;-><init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V

    return-object v0
.end method

.method protected c()Lcom/chartboost/sdk/b$a;
    .locals 1

    .prologue
    .line 54
    new-instance v0, Lcom/chartboost/sdk/impl/ab$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ab$1;-><init>(Lcom/chartboost/sdk/impl/ab;)V

    return-object v0
.end method

.method protected d(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/av;
    .locals 4

    .prologue
    .line 46
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "/interstitial/get"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    sget-object v1, Lcom/chartboost/sdk/impl/k$a;->c:Lcom/chartboost/sdk/impl/k$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/k$a;)V

    .line 48
    sget-object v1, Lcom/chartboost/sdk/Model/b;->b:Lcom/chartboost/sdk/Libraries/f$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/f$a;)V

    .line 49
    return-object v0
.end method

.method protected j(Lcom/chartboost/sdk/Model/a;)V
    .locals 5

    .prologue
    const/4 v0, 0x1

    .line 125
    new-instance v1, Lcom/chartboost/sdk/impl/av;

    const-string v2, "/interstitial/show"

    const/4 v3, 0x0

    const-string v4, "main"

    invoke-direct {v1, v2, v3, v4}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 127
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ab;->d()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/av;->b(Landroid/content/Context;)V

    .line 129
    if-eqz p1, :cond_0

    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    if-eqz v2, :cond_0

    .line 131
    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "deep-link"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 132
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 133
    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Model/a;->a(Ljava/lang/String;)Z

    move-result v2

    .line 134
    const-string v3, "retarget_reinstall"

    if-nez v2, :cond_2

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 138
    :cond_0
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "ad_id"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 140
    if-eqz v0, :cond_1

    .line 141
    const-string v2, "ad_id"

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 142
    :cond_1
    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/av;->j()V

    .line 143
    const-string v0, "interstitial"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    return-void

    .line 134
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method
