.class public Lcom/chartboost/sdk/impl/dj;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ci;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/dj$b;,
        Lcom/chartboost/sdk/impl/dj$a;
    }
.end annotation


# instance fields
.field private final a:Ljava/net/ResponseCache;


# direct methods
.method public constructor <init>(Ljava/net/ResponseCache;)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dj;->a:Ljava/net/ResponseCache;

    .line 50
    return-void
.end method

.method private static a(Ljava/net/CacheResponse;)Lcom/chartboost/sdk/impl/cw;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 169
    invoke-virtual {p0}, Ljava/net/CacheResponse;->getHeaders()Ljava/util/Map;

    move-result-object v0

    .line 170
    new-instance v2, Lcom/chartboost/sdk/impl/cw$a;

    invoke-direct {v2}, Lcom/chartboost/sdk/impl/cw$a;-><init>()V

    .line 171
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 172
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 173
    if-eqz v1, :cond_0

    .line 177
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 178
    invoke-virtual {v2, v1, v0}, Lcom/chartboost/sdk/impl/cw$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    goto :goto_0

    .line 181
    :cond_1
    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cw$a;->a()Lcom/chartboost/sdk/impl/cw;

    move-result-object v0

    return-object v0
.end method

.method private static a(Lcom/chartboost/sdk/impl/cw;Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/di$a;
    .locals 1

    .prologue
    .line 208
    new-instance v0, Lcom/chartboost/sdk/impl/dj$1;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/dj$1;-><init>(Lcom/chartboost/sdk/impl/cw;Ljava/io/InputStream;)V

    return-object v0
.end method

.method static synthetic b()Ljava/lang/RuntimeException;
    .locals 1

    .prologue
    .line 44
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->f()Ljava/lang/RuntimeException;

    move-result-object v0

    return-object v0
.end method

.method private static b(Ljava/net/CacheResponse;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 190
    invoke-virtual {p0}, Ljava/net/CacheResponse;->getHeaders()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 191
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    move-object v0, v1

    .line 194
    :goto_0
    return-object v0

    :cond_1
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0
.end method

.method private static b(Lcom/chartboost/sdk/impl/di;)Ljava/net/HttpURLConnection;
    .locals 2

    .prologue
    .line 154
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/di;->a()Lcom/chartboost/sdk/impl/dg;

    move-result-object v0

    .line 156
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 157
    new-instance v0, Lcom/chartboost/sdk/impl/dj$b;

    new-instance v1, Lcom/chartboost/sdk/impl/dj$a;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/dj$a;-><init>(Lcom/chartboost/sdk/impl/di;)V

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/dj$b;-><init>(Lcom/chartboost/sdk/impl/dj$a;)V

    .line 159
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/impl/dj$a;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/dj$a;-><init>(Lcom/chartboost/sdk/impl/di;)V

    goto :goto_0
.end method

.method static synthetic c()Ljava/lang/RuntimeException;
    .locals 1

    .prologue
    .line 44
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->g()Ljava/lang/RuntimeException;

    move-result-object v0

    return-object v0
.end method

.method private c(Lcom/chartboost/sdk/impl/dg;)Ljava/net/CacheResponse;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 146
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dj;->d(Lcom/chartboost/sdk/impl/dg;)Ljava/util/Map;

    move-result-object v0

    .line 147
    iget-object v1, p0, Lcom/chartboost/sdk/impl/dj;->a:Ljava/net/ResponseCache;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/dg;->b()Ljava/net/URI;

    move-result-object v2

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/dg;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/net/ResponseCache;->get(Ljava/net/URI;Ljava/lang/String;Ljava/util/Map;)Ljava/net/CacheResponse;

    move-result-object v0

    return-object v0
.end method

.method static synthetic d()Ljava/lang/RuntimeException;
    .locals 1

    .prologue
    .line 44
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->i()Ljava/lang/RuntimeException;

    move-result-object v0

    return-object v0
.end method

.method private static d(Lcom/chartboost/sdk/impl/dg;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/dg;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 201
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dg;->d()Lcom/chartboost/sdk/impl/cw;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/cw;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method static synthetic e()Ljava/lang/RuntimeException;
    .locals 1

    .prologue
    .line 44
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->h()Ljava/lang/RuntimeException;

    move-result-object v0

    return-object v0
.end method

.method private static f()Ljava/lang/RuntimeException;
    .locals 2

    .prologue
    .line 540
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "ResponseCache cannot modify the request."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static g()Ljava/lang/RuntimeException;
    .locals 2

    .prologue
    .line 544
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "ResponseCache cannot access request headers"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static h()Ljava/lang/RuntimeException;
    .locals 2

    .prologue
    .line 548
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "ResponseCache cannot access SSL internals"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static i()Ljava/lang/RuntimeException;
    .locals 2

    .prologue
    .line 552
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "ResponseCache cannot access the response body."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/di;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/dj;->c(Lcom/chartboost/sdk/impl/dg;)Ljava/net/CacheResponse;

    move-result-object v0

    .line 59
    if-nez v0, :cond_0

    .line 60
    const/4 v0, 0x0

    .line 102
    :goto_0
    return-object v0

    .line 63
    :cond_0
    new-instance v3, Lcom/chartboost/sdk/impl/di$b;

    invoke-direct {v3}, Lcom/chartboost/sdk/impl/di$b;-><init>()V

    .line 66
    invoke-virtual {v3, p1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/di$b;

    .line 69
    invoke-static {v0}, Lcom/chartboost/sdk/impl/dj;->b(Ljava/net/CacheResponse;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;

    .line 72
    invoke-static {v0}, Lcom/chartboost/sdk/impl/dj;->a(Ljava/net/CacheResponse;)Lcom/chartboost/sdk/impl/cw;

    move-result-object v1

    .line 73
    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/cw;)Lcom/chartboost/sdk/impl/di$b;

    .line 76
    sget-object v2, Lcom/chartboost/sdk/impl/ck;->a:Lcom/chartboost/sdk/impl/ck;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/ck;)Lcom/chartboost/sdk/impl/di$b;

    .line 79
    invoke-virtual {v0}, Ljava/net/CacheResponse;->getBody()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chartboost/sdk/impl/dj;->a(Lcom/chartboost/sdk/impl/cw;Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/di$a;

    move-result-object v1

    .line 80
    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/di$a;)Lcom/chartboost/sdk/impl/di$b;

    .line 83
    instance-of v1, v0, Ljava/net/SecureCacheResponse;

    if-eqz v1, :cond_2

    .line 84
    check-cast v0, Ljava/net/SecureCacheResponse;

    .line 89
    :try_start_0
    invoke-virtual {v0}, Ljava/net/SecureCacheResponse;->getServerCertificateChain()Ljava/util/List;
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 93
    :goto_1
    invoke-virtual {v0}, Ljava/net/SecureCacheResponse;->getLocalCertificateChain()Ljava/util/List;

    move-result-object v2

    .line 94
    if-nez v2, :cond_1

    .line 95
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 97
    :cond_1
    invoke-virtual {v0}, Ljava/net/SecureCacheResponse;->getCipherSuite()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/impl/cf;->a(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lcom/chartboost/sdk/impl/cf;

    move-result-object v0

    .line 99
    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/cf;)Lcom/chartboost/sdk/impl/di$b;

    .line 102
    :cond_2
    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/di$b;->a()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    goto :goto_0

    .line 90
    :catch_0
    move-exception v1

    .line 91
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    goto :goto_1
.end method

.method public a(Lcom/chartboost/sdk/impl/di;)Ljava/net/CacheRequest;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 107
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/di;->a()Lcom/chartboost/sdk/impl/dg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->b()Ljava/net/URI;

    move-result-object v0

    .line 108
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dj;->b(Lcom/chartboost/sdk/impl/di;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 109
    iget-object v2, p0, Lcom/chartboost/sdk/impl/dj;->a:Ljava/net/ResponseCache;

    invoke-virtual {v2, v0, v1}, Ljava/net/ResponseCache;->put(Ljava/net/URI;Ljava/net/URLConnection;)Ljava/net/CacheRequest;

    move-result-object v0

    return-object v0
.end method

.method public a()V
    .locals 0

    .prologue
    .line 134
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/ck;)V
    .locals 0

    .prologue
    .line 139
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/di;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 129
    return-void
.end method

.method public b(Lcom/chartboost/sdk/impl/dg;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 119
    const/4 v0, 0x0

    return v0
.end method
