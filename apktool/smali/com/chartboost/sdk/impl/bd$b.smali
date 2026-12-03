.class Lcom/chartboost/sdk/impl/bd$b;
.super Lcom/chartboost/sdk/impl/k;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/chartboost/sdk/impl/k",
        "<TT;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bd;

.field private b:Ljava/lang/String;

.field private c:J

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/bd;ILjava/lang/String;Lcom/chartboost/sdk/impl/bd$c;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lcom/chartboost/sdk/impl/bd$c",
            "<*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 257
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bd$b;->a:Lcom/chartboost/sdk/impl/bd;

    .line 258
    invoke-direct {p0, p2, p3, p4}, Lcom/chartboost/sdk/impl/k;-><init>(ILjava/lang/String;Lcom/chartboost/sdk/impl/m$a;)V

    .line 259
    iput-object p5, p0, Lcom/chartboost/sdk/impl/bd$b;->b:Ljava/lang/String;

    .line 260
    iput-object p3, p0, Lcom/chartboost/sdk/impl/bd$b;->d:Ljava/lang/String;

    .line 261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/bd$b;->c:J

    .line 262
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bd$b;)J
    .locals 2

    .prologue
    .line 253
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/bd$b;->c:J

    return-wide v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bd$b;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 253
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd$b;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/bd$b;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 253
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd$b;->d:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method protected a(Lcom/chartboost/sdk/impl/i;)Lcom/chartboost/sdk/impl/m;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/i;",
            ")",
            "Lcom/chartboost/sdk/impl/m",
            "<TT;>;"
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 271
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "####### parseNetworkResponse for Video Download"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    if-eqz p1, :cond_0

    .line 273
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/chartboost/sdk/impl/bd$b;->c:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 274
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd$b;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$b;->d:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lcom/chartboost/sdk/Tracking/a;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->d()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parseNetworkResponse: Storing video in cache"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$b;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd$b;->a:Lcom/chartboost/sdk/impl/bd;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bd;->a(Lcom/chartboost/sdk/impl/bd;)Lcom/chartboost/sdk/Libraries/g;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd$b;->b:Ljava/lang/String;

    iget-object v2, p1, Lcom/chartboost/sdk/impl/i;->b:[B

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;[B)V

    .line 277
    const-string v0, "cache"

    const-string v1, "hit"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$b;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    :cond_0
    invoke-static {v4, v4}, Lcom/chartboost/sdk/impl/m;->a(Ljava/lang/Object;Lcom/chartboost/sdk/impl/b$a;)Lcom/chartboost/sdk/impl/m;

    move-result-object v0

    return-object v0
.end method

.method protected b(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 266
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "####### deliverResponse for Video Dwonload"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    return-void
.end method

.method public s()Lcom/chartboost/sdk/impl/k$a;
    .locals 1

    .prologue
    .line 284
    sget-object v0, Lcom/chartboost/sdk/impl/k$a;->a:Lcom/chartboost/sdk/impl/k$a;

    return-object v0
.end method
