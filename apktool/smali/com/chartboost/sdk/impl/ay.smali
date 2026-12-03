.class public abstract Lcom/chartboost/sdk/impl/ay;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ay$a;,
        Lcom/chartboost/sdk/impl/ay$b;,
        Lcom/chartboost/sdk/impl/ay$d;,
        Lcom/chartboost/sdk/impl/ay$c;
    }
.end annotation


# static fields
.field protected static h:Lcom/chartboost/sdk/Libraries/e$a;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field protected c:Lcom/chartboost/sdk/Libraries/e$a;

.field protected d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected f:Ljava/lang/Object;

.field protected g:Ljava/lang/String;

.field protected i:Lcom/chartboost/sdk/impl/ay$c;

.field protected j:Z

.field protected k:Z

.field protected l:Z

.field protected m:Lcom/chartboost/sdk/Libraries/f$a;

.field protected n:Lcom/chartboost/sdk/CBPreferences;

.field protected o:Ljava/lang/String;

.field protected p:Ljava/lang/String;

.field protected q:Lcom/chartboost/sdk/impl/az;

.field protected r:I

.field protected s:Z

.field protected t:Z

.field protected u:Lcom/chartboost/sdk/impl/k$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 62
    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/impl/ay;->h:Lcom/chartboost/sdk/Libraries/e$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ay;->k:Z

    .line 72
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ay;->l:Z

    .line 75
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->m:Lcom/chartboost/sdk/Libraries/f$a;

    .line 87
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ay;->s:Z

    .line 89
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->t:Z

    .line 91
    sget-object v0, Lcom/chartboost/sdk/impl/k$a;->b:Lcom/chartboost/sdk/impl/k$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->u:Lcom/chartboost/sdk/impl/k$a;

    .line 96
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ay;->a:Ljava/lang/String;

    .line 97
    iput-object p2, p0, Lcom/chartboost/sdk/impl/ay;->o:Ljava/lang/String;

    .line 98
    iput-object p3, p0, Lcom/chartboost/sdk/impl/ay;->p:Ljava/lang/String;

    .line 99
    const-string v0, "POST"

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->g:Ljava/lang/String;

    .line 100
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->n:Lcom/chartboost/sdk/CBPreferences;

    .line 101
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->q:Lcom/chartboost/sdk/impl/az;

    .line 102
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ay;->j:Z

    .line 103
    iput v1, p0, Lcom/chartboost/sdk/impl/ay;->r:I

    .line 104
    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;)V
    .locals 8

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x3

    const/4 v6, 0x0

    .line 163
    const-string v0, "app"

    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getAppID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 165
    const-string v0, "sdk"

    sget-object v2, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 166
    const-string v0, "model"

    const-string v2, "Android Simulator"

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 170
    :goto_0
    const-string v0, "device_type"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 171
    const-string v0, "os"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Android "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 172
    const-string v0, "country"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 173
    const-string v0, "language"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 174
    const-string v0, "sdk"

    const-string v2, "4.1.1"

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 175
    const-string v0, "timestamp"

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 178
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "cbPrefSessionCount"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 179
    const-string v2, "session"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 181
    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Lcom/chartboost/sdk/impl/ax;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ax;->b()Lcom/chartboost/sdk/impl/ax$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ax$b;->ordinal()I

    move-result v0

    .line 182
    sget-object v2, Lcom/chartboost/sdk/impl/ax$b;->c:Lcom/chartboost/sdk/impl/ax$b;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ax$b;->ordinal()I

    move-result v2

    if-eq v0, v2, :cond_0

    .line 183
    const-string v2, "reachability"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 185
    :cond_0
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ay;->b(Landroid/content/Context;)V

    .line 187
    const-string v0, "scale"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 190
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 191
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 193
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 194
    const-string v3, "bundle"

    invoke-virtual {p0, v3, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 195
    const-string v2, "bundle_id"

    invoke-virtual {p0, v2, v0}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 201
    :goto_1
    sget-object v0, Lcom/chartboost/sdk/impl/ay;->h:Lcom/chartboost/sdk/Libraries/e$a;

    if-nez v0, :cond_1

    .line 202
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 203
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v2

    if-eqz v2, :cond_3

    .line 205
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 208
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 209
    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 210
    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 213
    :goto_2
    const/4 v3, 0x5

    new-array v3, v3, [Lcom/chartboost/sdk/Libraries/e$b;

    const-string v4, "carrier-name"

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperatorName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v4

    aput-object v4, v3, v6

    const/4 v4, 0x1

    const-string v5, "mobile-country-code"

    invoke-static {v5, v2}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v2

    aput-object v2, v3, v4

    const/4 v2, 0x2

    const-string v4, "mobile-network-code"

    invoke-static {v4, v1}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v1

    aput-object v1, v3, v2

    const-string v1, "iso-country-code"

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v1

    aput-object v1, v3, v7

    const/4 v1, 0x4

    const-string v2, "phone-type"

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v0

    aput-object v0, v3, v1

    invoke-static {v3}, Lcom/chartboost/sdk/Libraries/e;->a([Lcom/chartboost/sdk/Libraries/e$b;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/ay;->h:Lcom/chartboost/sdk/Libraries/e$a;

    .line 222
    :cond_1
    :goto_3
    const-string v0, "carrier"

    sget-object v1, Lcom/chartboost/sdk/impl/ay;->h:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 223
    const-string v0, "jb"

    sget-boolean v1, Lcom/chartboost/sdk/Libraries/k;->a:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 225
    const-string v0, "custom-id"

    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/CBPreferences;->getCustomID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 227
    return-void

    .line 168
    :cond_2
    const-string v0, "model"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 196
    :catch_0
    move-exception v0

    .line 197
    const-string v2, "CBRequest"

    const-string v3, "Exception raised getting package mager object"

    invoke-static {v2, v3, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_1

    .line 219
    :cond_3
    invoke-static {}, Lcom/chartboost/sdk/Libraries/e$a;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/ay;->h:Lcom/chartboost/sdk/Libraries/e$a;

    goto :goto_3

    :cond_4
    move-object v2, v1

    goto :goto_2
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 151
    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 153
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/f$a;)V
    .locals 2

    .prologue
    .line 362
    invoke-static {p1}, Lcom/chartboost/sdk/Libraries/f;->c(Lcom/chartboost/sdk/Libraries/f$a;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 363
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Validation predicate must be a dictionary style -- either VDictionary, VDictionaryExact, VDictionaryWithValues, or just a list of KV pairs."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 365
    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ay;->m:Lcom/chartboost/sdk/Libraries/f$a;

    .line 366
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/ay$c;)V
    .locals 2

    .prologue
    .line 427
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ay;->b()V

    .line 428
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    .line 429
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->k:Z

    .line 430
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->q:Lcom/chartboost/sdk/impl/az;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    invoke-virtual {v0, p0, v1}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/ay$c;)V

    .line 431
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/ay$d;Lcom/chartboost/sdk/impl/ay$b;)V
    .locals 2

    .prologue
    .line 434
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ay;->b()V

    .line 435
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->k:Z

    .line 436
    new-instance v0, Lcom/chartboost/sdk/impl/ay$a;

    invoke-direct {v0, p1, p2}, Lcom/chartboost/sdk/impl/ay$a;-><init>(Lcom/chartboost/sdk/impl/ay$d;Lcom/chartboost/sdk/impl/ay$b;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    .line 437
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->q:Lcom/chartboost/sdk/impl/az;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    invoke-virtual {v0, p0, v1}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/ay$c;)V

    .line 438
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/k$a;)V
    .locals 0

    .prologue
    .line 381
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ay;->u:Lcom/chartboost/sdk/impl/k$a;

    .line 382
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 377
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ay;->b:Ljava/lang/String;

    .line 378
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .prologue
    .line 133
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    if-nez v0, :cond_0

    .line 134
    invoke-static {}, Lcom/chartboost/sdk/Libraries/e$a;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 136
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 145
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 146
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    .line 147
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    return-void
.end method

.method public a(Z)V
    .locals 0

    .prologue
    .line 346
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ay;->l:Z

    .line 347
    return-void
.end method

.method public varargs a([Lcom/chartboost/sdk/Libraries/f$k;)V
    .locals 1

    .prologue
    .line 369
    invoke-static {p1}, Lcom/chartboost/sdk/Libraries/f;->a([Lcom/chartboost/sdk/Libraries/f$k;)Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->m:Lcom/chartboost/sdk/Libraries/f$a;

    .line 370
    return-void
.end method

.method protected b()V
    .locals 4

    .prologue
    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 108
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    const-string v1, "Accept"

    const-string v2, "application/json"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    const-string v1, "X-Chartboost-Client"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ay;->n:Lcom/chartboost/sdk/CBPreferences;

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/a;->a(Lcom/chartboost/sdk/CBPreferences;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    const-string v1, "X-Chartboost-API"

    const-string v2, "3.4.0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    const-string v1, "X-Chartboost-Client"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ay;->n:Lcom/chartboost/sdk/CBPreferences;

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/a;->a(Lcom/chartboost/sdk/CBPreferences;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    :try_start_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ay;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 117
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->f:Ljava/lang/Object;

    if-nez v0, :cond_1

    .line 118
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->f:Ljava/lang/Object;

    .line 119
    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ay;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->toString()Ljava/lang/String;

    move-result-object v0

    .line 121
    new-instance v1, Lorg/apache/http/entity/StringEntity;

    invoke-direct {v1, v0}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;)V

    .line 122
    new-instance v0, Lorg/apache/http/message/BasicHeader;

    const-string v2, "Content-Type"

    const-string v3, "application/json"

    invoke-direct {v0, v2, v3}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lorg/apache/http/entity/StringEntity;->setContentType(Lorg/apache/http/Header;)V

    .line 123
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ay;->f:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 129
    :cond_2
    :goto_0
    return-void

    .line 125
    :catch_0
    move-exception v0

    .line 126
    const-string v1, "CBRequest"

    const-string v2, "error setting up http headers"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public b(Landroid/content/Context;)V
    .locals 7

    .prologue
    const/4 v2, 0x0

    .line 280
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "w"

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "h"

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 308
    :goto_0
    return-void

    .line 284
    :cond_0
    :try_start_0
    instance-of v1, p1, Landroid/app/Activity;

    if-eqz v1, :cond_4

    .line 285
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    move-object v1, v0

    .line 286
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 287
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 288
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 289
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x9

    if-ge v1, v3, :cond_1

    .line 291
    const/4 v1, 0x0

    iput v1, v4, Landroid/graphics/Rect;->top:I

    .line 293
    :cond_1
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    .line 294
    :try_start_1
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result v1

    move v2, v3

    :goto_1
    move v3, v2

    move v2, v1

    .line 301
    :goto_2
    const-string v1, "window"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    .line 302
    invoke-virtual {v4}, Landroid/view/Display;->getWidth()I

    move-result v1

    .line 303
    if-lez v3, :cond_2

    if-gt v3, v1, :cond_2

    .line 304
    :goto_3
    invoke-virtual {v4}, Landroid/view/Display;->getHeight()I

    move-result v1

    .line 305
    if-lez v2, :cond_3

    if-gt v2, v1, :cond_3

    .line 306
    :goto_4
    const-string v1, "w"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 307
    const-string v1, "h"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 296
    :catch_0
    move-exception v1

    move-object v3, v1

    move v1, v2

    .line 298
    :goto_5
    const-string v4, "CBRequest"

    const-string v5, "Exception getting activity size"

    invoke-static {v4, v5, v3}, Lcom/chartboost/sdk/Libraries/CBLogging;->c(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v1

    .line 303
    goto :goto_3

    :cond_3
    move v2, v1

    .line 305
    goto :goto_4

    .line 296
    :catch_1
    move-exception v1

    move-object v6, v1

    move v1, v3

    move-object v3, v6

    goto :goto_5

    :cond_4
    move v1, v2

    goto :goto_1
.end method

.method public b(Z)V
    .locals 0

    .prologue
    .line 358
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ay;->s:Z

    .line 359
    return-void
.end method

.method public c()V
    .locals 2

    .prologue
    .line 233
    const-string v0, "identity"

    invoke-static {}, Lcom/chartboost/sdk/Libraries/c;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 234
    invoke-static {}, Lcom/chartboost/sdk/Libraries/c;->c()Lcom/chartboost/sdk/Libraries/c$a;

    move-result-object v0

    .line 235
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/c$a;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 236
    const-string v1, "tracking"

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/c$a;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 237
    :cond_0
    return-void
.end method

.method public d()V
    .locals 7

    .prologue
    .line 244
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->n:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getAppID()Ljava/lang/String;

    move-result-object v0

    .line 245
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ay;->n:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v1}, Lcom/chartboost/sdk/CBPreferences;->getAppSignature()Ljava/lang/String;

    move-result-object v1

    .line 246
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%s %s\n%s\n%s"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ay;->g:Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ay;->e()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    aput-object v1, v4, v5

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ay;->f()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 248
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/b;->a([B)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/b;->b([B)Ljava/lang/String;

    move-result-object v1

    .line 249
    const-string v2, "X-Chartboost-App"

    invoke-virtual {p0, v2, v0}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    const-string v0, "X-Chartboost-Signature"

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/ay;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    return-void
.end method

.method public e()Ljava/lang/String;
    .locals 3

    .prologue
    .line 256
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "/"

    .line 257
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, ""

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ay;->d:Ljava/util/Map;

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 258
    return-object v0

    .line 256
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->a:Ljava/lang/String;

    goto :goto_0

    .line 257
    :cond_1
    const-string v1, "/"

    goto :goto_1
.end method

.method public f()Ljava/lang/String;
    .locals 1

    .prologue
    .line 263
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public g()Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    .prologue
    .line 324
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/Libraries/e$a;

    return-object v0
.end method

.method public h()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    .line 330
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Ljava/util/Map;

    return-object v0
.end method

.method public i()Lcom/chartboost/sdk/Libraries/f$a;
    .locals 1

    .prologue
    .line 350
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->m:Lcom/chartboost/sdk/Libraries/f$a;

    return-object v0
.end method

.method public j()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 423
    invoke-virtual {p0, v0, v0}, Lcom/chartboost/sdk/impl/ay;->a(Lcom/chartboost/sdk/impl/ay$d;Lcom/chartboost/sdk/impl/ay$b;)V

    .line 424
    return-void
.end method
