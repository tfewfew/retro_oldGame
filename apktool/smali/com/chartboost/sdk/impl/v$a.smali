.class Lcom/chartboost/sdk/impl/v$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field public a:J

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:J

.field public e:J

.field public f:J

.field public g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/chartboost/sdk/impl/b$a;)V
    .locals 2

    .prologue
    .line 362
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 363
    iput-object p1, p0, Lcom/chartboost/sdk/impl/v$a;->b:Ljava/lang/String;

    .line 364
    iget-object v0, p2, Lcom/chartboost/sdk/impl/b$a;->a:[B

    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/v$a;->a:J

    .line 365
    iget-object v0, p2, Lcom/chartboost/sdk/impl/b$a;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/v$a;->c:Ljava/lang/String;

    .line 366
    iget-wide v0, p2, Lcom/chartboost/sdk/impl/b$a;->c:J

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/v$a;->d:J

    .line 367
    iget-wide v0, p2, Lcom/chartboost/sdk/impl/b$a;->d:J

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/v$a;->e:J

    .line 368
    iget-wide v0, p2, Lcom/chartboost/sdk/impl/b$a;->e:J

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/v$a;->f:J

    .line 369
    iget-object v0, p2, Lcom/chartboost/sdk/impl/b$a;->f:Ljava/util/Map;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/v$a;->g:Ljava/util/Map;

    .line 370
    return-void
.end method

.method public static a(Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/v$a;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 378
    new-instance v0, Lcom/chartboost/sdk/impl/v$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/v$a;-><init>()V

    .line 379
    invoke-static {p0}, Lcom/chartboost/sdk/impl/v;->a(Ljava/io/InputStream;)I

    move-result v1

    .line 380
    const v2, 0x20120504

    if-eq v1, v2, :cond_0

    .line 382
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    .line 384
    :cond_0
    invoke-static {p0}, Lcom/chartboost/sdk/impl/v;->c(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/v$a;->b:Ljava/lang/String;

    .line 385
    invoke-static {p0}, Lcom/chartboost/sdk/impl/v;->c(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/v$a;->c:Ljava/lang/String;

    .line 386
    iget-object v1, v0, Lcom/chartboost/sdk/impl/v$a;->c:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 387
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/chartboost/sdk/impl/v$a;->c:Ljava/lang/String;

    .line 389
    :cond_1
    invoke-static {p0}, Lcom/chartboost/sdk/impl/v;->b(Ljava/io/InputStream;)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/chartboost/sdk/impl/v$a;->d:J

    .line 390
    invoke-static {p0}, Lcom/chartboost/sdk/impl/v;->b(Ljava/io/InputStream;)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/chartboost/sdk/impl/v$a;->e:J

    .line 391
    invoke-static {p0}, Lcom/chartboost/sdk/impl/v;->b(Ljava/io/InputStream;)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/chartboost/sdk/impl/v$a;->f:J

    .line 392
    invoke-static {p0}, Lcom/chartboost/sdk/impl/v;->d(Ljava/io/InputStream;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/v$a;->g:Ljava/util/Map;

    .line 393
    return-object v0
.end method


# virtual methods
.method public a([B)Lcom/chartboost/sdk/impl/b$a;
    .locals 4

    .prologue
    .line 400
    new-instance v0, Lcom/chartboost/sdk/impl/b$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/b$a;-><init>()V

    .line 401
    iput-object p1, v0, Lcom/chartboost/sdk/impl/b$a;->a:[B

    .line 402
    iget-object v1, p0, Lcom/chartboost/sdk/impl/v$a;->c:Ljava/lang/String;

    iput-object v1, v0, Lcom/chartboost/sdk/impl/b$a;->b:Ljava/lang/String;

    .line 403
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/v$a;->d:J

    iput-wide v2, v0, Lcom/chartboost/sdk/impl/b$a;->c:J

    .line 404
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/v$a;->e:J

    iput-wide v2, v0, Lcom/chartboost/sdk/impl/b$a;->d:J

    .line 405
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/v$a;->f:J

    iput-wide v2, v0, Lcom/chartboost/sdk/impl/b$a;->e:J

    .line 406
    iget-object v1, p0, Lcom/chartboost/sdk/impl/v$a;->g:Ljava/util/Map;

    iput-object v1, v0, Lcom/chartboost/sdk/impl/b$a;->f:Ljava/util/Map;

    .line 407
    return-object v0
.end method

.method public a(Ljava/io/OutputStream;)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 416
    const v2, 0x20120504

    :try_start_0
    invoke-static {p1, v2}, Lcom/chartboost/sdk/impl/v;->a(Ljava/io/OutputStream;I)V

    .line 417
    iget-object v2, p0, Lcom/chartboost/sdk/impl/v$a;->b:Ljava/lang/String;

    invoke-static {p1, v2}, Lcom/chartboost/sdk/impl/v;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 418
    iget-object v2, p0, Lcom/chartboost/sdk/impl/v$a;->c:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, ""

    :goto_0
    invoke-static {p1, v2}, Lcom/chartboost/sdk/impl/v;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 419
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/v$a;->d:J

    invoke-static {p1, v2, v3}, Lcom/chartboost/sdk/impl/v;->a(Ljava/io/OutputStream;J)V

    .line 420
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/v$a;->e:J

    invoke-static {p1, v2, v3}, Lcom/chartboost/sdk/impl/v;->a(Ljava/io/OutputStream;J)V

    .line 421
    iget-wide v2, p0, Lcom/chartboost/sdk/impl/v$a;->f:J

    invoke-static {p1, v2, v3}, Lcom/chartboost/sdk/impl/v;->a(Ljava/io/OutputStream;J)V

    .line 422
    iget-object v2, p0, Lcom/chartboost/sdk/impl/v$a;->g:Ljava/util/Map;

    invoke-static {v2, p1}, Lcom/chartboost/sdk/impl/v;->a(Ljava/util/Map;Ljava/io/OutputStream;)V

    .line 423
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 427
    :goto_1
    return v0

    .line 418
    :cond_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/v$a;->c:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 425
    :catch_0
    move-exception v2

    .line 426
    const-string v3, "%s"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v3, v0}, Lcom/chartboost/sdk/impl/s;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, v1

    .line 427
    goto :goto_1
.end method
