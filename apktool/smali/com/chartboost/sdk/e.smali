.class final Lcom/chartboost/sdk/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static a:Lcom/chartboost/sdk/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 14
    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method private static a()Lcom/chartboost/sdk/e;
    .locals 1

    .prologue
    .line 17
    sget-object v0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/e;

    if-nez v0, :cond_0

    .line 18
    new-instance v0, Lcom/chartboost/sdk/e;

    invoke-direct {v0}, Lcom/chartboost/sdk/e;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/e;

    .line 19
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/e;

    return-object v0
.end method

.method protected static a(Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V
    .locals 4

    .prologue
    .line 53
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "api/more"

    const-string v2, "https://www.chartboost.com"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v1, "format"

    const-string v2, "data"

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 55
    invoke-static {}, Lcom/chartboost/sdk/e;->a()Lcom/chartboost/sdk/e;

    move-result-object v1

    invoke-direct {v1, v0, p0}, Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V

    .line 56
    return-void
.end method

.method private a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V
    .locals 1

    .prologue
    .line 59
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getValidContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/av;->b(Landroid/content/Context;)V

    .line 60
    new-instance v0, Lcom/chartboost/sdk/e$1;

    invoke-direct {v0, p0, p2}, Lcom/chartboost/sdk/e$1;-><init>(Lcom/chartboost/sdk/e;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/ay$c;)V

    .line 74
    return-void
.end method

.method protected static a(Ljava/lang/String;ILcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V
    .locals 6

    .prologue
    const/16 v0, 0xa

    const/4 v5, 0x1

    .line 35
    new-instance v1, Lcom/chartboost/sdk/impl/av;

    const-string v2, "api/get_batch"

    const-string v3, "https://www.chartboost.com"

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string v2, "raw"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 37
    const-string v2, "cache"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 38
    if-eqz p0, :cond_0

    .line 39
    const-string v2, "location"

    invoke-virtual {v1, v2, p0}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 40
    :cond_0
    if-le p1, v0, :cond_1

    move p1, v0

    .line 42
    :cond_1
    const-string v0, "amount"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 43
    invoke-static {}, Lcom/chartboost/sdk/e;->a()Lcom/chartboost/sdk/e;

    move-result-object v0

    invoke-direct {v0, v1, p2}, Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V

    .line 44
    return-void
.end method

.method protected static a(Ljava/lang/String;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 26
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "api/get"

    const-string v2, "https://www.chartboost.com"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v1, "raw"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 28
    const-string v1, "cache"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 29
    if-eqz p0, :cond_0

    .line 30
    const-string v1, "location"

    invoke-virtual {v0, v1, p0}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 31
    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/e;->a()Lcom/chartboost/sdk/e;

    move-result-object v1

    invoke-direct {v1, v0, p1}, Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V

    .line 32
    return-void
.end method

.method protected static b(Ljava/lang/String;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V
    .locals 4

    .prologue
    .line 47
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "api/show"

    const-string v2, "https://www.chartboost.com"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    const-string v1, "ad_id"

    invoke-virtual {v0, v1, p0}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 49
    invoke-static {}, Lcom/chartboost/sdk/e;->a()Lcom/chartboost/sdk/e;

    move-result-object v1

    invoke-direct {v1, v0, p1}, Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V

    .line 50
    return-void
.end method
