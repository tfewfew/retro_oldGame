.class public final Lcom/chartboost/sdk/impl/ch;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/net/URLStreamHandlerFactory;


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/cm;

.field private b:Ljava/net/Proxy;

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/cj;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/net/ProxySelector;

.field private e:Ljava/net/CookieHandler;

.field private f:Lcom/chartboost/sdk/impl/ci;

.field private g:Ljavax/net/ssl/SSLSocketFactory;

.field private h:Ljavax/net/ssl/HostnameVerifier;

.field private i:Lcom/chartboost/sdk/impl/cg;

.field private j:Lcom/chartboost/sdk/impl/ce;

.field private k:Z

.field private l:I

.field private m:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ch;->k:Z

    .line 71
    new-instance v0, Lcom/chartboost/sdk/impl/cm;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cm;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ch;->a:Lcom/chartboost/sdk/impl/cm;

    .line 72
    return-void
.end method

.method private a(Ljava/net/ResponseCache;)Lcom/chartboost/sdk/impl/ci;
    .locals 1

    .prologue
    .line 432
    if-eqz p1, :cond_0

    instance-of v0, p1, Lcom/chartboost/sdk/impl/ci;

    if-eqz v0, :cond_1

    :cond_0
    check-cast p1, Lcom/chartboost/sdk/impl/ci;

    :goto_0
    return-object p1

    :cond_1
    new-instance v0, Lcom/chartboost/sdk/impl/dj;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/dj;-><init>(Ljava/net/ResponseCache;)V

    move-object p1, v0

    goto :goto_0
.end method

.method private declared-synchronized p()Ljavax/net/ssl/SSLSocketFactory;
    .locals 4

    .prologue
    .line 410
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->g:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 412
    :try_start_1
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    .line 413
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 414
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ch;->g:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 419
    :cond_0
    :try_start_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->g:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 415
    :catch_0
    move-exception v0

    .line 416
    :try_start_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 410
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public a()I
    .locals 1

    .prologue
    .line 95
    iget v0, p0, Lcom/chartboost/sdk/impl/ch;->l:I

    return v0
.end method

.method public a(Lcom/chartboost/sdk/impl/ci;)Lcom/chartboost/sdk/impl/ch;
    .locals 0

    .prologue
    .line 185
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ch;->f:Lcom/chartboost/sdk/impl/ci;

    .line 186
    return-object p0
.end method

.method public a(Ljava/util/List;)Lcom/chartboost/sdk/impl/ch;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/cj;",
            ">;)",
            "Lcom/chartboost/sdk/impl/ch;"
        }
    .end annotation

    .prologue
    .line 322
    invoke-static {p1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 323
    sget-object v1, Lcom/chartboost/sdk/impl/cj;->c:Lcom/chartboost/sdk/impl/cj;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 324
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "protocols doesn\'t contain http/1.1: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 326
    :cond_0
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 327
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "protocols must not contain null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 329
    :cond_1
    invoke-static {v0}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ch;->c:Ljava/util/List;

    .line 330
    return-object p0
.end method

.method public a(Ljavax/net/ssl/HostnameVerifier;)Lcom/chartboost/sdk/impl/ch;
    .locals 0

    .prologue
    .line 216
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ch;->h:Ljavax/net/ssl/HostnameVerifier;

    .line 217
    return-object p0
.end method

.method public a(Ljavax/net/ssl/SSLSocketFactory;)Lcom/chartboost/sdk/impl/ch;
    .locals 0

    .prologue
    .line 199
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ch;->g:Ljavax/net/ssl/SSLSocketFactory;

    .line 200
    return-object p0
.end method

.method public a(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 1

    .prologue
    .line 352
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->b:Ljava/net/Proxy;

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/ch;->a(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/HttpURLConnection;

    move-result-object v0

    return-object v0
.end method

.method a(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/HttpURLConnection;
    .locals 4

    .prologue
    .line 356
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    .line 357
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ch;->n()Lcom/chartboost/sdk/impl/ch;

    move-result-object v1

    .line 358
    iput-object p2, v1, Lcom/chartboost/sdk/impl/ch;->b:Ljava/net/Proxy;

    .line 360
    const-string v2, "http"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/dd;

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/dd;-><init>(Ljava/net/URL;Lcom/chartboost/sdk/impl/ch;)V

    .line 361
    :goto_0
    return-object v0

    :cond_0
    const-string v2, "https"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v0, Lcom/chartboost/sdk/impl/de;

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/de;-><init>(Ljava/net/URL;Lcom/chartboost/sdk/impl/ch;)V

    goto :goto_0

    .line 362
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected protocol: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public a(JLjava/util/concurrent/TimeUnit;)V
    .locals 5

    .prologue
    .line 80
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    .line 81
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "timeout < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_0
    if-nez p3, :cond_1

    .line 84
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "unit == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 86
    :cond_1
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    .line 87
    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-lez v2, :cond_2

    .line 88
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Timeout too large."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 90
    :cond_2
    long-to-int v0, v0

    iput v0, p0, Lcom/chartboost/sdk/impl/ch;->l:I

    .line 91
    return-void
.end method

.method public b()I
    .locals 1

    .prologue
    .line 119
    iget v0, p0, Lcom/chartboost/sdk/impl/ch;->m:I

    return v0
.end method

.method public b(JLjava/util/concurrent/TimeUnit;)V
    .locals 5

    .prologue
    .line 104
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    .line 105
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "timeout < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 107
    :cond_0
    if-nez p3, :cond_1

    .line 108
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "unit == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 110
    :cond_1
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    .line 111
    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-lez v2, :cond_2

    .line 112
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Timeout too large."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 114
    :cond_2
    long-to-int v0, v0

    iput v0, p0, Lcom/chartboost/sdk/impl/ch;->m:I

    .line 115
    return-void
.end method

.method public c()Ljava/net/Proxy;
    .locals 1

    .prologue
    .line 134
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->b:Ljava/net/Proxy;

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .prologue
    .line 54
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ch;->o()Lcom/chartboost/sdk/impl/ch;

    move-result-object v0

    return-object v0
.end method

.method public createURLStreamHandler(Ljava/lang/String;)Ljava/net/URLStreamHandler;
    .locals 1
    .param p1, "protocol"    # Ljava/lang/String;

    .prologue
    .line 448
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "https"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 450
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/impl/ch$1;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/ch$1;-><init>(Lcom/chartboost/sdk/impl/ch;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public d()Ljava/net/ProxySelector;
    .locals 1

    .prologue
    .line 152
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->d:Ljava/net/ProxySelector;

    return-object v0
.end method

.method public e()Ljava/net/CookieHandler;
    .locals 1

    .prologue
    .line 168
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->e:Ljava/net/CookieHandler;

    return-object v0
.end method

.method public f()Lcom/chartboost/sdk/impl/ci;
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->f:Lcom/chartboost/sdk/impl/ci;

    return-object v0
.end method

.method public g()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    .prologue
    .line 204
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->g:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public h()Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    .prologue
    .line 221
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->h:Ljavax/net/ssl/HostnameVerifier;

    return-object v0
.end method

.method public i()Lcom/chartboost/sdk/impl/cg;
    .locals 1

    .prologue
    .line 237
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->i:Lcom/chartboost/sdk/impl/cg;

    return-object v0
.end method

.method public j()Lcom/chartboost/sdk/impl/ce;
    .locals 1

    .prologue
    .line 252
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->j:Lcom/chartboost/sdk/impl/ce;

    return-object v0
.end method

.method public k()Z
    .locals 1

    .prologue
    .line 268
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ch;->k:Z

    return v0
.end method

.method public l()Lcom/chartboost/sdk/impl/cm;
    .locals 1

    .prologue
    .line 272
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->a:Lcom/chartboost/sdk/impl/cm;

    return-object v0
.end method

.method public m()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/cj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 348
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ch;->c:Ljava/util/List;

    return-object v0
.end method

.method n()Lcom/chartboost/sdk/impl/ch;
    .locals 2

    .prologue
    .line 370
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ch;->o()Lcom/chartboost/sdk/impl/ch;

    move-result-object v0

    .line 371
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->d:Ljava/net/ProxySelector;

    if-nez v1, :cond_0

    .line 372
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->d:Ljava/net/ProxySelector;

    .line 374
    :cond_0
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->e:Ljava/net/CookieHandler;

    if-nez v1, :cond_1

    .line 375
    invoke-static {}, Ljava/net/CookieHandler;->getDefault()Ljava/net/CookieHandler;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->e:Ljava/net/CookieHandler;

    .line 377
    :cond_1
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->f:Lcom/chartboost/sdk/impl/ci;

    if-nez v1, :cond_2

    .line 378
    invoke-static {}, Ljava/net/ResponseCache;->getDefault()Ljava/net/ResponseCache;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/chartboost/sdk/impl/ch;->a(Ljava/net/ResponseCache;)Lcom/chartboost/sdk/impl/ci;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->f:Lcom/chartboost/sdk/impl/ci;

    .line 380
    :cond_2
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->g:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v1, :cond_3

    .line 381
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ch;->p()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->g:Ljavax/net/ssl/SSLSocketFactory;

    .line 383
    :cond_3
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->h:Ljavax/net/ssl/HostnameVerifier;

    if-nez v1, :cond_4

    .line 384
    sget-object v1, Lcom/chartboost/sdk/impl/ey;->a:Lcom/chartboost/sdk/impl/ey;

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->h:Ljavax/net/ssl/HostnameVerifier;

    .line 386
    :cond_4
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->i:Lcom/chartboost/sdk/impl/cg;

    if-nez v1, :cond_5

    .line 387
    sget-object v1, Lcom/chartboost/sdk/impl/cx;->a:Lcom/chartboost/sdk/impl/cg;

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->i:Lcom/chartboost/sdk/impl/cg;

    .line 389
    :cond_5
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->j:Lcom/chartboost/sdk/impl/ce;

    if-nez v1, :cond_6

    .line 390
    invoke-static {}, Lcom/chartboost/sdk/impl/ce;->a()Lcom/chartboost/sdk/impl/ce;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->j:Lcom/chartboost/sdk/impl/ce;

    .line 392
    :cond_6
    iget-object v1, v0, Lcom/chartboost/sdk/impl/ch;->c:Ljava/util/List;

    if-nez v1, :cond_7

    .line 393
    sget-object v1, Lcom/chartboost/sdk/impl/cs;->f:Ljava/util/List;

    iput-object v1, v0, Lcom/chartboost/sdk/impl/ch;->c:Ljava/util/List;

    .line 395
    :cond_7
    return-object v0
.end method

.method public o()Lcom/chartboost/sdk/impl/ch;
    .locals 1

    .prologue
    .line 425
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ch;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 426
    :catch_0
    move-exception v0

    .line 427
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
