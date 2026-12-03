.class public Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;,
        Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;,
        Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;,
        Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;
    }
.end annotation


# static fields
.field private static a:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;


# instance fields
.field private b:Lcom/chartboost/sdk/Chartboost;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 66
    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;->a:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;->b:Lcom/chartboost/sdk/Chartboost;

    .line 72
    return-void
.end method

.method private declared-synchronized a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V
    .locals 6

    .prologue
    .line 331
    monitor-enter p0

    :try_start_0
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%s%s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "/post-install-event/"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "https://live.chartboost.com"

    const-string v3, "postInstallTracker"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    invoke-virtual {v0, p2, p1}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 334
    const/4 v1, 0x1

    new-array v1, v1, [Lcom/chartboost/sdk/Libraries/f$k;

    const/4 v2, 0x0

    const-string v3, "status"

    sget-object v4, Lcom/chartboost/sdk/Libraries/a;->a:Lcom/chartboost/sdk/Libraries/f$a;

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/f;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$k;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/f;->a([Lcom/chartboost/sdk/Libraries/f$k;)Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/f$a;)V

    .line 336
    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;)V

    .line 337
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 338
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/av;->j()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    monitor-exit p0

    return-void

    .line 331
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static sharedPostInstallTracker()Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;
    .locals 2

    .prologue
    .line 78
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->isSessionStarted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 79
    const/4 v0, 0x0

    .line 88
    :goto_0
    return-object v0

    .line 81
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;->a:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;

    if-nez v0, :cond_2

    .line 82
    const-class v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;

    monitor-enter v1

    .line 83
    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;->a:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;

    if-nez v0, :cond_1

    .line 84
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;

    invoke-direct {v0}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;->a:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;

    .line 86
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    :cond_2
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;->a:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;

    goto :goto_0

    .line 86
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public declared-synchronized trackInAppPurchaseEvent(Ljava/util/EnumMap;Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;)V
    .locals 6
    .param p2, "iapType"    # Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumMap",
            "<",
            "Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;",
            ")V"
        }
    .end annotation

    .prologue
    .line 180
    .local p1, "map":Ljava/util/EnumMap;, "Ljava/util/EnumMap<Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;Ljava/lang/String;>;"
    monitor-enter p0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_ID:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_TITLE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_DESCRIPTION:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_PRICE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_CURRENCY_CODE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 186
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null object is passed. Please pass a valid value object"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 192
    :cond_1
    :try_start_1
    const-string v0, "(\\d+\\.\\d+)|(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 193
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_PRICE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 194
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    .line 195
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 197
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid price object"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 199
    :catch_0
    move-exception v0

    .line 200
    :try_start_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid price object"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 198
    :cond_2
    :try_start_3
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-result v1

    .line 204
    const/4 v0, 0x0

    .line 206
    :try_start_4
    sget-object v2, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->GOOGLE_PLAY:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    if-ne p2, v2, :cond_6

    .line 207
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->GOOGLE_PURCHASE_DATA:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->GOOGLE_PURCHASE_SIGNATURE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 209
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null object is passed for for purchase data or purchase signature"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 211
    :cond_4
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chartboost/sdk/Libraries/e$b;

    const/4 v2, 0x0

    const-string v3, "purchaseData"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->GOOGLE_PURCHASE_DATA:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x1

    const-string v3, "purchaseSignature"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->GOOGLE_PURCHASE_SIGNATURE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-string v3, "type"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->GOOGLE_PLAY:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    invoke-virtual {v4}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->ordinal()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/e;->a([Lcom/chartboost/sdk/Libraries/e$b;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 227
    :cond_5
    :goto_0
    if-nez v0, :cond_9

    .line 228
    const-string v0, "CBPostInstallTracker"

    const-string v1, "Error while parsing the receipt to a JSON Object, "

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 241
    :goto_1
    monitor-exit p0

    return-void

    .line 215
    :cond_6
    :try_start_5
    sget-object v2, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->AMAZON:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    if-ne p2, v2, :cond_5

    .line 216
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->AMAZON_USER_ID:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->AMAZON_PURCHASE_TOKEN:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v0}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 218
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null object is passed for for amazon user id or amazon purchase token"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 220
    :cond_8
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chartboost/sdk/Libraries/e$b;

    const/4 v2, 0x0

    const-string v3, "userID"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->AMAZON_USER_ID:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x1

    const-string v3, "purchaseToken"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->AMAZON_PURCHASE_TOKEN:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-string v3, "type"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->AMAZON:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    invoke-virtual {v4}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->ordinal()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/e;->a([Lcom/chartboost/sdk/Libraries/e$b;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    goto :goto_0

    .line 231
    :cond_9
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v0, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    .line 233
    const/4 v2, 0x6

    new-array v2, v2, [Lcom/chartboost/sdk/Libraries/e$b;

    const/4 v3, 0x0

    const-string v4, "localized-title"

    sget-object v5, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_TITLE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v5}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "localized-description"

    sget-object v5, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_DESCRIPTION:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v5}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "price"

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v1

    aput-object v1, v2, v3

    const/4 v1, 0x3

    const-string v3, "currency"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_CURRENCY_CODE:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v1, 0x4

    const-string v3, "productID"

    sget-object v4, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;->PRODUCT_ID:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPPurchaseInfo;

    invoke-virtual {p1, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v1, 0x5

    const-string v3, "receipt"

    invoke-static {v3, v0}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v0

    aput-object v0, v2, v1

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/e;->a([Lcom/chartboost/sdk/Libraries/e$b;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 239
    const-string v1, "iap"

    invoke-direct {p0, v0, v1}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_1
.end method
