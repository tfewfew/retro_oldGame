.class Lcom/chartboost/sdk/impl/dm$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ee;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/dm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/ev;

.field private final b:Lcom/chartboost/sdk/impl/ee;

.field private final c:Ljava/net/CacheRequest;

.field private final d:Ljava/io/OutputStream;

.field private e:Z

.field private f:Z


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ev;Ljava/net/CacheRequest;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 245
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dm$a;->a:Lcom/chartboost/sdk/impl/ev;

    .line 246
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ev;->e()Lcom/chartboost/sdk/impl/ee;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/dm$a;->b:Lcom/chartboost/sdk/impl/ee;

    .line 249
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/net/CacheRequest;->getBody()Ljava/io/OutputStream;

    move-result-object v1

    .line 250
    :goto_0
    if-nez v1, :cond_0

    move-object p2, v0

    .line 254
    :cond_0
    iput-object v1, p0, Lcom/chartboost/sdk/impl/dm$a;->d:Ljava/io/OutputStream;

    .line 255
    iput-object p2, p0, Lcom/chartboost/sdk/impl/dm$a;->c:Ljava/net/CacheRequest;

    .line 256
    return-void

    :cond_1
    move-object v1, v0

    .line 249
    goto :goto_0
.end method

.method private a()Z
    .locals 6

    .prologue
    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->a:Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ev;->d()J

    move-result-wide v2

    .line 305
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->a:Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v0, v2, v3}, Lcom/chartboost/sdk/impl/ev;->a(J)V

    .line 306
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->a:Lcom/chartboost/sdk/impl/ev;

    const-wide/16 v4, 0x64

    invoke-virtual {v0, v4, v5}, Lcom/chartboost/sdk/impl/ev;->a(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 308
    const/16 v0, 0x64

    :try_start_1
    invoke-static {p0, v0}, Lcom/chartboost/sdk/impl/cs;->a(Lcom/chartboost/sdk/impl/ee;I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 309
    const/4 v0, 0x1

    .line 311
    :try_start_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/dm$a;->a:Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v1, v2, v3}, Lcom/chartboost/sdk/impl/ev;->a(J)V

    .line 314
    :goto_0
    return v0

    .line 311
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dm$a;->a:Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v1, v2, v3}, Lcom/chartboost/sdk/impl/ev;->a(J)V

    throw v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 313
    :catch_0
    move-exception v0

    .line 314
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public b(Lcom/chartboost/sdk/impl/dx;J)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v0, -0x1

    .line 260
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "byteCount < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 261
    :cond_0
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/dm$a;->f:Z

    if-eqz v2, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 262
    :cond_1
    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/dm$a;->e:Z

    if-eqz v2, :cond_3

    move-wide v4, v0

    .line 277
    :cond_2
    :goto_0
    return-wide v4

    .line 264
    :cond_3
    iget-object v2, p0, Lcom/chartboost/sdk/impl/dm$a;->b:Lcom/chartboost/sdk/impl/ee;

    invoke-interface {v2, p1, p2, p3}, Lcom/chartboost/sdk/impl/ee;->b(Lcom/chartboost/sdk/impl/dx;J)J

    move-result-wide v4

    .line 265
    cmp-long v2, v4, v0

    if-nez v2, :cond_5

    .line 266
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/chartboost/sdk/impl/dm$a;->e:Z

    .line 267
    iget-object v2, p0, Lcom/chartboost/sdk/impl/dm$a;->c:Ljava/net/CacheRequest;

    if-eqz v2, :cond_4

    .line 268
    iget-object v2, p0, Lcom/chartboost/sdk/impl/dm$a;->d:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_4
    move-wide v4, v0

    .line 270
    goto :goto_0

    .line 273
    :cond_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->d:Ljava/io/OutputStream;

    if-eqz v0, :cond_2

    .line 274
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/dx;->l()J

    move-result-wide v0

    sub-long v2, v0, v4

    iget-object v6, p0, Lcom/chartboost/sdk/impl/dm$a;->d:Ljava/io/OutputStream;

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/dx;JJLjava/io/OutputStream;)V

    goto :goto_0
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 286
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/dm$a;->f:Z

    if-eqz v0, :cond_1

    .line 300
    :cond_0
    :goto_0
    return-void

    .line 288
    :cond_1
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/dm$a;->e:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->d:Ljava/io/OutputStream;

    if-eqz v0, :cond_2

    .line 289
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dm$a;->a()Z

    .line 292
    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/dm$a;->f:Z

    .line 294
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/dm$a;->e:Z

    if-nez v0, :cond_0

    .line 295
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->a:Lcom/chartboost/sdk/impl/ev;

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->l:Lcom/chartboost/sdk/impl/eg;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ev;->b(Lcom/chartboost/sdk/impl/eg;)V

    .line 296
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->c:Ljava/net/CacheRequest;

    if-eqz v0, :cond_0

    .line 297
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm$a;->c:Ljava/net/CacheRequest;

    invoke-virtual {v0}, Ljava/net/CacheRequest;->abort()V

    goto :goto_0
.end method
