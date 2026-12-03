.class public Lcom/chartboost/sdk/Tracking/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final a:Ljava/lang/String;

.field private static i:Lcom/chartboost/sdk/Tracking/a;

.field private static j:Z


# instance fields
.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Lorg/json/JSONArray;

.field private e:J

.field private f:J

.field private g:J

.field private h:Lcom/chartboost/sdk/Libraries/g;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    const-class v0, Lcom/chartboost/sdk/Tracking/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/Tracking/a;->a:Ljava/lang/String;

    .line 56
    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/Tracking/a;->j:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .prologue
    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chartboost/sdk/Tracking/a;->g:J

    .line 63
    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->p()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->c:Ljava/lang/String;

    .line 64
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->d:Lorg/json/JSONArray;

    .line 65
    new-instance v0, Lcom/chartboost/sdk/Libraries/g;

    const-string v1, "CBSessionDirectory"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/g;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->h:Lcom/chartboost/sdk/Libraries/g;

    .line 66
    return-void
.end method

.method public static a()Lcom/chartboost/sdk/Tracking/a;
    .locals 2

    .prologue
    .line 69
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_1

    .line 70
    const-class v1, Lcom/chartboost/sdk/Chartboost;

    monitor-enter v1

    .line 71
    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 72
    new-instance v0, Lcom/chartboost/sdk/Tracking/a;

    invoke-direct {v0}, Lcom/chartboost/sdk/Tracking/a;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    .line 74
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    :cond_1
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    return-object v0

    .line 74
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private static a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .prologue
    .line 709
    if-eqz p0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    const-string p0, ""

    goto :goto_0
.end method

.method public static a(I)Ljava/lang/String;
    .locals 1

    .prologue
    .line 705
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static a(Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 91
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 100
    :goto_0
    return-void

    .line 93
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "session"

    const-string v7, "session"

    move-object v2, p0

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 290
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 299
    :goto_0
    return-void

    .line 292
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "start"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v5, v4

    move-object v6, v4

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 372
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 381
    :goto_0
    return-void

    .line 374
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "playback-start"

    invoke-static {p2}, Lcom/chartboost/sdk/Tracking/a;->a(I)Ljava/lang/String;

    move-result-object v4

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 241
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 250
    :goto_0
    return-void

    .line 243
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "ad-error"

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1
    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v4, ""

    goto :goto_1
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 182
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 191
    :goto_0
    return-void

    .line 184
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "ad-show"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    .prologue
    .line 206
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 216
    :goto_0
    return-void

    .line 208
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "ad-click"

    invoke-static {p3}, Lcom/chartboost/sdk/Tracking/a;->a(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 8

    .prologue
    .line 419
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 428
    :goto_0
    return-void

    .line 421
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "install-click"

    invoke-static {p3}, Lcom/chartboost/sdk/Tracking/a;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p4}, Lcom/chartboost/sdk/Tracking/a;->a(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    .line 302
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 311
    :goto_0
    return-void

    .line 304
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "failure"

    const/4 v6, 0x0

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9

    .prologue
    .line 437
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 441
    :goto_0
    return-void

    .line 439
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v8, "system"

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v8}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 8

    .prologue
    .line 134
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 143
    :goto_0
    return-void

    .line 136
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "ad-get"

    invoke-static {p2}, Lcom/chartboost/sdk/Tracking/a;->b(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "single"

    const/4 v6, 0x0

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static b(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 701
    if-eqz p0, :cond_0

    const-string v0, "1"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "0"

    goto :goto_0
.end method

.method public static b()V
    .locals 1

    .prologue
    .line 86
    const-string v0, "start"

    invoke-static {v0}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;)V

    .line 87
    const-string v0, "did-become-active"

    invoke-static {v0}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;)V

    .line 88
    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 338
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 347
    :goto_0
    return-void

    .line 340
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "confirmation-show"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v5, v4

    move-object v6, v4

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 395
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 404
    :goto_0
    return-void

    .line 397
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "close-show"

    invoke-static {p2}, Lcom/chartboost/sdk/Tracking/a;->a(I)Ljava/lang/String;

    move-result-object v4

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 194
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 203
    :goto_0
    return-void

    .line 196
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "ad-click"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 170
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 179
    :goto_0
    return-void

    .line 172
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "ad-loaded"

    invoke-static {p2}, Lcom/chartboost/sdk/Tracking/a;->b(Z)Ljava/lang/String;

    move-result-object v4

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 361
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 370
    :goto_0
    return-void

    .line 363
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "replay"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v5, v4

    move-object v6, v4

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 230
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 239
    :goto_0
    return-void

    .line 232
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "ad-close"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 349
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 358
    :goto_0
    return-void

    .line 351
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "confirmation-dismiss"

    invoke-static {p2}, Lcom/chartboost/sdk/Tracking/a;->b(Z)Ljava/lang/String;

    move-result-object v4

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static d()V
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 254
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 263
    :goto_0
    return-void

    .line 256
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "video-prefetcher"

    const-string v2, "begin"

    const-string v7, "system"

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 383
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 392
    :goto_0
    return-void

    .line 385
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "playback-stop"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v5, v4

    move-object v6, v4

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 314
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 323
    :goto_0
    return-void

    .line 316
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "success"

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 407
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 416
    :goto_0
    return-void

    .line 409
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "controls-toggle"

    invoke-static {p2}, Lcom/chartboost/sdk/Tracking/a;->b(Z)Ljava/lang/String;

    move-result-object v4

    const-string v7, "system"

    move-object v2, p0

    move-object v3, p1

    move-object v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static e()V
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 278
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 287
    :goto_0
    return-void

    .line 280
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "video-prefetcher"

    const-string v7, "system"

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    move-object v6, v2

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .prologue
    const/4 v4, 0x0

    .line 326
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 335
    :goto_0
    return-void

    .line 328
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v7, "system"

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, v4

    move-object v6, v4

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static i()Z
    .locals 1

    .prologue
    .line 565
    sget-boolean v0, Lcom/chartboost/sdk/Tracking/a;->j:Z

    return v0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/av;
    .locals 5

    .prologue
    .line 609
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "/api/track"

    const-string v2, "https://live.chartboost.com"

    const-class v3, Lcom/chartboost/sdk/Tracking/a;

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    const-string v1, "track"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 611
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

    .line 613
    sget-object v1, Lcom/chartboost/sdk/impl/k$a;->a:Lcom/chartboost/sdk/impl/k$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/k$a;)V

    .line 614
    return-object v0
.end method

.method public a(JJ)V
    .locals 3

    .prologue
    .line 596
    invoke-static {}, Lcom/chartboost/sdk/Libraries/e$a;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 597
    const-string v1, "start_timestamp"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 598
    const-string v1, "timestamp"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 599
    const-string v1, "session_id"

    iget-object v2, p0, Lcom/chartboost/sdk/Tracking/a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 600
    iget-object v1, p0, Lcom/chartboost/sdk/Tracking/a;->h:Lcom/chartboost/sdk/Libraries/g;

    const-string v2, "cb_previous_session_info"

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    .line 601
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .prologue
    .line 450
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 454
    :goto_0
    return-void

    .line 452
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 12

    .prologue
    .line 465
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    .line 466
    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getTrackingLevels()Lorg/json/JSONObject;

    move-result-object v2

    .line 467
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 468
    if-eqz v2, :cond_1

    move-object/from16 v0, p8

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 469
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 470
    iget-wide v6, p0, Lcom/chartboost/sdk/Tracking/a;->e:J

    sub-long v6, v4, v6

    .line 471
    iget-wide v8, p0, Lcom/chartboost/sdk/Tracking/a;->g:J

    sub-long/2addr v4, v8

    .line 474
    :try_start_0
    const-string v2, "event"

    invoke-static {p1}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 475
    const-string v2, "kingdom"

    invoke-static {p2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 476
    const-string v2, "phylum"

    invoke-static {p3}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 477
    const-string v2, "class"

    invoke-static/range {p4 .. p4}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 478
    const-string v2, "family"

    invoke-static/range {p5 .. p5}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 479
    const-string v2, "genus"

    invoke-static/range {p6 .. p6}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 480
    const-string v2, "meta"

    invoke-static/range {p7 .. p7}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 481
    const-string v2, "clientTimestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    div-long/2addr v8, v10

    invoke-virtual {v3, v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 482
    const-string v2, "session_id"

    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->l()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 483
    const-string v2, "totalSessionTime"

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v3, v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 484
    const-string v2, "currentSessionTime"

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-virtual {v3, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 488
    :goto_0
    monitor-enter p0

    .line 489
    :try_start_1
    iget-object v2, p0, Lcom/chartboost/sdk/Tracking/a;->d:Lorg/json/JSONArray;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 490
    invoke-static {}, Lcom/chartboost/sdk/Libraries/e$a;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    .line 491
    const-string v3, "events"

    iget-object v4, p0, Lcom/chartboost/sdk/Tracking/a;->d:Lorg/json/JSONArray;

    invoke-virtual {v2, v3, v4}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 492
    sget-object v3, Lcom/chartboost/sdk/Tracking/a;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "###Writing"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p1}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "to tracking cache dir"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 493
    iget-object v3, p0, Lcom/chartboost/sdk/Tracking/a;->h:Lcom/chartboost/sdk/Libraries/g;

    iget-object v4, p0, Lcom/chartboost/sdk/Tracking/a;->c:Ljava/lang/String;

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    .line 494
    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->k()V

    .line 496
    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->f()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 497
    sget-object v2, Lcom/chartboost/sdk/Tracking/a;->a:Ljava/lang/String;

    const-string v3, "### Got enough track events sending to server..."

    invoke-static {v2, v3}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 498
    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->p()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/chartboost/sdk/Tracking/a;->c:Ljava/lang/String;

    .line 499
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iput-object v2, p0, Lcom/chartboost/sdk/Tracking/a;->d:Lorg/json/JSONArray;

    .line 500
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chartboost/sdk/impl/az;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    .line 501
    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/az;->d()V

    .line 503
    :cond_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 505
    :cond_1
    return-void

    .line 485
    :catch_0
    move-exception v2

    .line 486
    sget-object v4, Lcom/chartboost/sdk/Tracking/a;->a:Ljava/lang/String;

    const-string v5, "error creating json"

    invoke-static {v4, v5, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 503
    :catchall_0
    move-exception v2

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2
.end method

.method public a(Z)V
    .locals 9

    .prologue
    .line 108
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    .line 125
    :goto_0
    return-void

    .line 110
    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Libraries/e$a;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v7

    .line 112
    :try_start_0
    const-string v0, "complete"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 113
    sget-object v0, Lcom/chartboost/sdk/Tracking/a;->i:Lcom/chartboost/sdk/Tracking/a;

    const-string v1, "session"

    const-string v2, "end"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v7}, Lcom/chartboost/sdk/Libraries/e$a;->e()Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "session"

    invoke-virtual/range {v0 .. v8}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 121
    const-string v0, "did-become-active"

    invoke-static {v0}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 122
    :catch_0
    move-exception v0

    .line 123
    sget-object v1, Lcom/chartboost/sdk/Tracking/a;->a:Ljava/lang/String;

    const-string v2, "error creating json"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public b(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 713
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 714
    const/4 v0, 0x1

    .line 715
    :goto_0
    return v0

    :cond_0
    const-string v0, "cb_previous_session_info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public c()V
    .locals 1

    .prologue
    .line 104
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Tracking/a;->a(Z)V

    .line 105
    return-void
.end method

.method public f()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 512
    iget-object v1, p0, Lcom/chartboost/sdk/Tracking/a;->d:Lorg/json/JSONArray;

    if-eqz v1, :cond_0

    .line 513
    iget-object v1, p0, Lcom/chartboost/sdk/Tracking/a;->d:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v2, 0x32

    if-lt v1, v2, :cond_0

    const/4 v0, 0x1

    .line 515
    :cond_0
    return v0
.end method

.method public g()Ljava/lang/String;
    .locals 4

    .prologue
    .line 522
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 525
    :try_start_0
    const-string v1, "startTime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 526
    const-string v1, "deviceID"

    invoke-static {}, Lcom/chartboost/sdk/Libraries/c;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 527
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/b;->b([B)Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 532
    :goto_0
    return-object v0

    .line 528
    :catch_0
    move-exception v0

    move-object v1, v0

    .line 529
    new-instance v0, Ljava/lang/Long;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v0, v2, v3}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {v0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v0

    .line 530
    sget-object v2, Lcom/chartboost/sdk/Tracking/a;->a:Ljava/lang/String;

    const-string v3, "error json"

    invoke-static {v2, v3, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public h()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 539
    .line 540
    iget-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->h:Lcom/chartboost/sdk/Libraries/g;

    const-string v1, "cb_previous_session_info"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 541
    if-eqz v0, :cond_1

    .line 542
    const-string v1, "timestamp"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->h(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/chartboost/sdk/Tracking/a;->f:J

    .line 543
    const-string v1, "start_timestamp"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->h(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/chartboost/sdk/Tracking/a;->e:J

    .line 544
    const-string v1, "session_id"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->b:Ljava/lang/String;

    .line 545
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 547
    iget-wide v2, p0, Lcom/chartboost/sdk/Tracking/a;->f:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x2bf20

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 548
    iget-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 549
    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->k()V

    .line 550
    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/Tracking/a;->j:Z

    .line 562
    :goto_0
    return-void

    .line 555
    :cond_0
    invoke-virtual {p0, v4}, Lcom/chartboost/sdk/Tracking/a;->a(Z)V

    .line 559
    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->j()V

    .line 560
    sput-boolean v4, Lcom/chartboost/sdk/Tracking/a;->j:Z

    goto :goto_0
.end method

.method public j()V
    .locals 3

    .prologue
    .line 572
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 573
    iput-wide v0, p0, Lcom/chartboost/sdk/Tracking/a;->e:J

    .line 574
    iput-wide v0, p0, Lcom/chartboost/sdk/Tracking/a;->f:J

    .line 575
    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->g()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/chartboost/sdk/Tracking/a;->b:Ljava/lang/String;

    .line 576
    invoke-virtual {p0, v0, v1, v0, v1}, Lcom/chartboost/sdk/Tracking/a;->a(JJ)V

    .line 579
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 580
    const-string v1, "cbPrefSessionCount"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 581
    add-int/lit8 v1, v1, 0x1

    .line 582
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 583
    const-string v2, "cbPrefSessionCount"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 584
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 585
    return-void
.end method

.method public k()V
    .locals 4

    .prologue
    .line 591
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 592
    iget-wide v2, p0, Lcom/chartboost/sdk/Tracking/a;->e:J

    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/chartboost/sdk/Tracking/a;->a(JJ)V

    .line 593
    return-void
.end method

.method public l()Ljava/lang/String;
    .locals 1

    .prologue
    .line 626
    iget-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public m()Lcom/chartboost/sdk/Libraries/g;
    .locals 1

    .prologue
    .line 644
    iget-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->h:Lcom/chartboost/sdk/Libraries/g;

    return-object v0
.end method

.method public n()Lorg/json/JSONArray;
    .locals 1

    .prologue
    .line 648
    iget-object v0, p0, Lcom/chartboost/sdk/Tracking/a;->d:Lorg/json/JSONArray;

    return-object v0
.end method

.method public o()J
    .locals 2

    .prologue
    .line 658
    iget-wide v0, p0, Lcom/chartboost/sdk/Tracking/a;->e:J

    return-wide v0
.end method

.method public p()Ljava/lang/String;
    .locals 4

    .prologue
    .line 687
    new-instance v0, Ljava/lang/Long;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v0, v2, v3}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {v0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 622
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Session [ startTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->o()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sessionEvents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Tracking/a;->n()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
