.class public final Lcom/chartboost/sdk/CBPreferences;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile p:Lcom/chartboost/sdk/CBPreferences;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Lcom/chartboost/sdk/ChartboostDelegate;

.field private e:I

.field private f:Z

.field private g:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field private h:Z

.field private i:Z

.field private j:Z

.field private k:Ljava/lang/String;

.field private l:Lcom/chartboost/sdk/Chartboost;

.field private m:Ljava/lang/String;

.field private n:Landroid/content/SharedPreferences;

.field private o:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 55
    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/CBPreferences;->p:Lcom/chartboost/sdk/CBPreferences;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/16 v0, 0x7530

    iput v0, p0, Lcom/chartboost/sdk/CBPreferences;->e:I

    .line 43
    iput-boolean v1, p0, Lcom/chartboost/sdk/CBPreferences;->f:Z

    .line 46
    iput-boolean v1, p0, Lcom/chartboost/sdk/CBPreferences;->i:Z

    .line 47
    iput-boolean v1, p0, Lcom/chartboost/sdk/CBPreferences;->j:Z

    .line 48
    iput-object v2, p0, Lcom/chartboost/sdk/CBPreferences;->k:Ljava/lang/String;

    .line 49
    iput-object v2, p0, Lcom/chartboost/sdk/CBPreferences;->l:Lcom/chartboost/sdk/Chartboost;

    .line 50
    iput-object v2, p0, Lcom/chartboost/sdk/CBPreferences;->m:Ljava/lang/String;

    .line 51
    iput-object v2, p0, Lcom/chartboost/sdk/CBPreferences;->n:Landroid/content/SharedPreferences;

    .line 53
    iput-boolean v1, p0, Lcom/chartboost/sdk/CBPreferences;->o:Z

    .line 59
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->l:Lcom/chartboost/sdk/Chartboost;

    .line 60
    return-void
.end method

.method private a()Landroid/content/SharedPreferences;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->n:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 64
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->n:Landroid/content/SharedPreferences;

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->n:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public static getInstance()Lcom/chartboost/sdk/CBPreferences;
    .locals 1

    .prologue
    .line 75
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    .line 77
    sget-object v0, Lcom/chartboost/sdk/CBPreferences;->p:Lcom/chartboost/sdk/CBPreferences;

    if-nez v0, :cond_0

    .line 78
    new-instance v0, Lcom/chartboost/sdk/CBPreferences;

    invoke-direct {v0}, Lcom/chartboost/sdk/CBPreferences;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/CBPreferences;->p:Lcom/chartboost/sdk/CBPreferences;

    .line 80
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/CBPreferences;->p:Lcom/chartboost/sdk/CBPreferences;

    return-object v0
.end method


# virtual methods
.method protected a(Lcom/chartboost/sdk/Chartboost$a;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 378
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "/api/config"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 380
    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/impl/av;->b(Z)V

    .line 381
    sget-object v1, Lcom/chartboost/sdk/impl/k$a;->c:Lcom/chartboost/sdk/impl/k$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/k$a;)V

    .line 382
    const/4 v1, 0x1

    new-array v1, v1, [Lcom/chartboost/sdk/Libraries/f$k;

    const-string v2, "status"

    sget-object v3, Lcom/chartboost/sdk/Libraries/a;->a:Lcom/chartboost/sdk/Libraries/f$a;

    invoke-static {v2, v3}, Lcom/chartboost/sdk/Libraries/f;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$k;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/f;->a([Lcom/chartboost/sdk/Libraries/f$k;)Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/f$a;)V

    .line 384
    new-instance v1, Lcom/chartboost/sdk/CBPreferences$1;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/sdk/CBPreferences$1;-><init>(Lcom/chartboost/sdk/CBPreferences;Lcom/chartboost/sdk/Chartboost$a;)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/ay$c;)V

    .line 404
    return-void
.end method

.method protected a(Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 8

    .prologue
    .line 352
    if-eqz p1, :cond_7

    .line 353
    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->f()Ljava/util/Map;

    move-result-object v2

    .line 354
    if-eqz v2, :cond_7

    .line 355
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 356
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 357
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 358
    instance-of v5, v1, Ljava/lang/String;

    if-eqz v5, :cond_1

    .line 359
    check-cast v1, Ljava/lang/String;

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 360
    :cond_1
    instance-of v5, v1, Ljava/lang/Integer;

    if-eqz v5, :cond_2

    .line 361
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 362
    :cond_2
    instance-of v5, v1, Ljava/lang/Float;

    if-eqz v5, :cond_3

    .line 363
    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 364
    :cond_3
    instance-of v5, v1, Ljava/lang/Long;

    if-eqz v5, :cond_4

    .line 365
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-interface {v3, v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 366
    :cond_4
    instance-of v5, v1, Ljava/lang/Boolean;

    if-eqz v5, :cond_5

    .line 367
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 368
    :cond_5
    if-eqz v1, :cond_0

    .line 369
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 372
    :cond_6
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 375
    :cond_7
    return-void
.end method

.method public getAnimationsOff()Z
    .locals 1

    .prologue
    .line 235
    iget-boolean v0, p0, Lcom/chartboost/sdk/CBPreferences;->j:Z

    return v0
.end method

.method public getAppID()Ljava/lang/String;
    .locals 3

    .prologue
    .line 118
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "appId"

    iget-object v2, p0, Lcom/chartboost/sdk/CBPreferences;->a:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->a:Ljava/lang/String;

    .line 119
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getAppPublicKey()Ljava/lang/String;
    .locals 3

    .prologue
    .line 144
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "appPublicKey"

    iget-object v2, p0, Lcom/chartboost/sdk/CBPreferences;->c:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->c:Ljava/lang/String;

    .line 145
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getAppSignature()Ljava/lang/String;
    .locals 3

    .prologue
    .line 131
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "appSignature"

    iget-object v2, p0, Lcom/chartboost/sdk/CBPreferences;->b:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->b:Ljava/lang/String;

    .line 132
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getCustomID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 340
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->m:Ljava/lang/String;

    return-object v0
.end method

.method public getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;
    .locals 1

    .prologue
    .line 176
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->d:Lcom/chartboost/sdk/ChartboostDelegate;

    return-object v0
.end method

.method public getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;
    .locals 3

    .prologue
    .line 291
    iget-boolean v0, p0, Lcom/chartboost/sdk/CBPreferences;->h:Z

    if-nez v0, :cond_0

    .line 292
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_0:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    .line 304
    :goto_0
    return-object v0

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->l:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->c(Landroid/content/Context;)Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    .line 295
    invoke-virtual {p0}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v1

    .line 297
    sget-object v2, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq v1, v2, :cond_1

    if-ne v1, v0, :cond_2

    .line 298
    :cond_1
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_0:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0

    .line 299
    :cond_2
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v2

    if-ne v1, v2, :cond_3

    .line 300
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_90:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0

    .line 301
    :cond_3
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate180()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    if-ne v1, v0, :cond_4

    .line 302
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_180:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0

    .line 304
    :cond_4
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_270:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    goto :goto_0
.end method

.method public getIgnoreErrors()Z
    .locals 1

    .prologue
    .line 213
    iget-boolean v0, p0, Lcom/chartboost/sdk/CBPreferences;->i:Z

    return v0
.end method

.method public getImpressionsUseActivities()Z
    .locals 1

    .prologue
    .line 191
    iget-boolean v0, p0, Lcom/chartboost/sdk/CBPreferences;->f:Z

    return v0
.end method

.method public getLoggingLevel()Lcom/chartboost/sdk/Libraries/CBLogging$Level;
    .locals 1

    .prologue
    .line 336
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBLogging;->a:Lcom/chartboost/sdk/Libraries/CBLogging$Level;

    return-object v0
.end method

.method public getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 2

    .prologue
    .line 273
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->l:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 274
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling getOrientation()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 276
    :cond_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/CBPreferences;->h:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->g:Lcom/chartboost/sdk/Libraries/CBOrientation;

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq v0, v1, :cond_1

    .line 277
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->g:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 279
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->l:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->c(Landroid/content/Context;)Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    goto :goto_0
.end method

.method public getTimeout()I
    .locals 1

    .prologue
    .line 89
    iget v0, p0, Lcom/chartboost/sdk/CBPreferences;->e:I

    return v0
.end method

.method public getTrackingLevels()Lorg/json/JSONObject;
    .locals 4

    .prologue
    .line 310
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "trackingLevels"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 311
    const/4 v1, 0x0

    .line 313
    :try_start_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 314
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 318
    :goto_0
    return-object v0

    .line 315
    :catch_0
    move-exception v0

    .line 316
    const-string v2, "preferences"

    const-string v3, "error creating json"

    invoke-static {v2, v3, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    move-object v0, v1

    goto :goto_0
.end method

.method public getUserAgentSuffix()Ljava/lang/String;
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->k:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences;->k:Ljava/lang/String;

    goto :goto_0
.end method

.method public setAnimationsOff(Z)V
    .locals 0
    .param p1, "animationsOff"    # Z

    .prologue
    .line 243
    iput-boolean p1, p0, Lcom/chartboost/sdk/CBPreferences;->j:Z

    .line 244
    return-void
.end method

.method public setAppID(Ljava/lang/String;)V
    .locals 2
    .param p1, "appId"    # Ljava/lang/String;

    .prologue
    .line 125
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences;->a:Ljava/lang/String;

    .line 126
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "appId"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 127
    return-void
.end method

.method public setAppPublicKey(Ljava/lang/String;)V
    .locals 2
    .param p1, "appPublicKey"    # Ljava/lang/String;

    .prologue
    .line 152
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences;->c:Ljava/lang/String;

    .line 153
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "appPublicKey"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 172
    return-void
.end method

.method public setAppSignature(Ljava/lang/String;)V
    .locals 2
    .param p1, "appSignature"    # Ljava/lang/String;

    .prologue
    .line 138
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences;->b:Ljava/lang/String;

    .line 139
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "appSignature"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 140
    return-void
.end method

.method public setCustomID(Ljava/lang/String;)V
    .locals 0
    .param p1, "customID"    # Ljava/lang/String;

    .prologue
    .line 344
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences;->m:Ljava/lang/String;

    .line 345
    return-void
.end method

.method public setDelegate(Lcom/chartboost/sdk/ChartboostDelegate;)V
    .locals 0
    .param p1, "delegate"    # Lcom/chartboost/sdk/ChartboostDelegate;

    .prologue
    .line 182
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences;->d:Lcom/chartboost/sdk/ChartboostDelegate;

    .line 183
    return-void
.end method

.method public setIgnoreErrors(Z)V
    .locals 0
    .param p1, "ignoreErrors"    # Z

    .prologue
    .line 226
    iput-boolean p1, p0, Lcom/chartboost/sdk/CBPreferences;->i:Z

    .line 227
    return-void
.end method

.method public setImpressionsUseActivities(Z)V
    .locals 0
    .param p1, "impressionsUseActivities"    # Z

    .prologue
    .line 205
    iput-boolean p1, p0, Lcom/chartboost/sdk/CBPreferences;->f:Z

    .line 206
    return-void
.end method

.method public setLoggingLevel(Lcom/chartboost/sdk/Libraries/CBLogging$Level;)V
    .locals 0
    .param p1, "lvl"    # Lcom/chartboost/sdk/Libraries/CBLogging$Level;

    .prologue
    .line 329
    sput-object p1, Lcom/chartboost/sdk/Libraries/CBLogging;->a:Lcom/chartboost/sdk/Libraries/CBLogging$Level;

    .line 330
    return-void
.end method

.method public setOrientation(Lcom/chartboost/sdk/Libraries/CBOrientation;)V
    .locals 3
    .param p1, "_orientation"    # Lcom/chartboost/sdk/Libraries/CBOrientation;

    .prologue
    const/4 v0, 0x1

    .line 257
    iget-boolean v1, p0, Lcom/chartboost/sdk/CBPreferences;->o:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/CBPreferences;->l:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/CBPreferences;->l:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v2, 0xe

    if-lt v1, v2, :cond_0

    .line 259
    iput-boolean v0, p0, Lcom/chartboost/sdk/CBPreferences;->o:Z

    .line 260
    const-string v1, "The CBPreferences.setOrientation method is not supported when you set your app\'s targetSdkVersion to 14 or higher in your Android Manifest."

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/String;)V

    .line 264
    :cond_0
    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq p1, v1, :cond_1

    :goto_0
    iput-boolean v0, p0, Lcom/chartboost/sdk/CBPreferences;->h:Z

    .line 265
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences;->g:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 266
    return-void

    .line 264
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setTimeout(I)V
    .locals 0
    .param p1, "timeout"    # I

    .prologue
    .line 97
    iput p1, p0, Lcom/chartboost/sdk/CBPreferences;->e:I

    .line 98
    return-void
.end method

.method public setTrackingLevels(Lorg/json/JSONObject;)V
    .locals 3
    .param p1, "trackingLevels"    # Lorg/json/JSONObject;

    .prologue
    .line 322
    invoke-direct {p0}, Lcom/chartboost/sdk/CBPreferences;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "trackingLevels"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 323
    return-void
.end method

.method public setUserAgentSuffix(Ljava/lang/String;)V
    .locals 0
    .param p1, "framework"    # Ljava/lang/String;

    .prologue
    .line 106
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences;->k:Ljava/lang/String;

    .line 107
    return-void
.end method
