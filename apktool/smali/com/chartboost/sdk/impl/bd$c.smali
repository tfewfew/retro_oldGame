.class Lcom/chartboost/sdk/impl/bd$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/m$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/chartboost/sdk/impl/m$a;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bd;

.field private b:Lcom/chartboost/sdk/impl/bd$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/bd$b",
            "<TT;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/bd;)V
    .locals 0

    .prologue
    .line 289
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bd$c;->a:Lcom/chartboost/sdk/impl/bd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/bd;Lcom/chartboost/sdk/impl/bd$1;)V
    .locals 0

    .prologue
    .line 289
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bd$c;-><init>(Lcom/chartboost/sdk/impl/bd;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bd$c;Lcom/chartboost/sdk/impl/bd$b;)Lcom/chartboost/sdk/impl/bd$b;
    .locals 0

    .prologue
    .line 289
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    return-object p1
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/r;)V
    .locals 4

    .prologue
    .line 294
    instance-of v0, p1, Lcom/chartboost/sdk/impl/q;

    if-nez v0, :cond_0

    instance-of v0, p1, Lcom/chartboost/sdk/impl/p;

    if-nez v0, :cond_0

    instance-of v0, p1, Lcom/chartboost/sdk/impl/h;

    if-eqz v0, :cond_2

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd$c;->a:Lcom/chartboost/sdk/impl/bd;

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/bd;->b(Lcom/chartboost/sdk/impl/bd;Lcom/chartboost/sdk/impl/bd$a;)Lcom/chartboost/sdk/impl/bd$a;

    .line 296
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    if-eqz v0, :cond_1

    .line 297
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/bd$b;->a(Lcom/chartboost/sdk/impl/bd$b;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 298
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bd$b;->b(Lcom/chartboost/sdk/impl/bd$b;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/bd$b;->c(Lcom/chartboost/sdk/impl/bd$b;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/r;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v2, v3}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    const-string v0, "cache"

    const-string v1, "miss"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/bd$b;->b(Lcom/chartboost/sdk/impl/bd$b;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bd$c;->a:Lcom/chartboost/sdk/impl/bd;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bd;->b(Lcom/chartboost/sdk/impl/bd;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->d()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "####### onErrorResponse Video Download"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/r;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bd$c;->b:Lcom/chartboost/sdk/impl/bd$b;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/bd$b;->b(Lcom/chartboost/sdk/impl/bd$b;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 304
    :cond_2
    return-void
.end method
