.class Lcom/chartboost/sdk/impl/cy$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/cy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field protected final a:Ljava/io/OutputStream;

.field protected b:Z

.field final synthetic c:Lcom/chartboost/sdk/impl/cy;

.field private final d:Ljava/net/CacheRequest;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 335
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 337
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/net/CacheRequest;->getBody()Ljava/io/OutputStream;

    move-result-object v1

    .line 338
    :goto_0
    if-nez v1, :cond_0

    move-object p2, v0

    .line 342
    :cond_0
    iput-object v1, p0, Lcom/chartboost/sdk/impl/cy$a;->a:Ljava/io/OutputStream;

    .line 343
    iput-object p2, p0, Lcom/chartboost/sdk/impl/cy$a;->d:Ljava/net/CacheRequest;

    .line 344
    return-void

    :cond_1
    move-object v1, v0

    .line 337
    goto :goto_0
.end method


# virtual methods
.method protected final a()V
    .locals 2

    .prologue
    .line 387
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->d:Ljava/net/CacheRequest;

    if-eqz v0, :cond_0

    .line 388
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->d:Ljava/net/CacheRequest;

    invoke-virtual {v0}, Ljava/net/CacheRequest;->abort()V

    .line 390
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->d(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/cd;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 391
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;I)I

    .line 392
    return-void
.end method

.method protected final a(Lcom/chartboost/sdk/impl/dx;J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 348
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->a:Ljava/io/OutputStream;

    if-eqz v0, :cond_0

    .line 349
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/dx;->l()J

    move-result-wide v0

    sub-long v2, v0, p2

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cy$a;->a:Ljava/io/OutputStream;

    move-object v1, p1

    move-wide v4, p2

    invoke-static/range {v1 .. v6}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/dx;JJLjava/io/OutputStream;)V

    .line 351
    :cond_0
    return-void
.end method

.method protected final a(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 358
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->b(Lcom/chartboost/sdk/impl/cy;)I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/cy;->b(Lcom/chartboost/sdk/impl/cy;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 360
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->d:Ljava/net/CacheRequest;

    if-eqz v0, :cond_1

    .line 361
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 364
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0, v2}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;I)I

    .line 365
    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->c(Lcom/chartboost/sdk/impl/cy;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 366
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0, v2}, Lcom/chartboost/sdk/impl/cy;->b(Lcom/chartboost/sdk/impl/cy;I)I

    .line 367
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->e(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/ce;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cy;->d(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/cd;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ce;->a(Lcom/chartboost/sdk/impl/cd;)V

    .line 372
    :cond_2
    :goto_0
    return-void

    .line 368
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->c(Lcom/chartboost/sdk/impl/cy;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 369
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cy;I)I

    .line 370
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy$a;->c:Lcom/chartboost/sdk/impl/cy;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cy;->d(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/cd;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->close()V

    goto :goto_0
.end method
