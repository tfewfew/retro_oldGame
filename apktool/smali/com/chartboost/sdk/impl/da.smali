.class public Lcom/chartboost/sdk/impl/da;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field final a:Lcom/chartboost/sdk/impl/ch;

.field b:J

.field public final c:Z

.field private d:Lcom/chartboost/sdk/impl/cd;

.field private e:Lcom/chartboost/sdk/impl/dl;

.field private f:Lcom/chartboost/sdk/impl/cl;

.field private g:Lcom/chartboost/sdk/impl/do;

.field private h:Z

.field private i:Lcom/chartboost/sdk/impl/dg;

.field private j:Lcom/chartboost/sdk/impl/dg;

.field private k:Lcom/chartboost/sdk/impl/ed;

.field private l:Lcom/chartboost/sdk/impl/dq;

.field private m:Lcom/chartboost/sdk/impl/ck;

.field private n:Lcom/chartboost/sdk/impl/di;

.field private o:Lcom/chartboost/sdk/impl/ee;

.field private p:Lcom/chartboost/sdk/impl/ee;

.field private q:Ljava/io/InputStream;

.field private r:Lcom/chartboost/sdk/impl/di;

.field private s:Ljava/net/CacheRequest;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ch;Lcom/chartboost/sdk/impl/dg;ZLcom/chartboost/sdk/impl/cd;Lcom/chartboost/sdk/impl/dl;Lcom/chartboost/sdk/impl/dk;)V
    .locals 2

    .prologue
    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/da;->b:J

    .line 135
    iput-object p1, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    .line 136
    iput-object p2, p0, Lcom/chartboost/sdk/impl/da;->i:Lcom/chartboost/sdk/impl/dg;

    .line 137
    iput-object p2, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    .line 138
    iput-boolean p3, p0, Lcom/chartboost/sdk/impl/da;->c:Z

    .line 139
    iput-object p4, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    .line 140
    iput-object p5, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    .line 141
    if-eqz p4, :cond_0

    invoke-virtual {p4}, Lcom/chartboost/sdk/impl/cd;->b()Lcom/chartboost/sdk/impl/cl;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->f:Lcom/chartboost/sdk/impl/cl;

    .line 142
    iput-object p6, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    .line 143
    return-void

    .line 141
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static a(Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/di;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 615
    new-instance v2, Lcom/chartboost/sdk/impl/cw$a;

    invoke-direct {v2}, Lcom/chartboost/sdk/impl/cw$a;-><init>()V

    .line 617
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/di;->g()Lcom/chartboost/sdk/impl/cw;

    move-result-object v3

    move v0, v1

    .line 618
    :goto_0
    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/cw;->a()I

    move-result v4

    if-ge v0, v4, :cond_3

    .line 619
    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/impl/cw;->a(I)Ljava/lang/String;

    move-result-object v4

    .line 620
    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/impl/cw;->b(I)Ljava/lang/String;

    move-result-object v5

    .line 621
    const-string v6, "Warning"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "1"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 618
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 624
    :cond_1
    invoke-static {v4}, Lcom/chartboost/sdk/impl/da;->a(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {p1, v4}, Lcom/chartboost/sdk/impl/di;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_0

    .line 625
    :cond_2
    invoke-virtual {v2, v4, v5}, Lcom/chartboost/sdk/impl/cw$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    goto :goto_1

    .line 629
    :cond_3
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/di;->g()Lcom/chartboost/sdk/impl/cw;

    move-result-object v0

    .line 630
    :goto_2
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cw;->a()I

    move-result v3

    if-ge v1, v3, :cond_5

    .line 631
    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cw;->a(I)Ljava/lang/String;

    move-result-object v3

    .line 632
    invoke-static {v3}, Lcom/chartboost/sdk/impl/da;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 633
    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cw;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/chartboost/sdk/impl/cw$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    .line 630
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 637
    :cond_5
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/di;->i()Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cw$a;->a()Lcom/chartboost/sdk/impl/cw;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/cw;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di$b;->a()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    return-object v0
.end method

.method public static a(Ljava/net/URL;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 524
    invoke-static {p0}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/net/URL;)I

    move-result v0

    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/lang/String;)I

    move-result v1

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private a(Lcom/chartboost/sdk/impl/ee;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 431
    iput-object p1, p0, Lcom/chartboost/sdk/impl/da;->o:Lcom/chartboost/sdk/impl/ee;

    .line 432
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/da;->h:Z

    if-eqz v0, :cond_0

    const-string v0, "gzip"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    const-string v2, "Content-Encoding"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/di;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 433
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->i()Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    const-string v1, "Content-Encoding"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->b(Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    const-string v1, "Content-Length"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->b(Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di$b;->a()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    .line 437
    new-instance v0, Lcom/chartboost/sdk/impl/dv;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/dv;-><init>(Lcom/chartboost/sdk/impl/ee;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->p:Lcom/chartboost/sdk/impl/ee;

    .line 441
    :goto_0
    return-void

    .line 439
    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/da;->p:Lcom/chartboost/sdk/impl/ee;

    goto :goto_0
.end method

.method private static a(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 645
    const-string v0, "Connection"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Keep-Alive"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Proxy-Authenticate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Proxy-Authorization"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "TE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Trailers"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Transfer-Encoding"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Upgrade"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private b(Ljava/io/IOException;)Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 337
    instance-of v0, p1, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Ljava/security/cert/CertificateException;

    if-eqz v0, :cond_0

    move v0, v1

    .line 339
    :goto_0
    instance-of v3, p1, Ljava/net/ProtocolException;

    .line 340
    if-nez v0, :cond_1

    if-nez v3, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    .line 337
    goto :goto_0

    :cond_1
    move v1, v2

    .line 340
    goto :goto_1
.end method

.method public static p()Ljava/lang/String;
    .locals 2

    .prologue
    .line 519
    const-string v0, "http.agent"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 520
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Java"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "java.version"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private r()Lcom/chartboost/sdk/impl/di;
    .locals 2

    .prologue
    .line 209
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->i()Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/di$a;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di$b;->a()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    return-object v0
.end method

.method private s()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 214
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    if-nez v0, :cond_3

    .line 217
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 218
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    .line 219
    :cond_1
    new-instance v0, Ljava/net/UnknownHostException;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 223
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->k()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 224
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->g()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v3

    .line 225
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->h()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v4

    .line 227
    :goto_0
    new-instance v0, Lcom/chartboost/sdk/impl/cb;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v2

    invoke-static {v2}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/net/URL;)I

    move-result v2

    iget-object v5, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v5}, Lcom/chartboost/sdk/impl/ch;->i()Lcom/chartboost/sdk/impl/cg;

    move-result-object v5

    iget-object v6, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v6}, Lcom/chartboost/sdk/impl/ch;->c()Ljava/net/Proxy;

    move-result-object v6

    iget-object v7, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v7}, Lcom/chartboost/sdk/impl/ch;->m()Ljava/util/List;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lcom/chartboost/sdk/impl/cb;-><init>(Ljava/lang/String;ILjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/HostnameVerifier;Lcom/chartboost/sdk/impl/cg;Ljava/net/Proxy;Ljava/util/List;)V

    .line 229
    new-instance v1, Lcom/chartboost/sdk/impl/dl;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/dg;->b()Ljava/net/URI;

    move-result-object v3

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ch;->d()Ljava/net/ProxySelector;

    move-result-object v4

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ch;->j()Lcom/chartboost/sdk/impl/ce;

    move-result-object v5

    sget-object v6, Lcom/chartboost/sdk/impl/cp;->a:Lcom/chartboost/sdk/impl/cp;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ch;->l()Lcom/chartboost/sdk/impl/cm;

    move-result-object v7

    move-object v2, v0

    invoke-direct/range {v1 .. v7}, Lcom/chartboost/sdk/impl/dl;-><init>(Lcom/chartboost/sdk/impl/cb;Ljava/net/URI;Ljava/net/ProxySelector;Lcom/chartboost/sdk/impl/ce;Lcom/chartboost/sdk/impl/cp;Lcom/chartboost/sdk/impl/cm;)V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    .line 233
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dg;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dl;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/cd;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    .line 235
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->a()Z

    move-result v0

    if-nez v0, :cond_6

    .line 236
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ch;->a()I

    move-result v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ch;->b()I

    move-result v2

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da;->v()Lcom/chartboost/sdk/impl/cn;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/cd;->a(IILcom/chartboost/sdk/impl/cn;)V

    .line 237
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->j()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->j()Lcom/chartboost/sdk/impl/ce;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ce;->b(Lcom/chartboost/sdk/impl/cd;)V

    .line 238
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->l()Lcom/chartboost/sdk/impl/cm;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cd;->b()Lcom/chartboost/sdk/impl/cl;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cm;->b(Lcom/chartboost/sdk/impl/cl;)V

    .line 243
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->b()Lcom/chartboost/sdk/impl/cl;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->f:Lcom/chartboost/sdk/impl/cl;

    .line 244
    return-void

    .line 239
    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->j()Z

    move-result v0

    if-nez v0, :cond_5

    .line 240
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ch;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cd;->b(I)V

    goto :goto_1

    :cond_7
    move-object v3, v4

    goto/16 :goto_0
.end method

.method private t()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 352
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->f()Lcom/chartboost/sdk/impl/ci;

    move-result-object v0

    .line 353
    if-nez v0, :cond_0

    .line 363
    :goto_0
    return-void

    .line 356
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-static {v1, v2}, Lcom/chartboost/sdk/impl/ct;->a(Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/dg;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 357
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/ci;->b(Lcom/chartboost/sdk/impl/dg;)Z

    goto :goto_0

    .line 362
    :cond_1
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da;->r()Lcom/chartboost/sdk/impl/di;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/ci;->a(Lcom/chartboost/sdk/impl/di;)Ljava/net/CacheRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->s:Ljava/net/CacheRequest;

    goto :goto_0
.end method

.method private u()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 478
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->f()Lcom/chartboost/sdk/impl/dg$b;

    move-result-object v0

    .line 480
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dg;->h()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 481
    invoke-static {}, Lcom/chartboost/sdk/impl/da;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dg$b;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dg$b;

    .line 484
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    const-string v2, "Host"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/dg;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 485
    const-string v1, "Host"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v2

    invoke-static {v2}, Lcom/chartboost/sdk/impl/da;->a(Ljava/net/URL;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/dg$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/dg$b;

    .line 488
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cd;->k()I

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    const-string v2, "Connection"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/dg;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    .line 490
    const-string v1, "Connection"

    const-string v2, "Keep-Alive"

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/dg$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/dg$b;

    .line 493
    :cond_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    const-string v2, "Accept-Encoding"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/dg;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    .line 494
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/da;->h:Z

    .line 495
    const-string v1, "Accept-Encoding"

    const-string v2, "gzip"

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/dg$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/dg$b;

    .line 498
    :cond_4
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/da;->c()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    const-string v2, "Content-Type"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/dg;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    .line 499
    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/dg$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/dg$b;

    .line 502
    :cond_5
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ch;->e()Ljava/net/CookieHandler;

    move-result-object v1

    .line 503
    if-eqz v1, :cond_6

    .line 507
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg$b;->a()Lcom/chartboost/sdk/impl/dg;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/dg;->d()Lcom/chartboost/sdk/impl/cw;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/cw;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 509
    iget-object v3, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/dg;->b()Ljava/net/URI;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Ljava/net/CookieHandler;->get(Ljava/net/URI;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    .line 512
    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/dg$b;Ljava/util/Map;)V

    .line 515
    :cond_6
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg$b;->a()Lcom/chartboost/sdk/impl/dg;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    .line 516
    return-void
.end method

.method private v()Lcom/chartboost/sdk/impl/cn;
    .locals 5

    .prologue
    .line 656
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->k()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 662
    :goto_0
    return-object v0

    .line 658
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->h()Ljava/lang/String;

    move-result-object v0

    .line 659
    if-nez v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/impl/da;->p()Ljava/lang/String;

    move-result-object v0

    .line 661
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v2

    .line 662
    new-instance v1, Lcom/chartboost/sdk/impl/cn;

    invoke-virtual {v2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/net/URL;)I

    move-result v2

    iget-object v4, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/dg;->i()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v3, v2, v0, v4}, Lcom/chartboost/sdk/impl/cn;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    goto :goto_0
.end method


# virtual methods
.method public a(Ljava/io/IOException;)Lcom/chartboost/sdk/impl/da;
    .locals 7

    .prologue
    .line 315
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    if-eqz v0, :cond_0

    .line 316
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/sdk/impl/dl;->a(Lcom/chartboost/sdk/impl/cd;Ljava/io/IOException;)V

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    instance-of v0, v0, Lcom/chartboost/sdk/impl/dk;

    if-eqz v0, :cond_5

    :cond_1
    const/4 v0, 0x1

    .line 320
    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    if-eqz v1, :cond_4

    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dl;->a()Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/da;->b(Ljava/io/IOException;)Z

    move-result v1

    if-eqz v1, :cond_4

    if-nez v0, :cond_6

    .line 324
    :cond_4
    const/4 v0, 0x0

    .line 330
    :goto_1
    return-object v0

    .line 319
    :cond_5
    const/4 v0, 0x0

    goto :goto_0

    .line 327
    :cond_6
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/da;->n()Lcom/chartboost/sdk/impl/cd;

    move-result-object v4

    .line 330
    new-instance v0, Lcom/chartboost/sdk/impl/da;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->i:Lcom/chartboost/sdk/impl/dg;

    iget-boolean v3, p0, Lcom/chartboost/sdk/impl/da;->c:Z

    iget-object v5, p0, Lcom/chartboost/sdk/impl/da;->e:Lcom/chartboost/sdk/impl/dl;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    check-cast v6, Lcom/chartboost/sdk/impl/dk;

    invoke-direct/range {v0 .. v6}, Lcom/chartboost/sdk/impl/da;-><init>(Lcom/chartboost/sdk/impl/ch;Lcom/chartboost/sdk/impl/dg;ZLcom/chartboost/sdk/impl/cd;Lcom/chartboost/sdk/impl/dl;Lcom/chartboost/sdk/impl/dk;)V

    goto :goto_1
.end method

.method public final a()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 151
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    if-eqz v0, :cond_1

    .line 204
    :cond_0
    :goto_0
    return-void

    .line 152
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 154
    :cond_2
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da;->u()V

    .line 155
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->f()Lcom/chartboost/sdk/impl/ci;

    move-result-object v2

    .line 157
    if-eqz v2, :cond_7

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-interface {v2, v0}, Lcom/chartboost/sdk/impl/ci;->a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    .line 160
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 161
    new-instance v3, Lcom/chartboost/sdk/impl/ct$a;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-direct {v3, v4, v5, v6, v0}, Lcom/chartboost/sdk/impl/ct$a;-><init>(JLcom/chartboost/sdk/impl/dg;Lcom/chartboost/sdk/impl/di;)V

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/ct$a;->a()Lcom/chartboost/sdk/impl/ct;

    move-result-object v3

    .line 162
    iget-object v4, v3, Lcom/chartboost/sdk/impl/ct;->c:Lcom/chartboost/sdk/impl/ck;

    iput-object v4, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    .line 163
    iget-object v4, v3, Lcom/chartboost/sdk/impl/ct;->a:Lcom/chartboost/sdk/impl/dg;

    iput-object v4, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    .line 165
    if-eqz v2, :cond_3

    .line 166
    iget-object v4, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    invoke-interface {v2, v4}, Lcom/chartboost/sdk/impl/ci;->a(Lcom/chartboost/sdk/impl/ck;)V

    .line 169
    :cond_3
    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    sget-object v4, Lcom/chartboost/sdk/impl/ck;->c:Lcom/chartboost/sdk/impl/ck;

    if-eq v2, v4, :cond_4

    .line 170
    iget-object v2, v3, Lcom/chartboost/sdk/impl/ct;->b:Lcom/chartboost/sdk/impl/di;

    iput-object v2, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    .line 173
    :cond_4
    if-eqz v0, :cond_5

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ck;->b()Z

    move-result v2

    if-nez v2, :cond_5

    .line 174
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->h()Lcom/chartboost/sdk/impl/di$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 177
    :cond_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ck;->a()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 179
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    if-nez v0, :cond_6

    .line 180
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da;->s()V

    .line 183
    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/cd;->a(Lcom/chartboost/sdk/impl/da;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/do;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    .line 187
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/da;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    if-nez v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/do;->a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    goto/16 :goto_0

    :cond_7
    move-object v0, v1

    .line 157
    goto :goto_1

    .line 193
    :cond_8
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    if-eqz v0, :cond_9

    .line 194
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->j()Lcom/chartboost/sdk/impl/ce;

    move-result-object v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ce;->a(Lcom/chartboost/sdk/impl/cd;)V

    .line 195
    iput-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    .line 199
    :cond_9
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    .line 200
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->h()Lcom/chartboost/sdk/impl/di$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->h()Lcom/chartboost/sdk/impl/di$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di$a;->b()Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/da;->a(Lcom/chartboost/sdk/impl/ee;)V

    goto/16 :goto_0
.end method

.method public a(Lcom/chartboost/sdk/impl/cw;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 667
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->e()Ljava/net/CookieHandler;

    move-result-object v0

    .line 668
    if-eqz v0, :cond_0

    .line 669
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dg;->b()Ljava/net/URI;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, v2}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/cw;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/net/CookieHandler;->put(Ljava/net/URI;Ljava/util/Map;)V

    .line 671
    :cond_0
    return-void
.end method

.method public b()V
    .locals 4

    .prologue
    .line 251
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/da;->b:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 252
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/da;->b:J

    .line 253
    return-void
.end method

.method c()Z
    .locals 1

    .prologue
    .line 256
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/db;->a(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public final d()Lcom/chartboost/sdk/impl/ed;
    .locals 1

    .prologue
    .line 261
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 262
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    return-object v0
.end method

.method public final e()Lcom/chartboost/sdk/impl/dq;
    .locals 1

    .prologue
    .line 266
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    .line 267
    if-eqz v0, :cond_0

    .line 269
    :goto_0
    return-object v0

    .line 268
    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/da;->d()Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    .line 269
    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/ed;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final f()Z
    .locals 1

    .prologue
    .line 275
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final g()Lcom/chartboost/sdk/impl/dg;
    .locals 1

    .prologue
    .line 283
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    return-object v0
.end method

.method public final h()Lcom/chartboost/sdk/impl/di;
    .locals 1

    .prologue
    .line 289
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 290
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    return-object v0
.end method

.method public final i()Lcom/chartboost/sdk/impl/ee;
    .locals 1

    .prologue
    .line 294
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->p:Lcom/chartboost/sdk/impl/ee;

    return-object v0
.end method

.method public final j()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 299
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->q:Ljava/io/InputStream;

    .line 300
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/da;->i()Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/ee;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->k()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->q:Ljava/io/InputStream;

    goto :goto_0
.end method

.method public final k()Lcom/chartboost/sdk/impl/cd;
    .locals 1

    .prologue
    .line 306
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    return-object v0
.end method

.method public l()Lcom/chartboost/sdk/impl/cl;
    .locals 1

    .prologue
    .line 348
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->f:Lcom/chartboost/sdk/impl/cl;

    return-object v0
.end method

.method public final m()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 371
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    if-eqz v0, :cond_0

    .line 372
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/do;->c()V

    .line 374
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    .line 375
    return-void
.end method

.method public final n()Lcom/chartboost/sdk/impl/cd;
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 382
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    if-eqz v1, :cond_1

    .line 384
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 390
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->p:Lcom/chartboost/sdk/impl/ee;

    if-nez v1, :cond_2

    .line 391
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 392
    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    .line 411
    :goto_1
    return-object v0

    .line 385
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    if-eqz v1, :cond_0

    .line 386
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    goto :goto_0

    .line 397
    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->p:Lcom/chartboost/sdk/impl/ee;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 400
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->q:Ljava/io/InputStream;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 403
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/do;->d()Z

    move-result v1

    if-nez v1, :cond_3

    .line 404
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 405
    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    goto :goto_1

    .line 409
    :cond_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    .line 410
    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    move-object v0, v1

    .line 411
    goto :goto_1
.end method

.method public final o()Z
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 449
    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/dg;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HEAD"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 468
    :cond_0
    :goto_0
    return v0

    .line 453
    :cond_1
    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/di;->c()I

    move-result v2

    .line 454
    const/16 v3, 0x64

    if-lt v2, v3, :cond_2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_3

    :cond_2
    const/16 v3, 0xcc

    if-eq v2, v3, :cond_3

    const/16 v3, 0x130

    if-eq v2, v3, :cond_3

    move v0, v1

    .line 457
    goto :goto_0

    .line 463
    :cond_3
    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/di;)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_4

    const-string v2, "chunked"

    iget-object v3, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    const-string v4, "Transfer-Encoding"

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/impl/di;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_4
    move v0, v1

    .line 465
    goto :goto_0
.end method

.method public final q()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v4, -0x1

    .line 534
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    if-eqz v0, :cond_1

    .line 608
    :cond_0
    :goto_0
    return-void

    .line 535
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call sendRequest() first!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 536
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ck;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 539
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dq;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dx;->l()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    .line 540
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dq;->a()V

    .line 543
    :cond_3
    iget-wide v0, p0, Lcom/chartboost/sdk/impl/da;->b:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_5

    .line 544
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/dg;)J

    move-result-wide v0

    cmp-long v0, v0, v4

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    instance-of v0, v0, Lcom/chartboost/sdk/impl/dk;

    if-eqz v0, :cond_4

    .line 546
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    check-cast v0, Lcom/chartboost/sdk/impl/dk;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dk;->b()J

    move-result-wide v0

    .line 547
    iget-object v2, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/dg;->f()Lcom/chartboost/sdk/impl/dg$b;

    move-result-object v2

    const-string v3, "Content-Length"

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/chartboost/sdk/impl/dg$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/dg$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg$b;->a()Lcom/chartboost/sdk/impl/dg;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    .line 551
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/do;->b(Lcom/chartboost/sdk/impl/dg;)V

    .line 554
    :cond_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    if-eqz v0, :cond_6

    .line 555
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    if-eqz v0, :cond_7

    .line 557
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->l:Lcom/chartboost/sdk/impl/dq;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dq;->close()V

    .line 561
    :goto_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    instance-of v0, v0, Lcom/chartboost/sdk/impl/dk;

    if-eqz v0, :cond_6

    .line 562
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    check-cast v0, Lcom/chartboost/sdk/impl/dk;

    invoke-interface {v1, v0}, Lcom/chartboost/sdk/impl/do;->a(Lcom/chartboost/sdk/impl/dk;)V

    .line 566
    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/do;->a()V

    .line 568
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/do;->b()Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->j:Lcom/chartboost/sdk/impl/dg;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cd;->i()Lcom/chartboost/sdk/impl/cf;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/cf;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    sget-object v1, Lcom/chartboost/sdk/impl/df;->b:Ljava/lang/String;

    iget-wide v2, p0, Lcom/chartboost/sdk/impl/da;->b:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/di$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    sget-object v1, Lcom/chartboost/sdk/impl/df;->c:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/di$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/ck;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di$b;->a()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    .line 575
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->d:Lcom/chartboost/sdk/impl/cd;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/di;->e()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cd;->a(I)V

    .line 576
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->g()Lcom/chartboost/sdk/impl/cw;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/da;->a(Lcom/chartboost/sdk/impl/cw;)V

    .line 578
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->m:Lcom/chartboost/sdk/impl/ck;

    sget-object v1, Lcom/chartboost/sdk/impl/ck;->b:Lcom/chartboost/sdk/impl/ck;

    if-ne v0, v1, :cond_9

    .line 579
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di;->a(Lcom/chartboost/sdk/impl/di;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 580
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/do;->e()V

    .line 581
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/da;->m()V

    .line 582
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/da;->a(Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->n:Lcom/chartboost/sdk/impl/di;

    .line 586
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->f()Lcom/chartboost/sdk/impl/ci;

    move-result-object v0

    .line 587
    invoke-interface {v0}, Lcom/chartboost/sdk/impl/ci;->a()V

    .line 588
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da;->r()Lcom/chartboost/sdk/impl/di;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/chartboost/sdk/impl/ci;->a(Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/di;)V

    .line 590
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->h()Lcom/chartboost/sdk/impl/di$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 591
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->h()Lcom/chartboost/sdk/impl/di$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di$a;->b()Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/da;->a(Lcom/chartboost/sdk/impl/ee;)V

    goto/16 :goto_0

    .line 559
    :cond_7
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->k:Lcom/chartboost/sdk/impl/ed;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/ed;->close()V

    goto/16 :goto_1

    .line 595
    :cond_8
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->r:Lcom/chartboost/sdk/impl/di;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->h()Lcom/chartboost/sdk/impl/di$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cs;->a(Ljava/io/Closeable;)V

    .line 599
    :cond_9
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/da;->o()Z

    move-result v0

    if-nez v0, :cond_a

    .line 601
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->s:Ljava/net/CacheRequest;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/do;->a(Ljava/net/CacheRequest;)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->o:Lcom/chartboost/sdk/impl/ee;

    .line 602
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->o:Lcom/chartboost/sdk/impl/ee;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da;->p:Lcom/chartboost/sdk/impl/ee;

    goto/16 :goto_0

    .line 606
    :cond_a
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da;->t()V

    .line 607
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da;->g:Lcom/chartboost/sdk/impl/do;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da;->s:Ljava/net/CacheRequest;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/do;->a(Ljava/net/CacheRequest;)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/da;->a(Lcom/chartboost/sdk/impl/ee;)V

    goto/16 :goto_0
.end method
