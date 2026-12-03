.class public final Lcom/chartboost/sdk/impl/cd;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/ce;

.field private final b:Lcom/chartboost/sdk/impl/cl;

.field private c:Ljava/net/Socket;

.field private d:Ljava/io/InputStream;

.field private e:Ljava/io/OutputStream;

.field private f:Lcom/chartboost/sdk/impl/dr;

.field private g:Lcom/chartboost/sdk/impl/dq;

.field private h:Z

.field private i:Lcom/chartboost/sdk/impl/cy;

.field private j:Lcom/chartboost/sdk/impl/eu;

.field private k:I

.field private l:J

.field private m:Lcom/chartboost/sdk/impl/cf;

.field private n:I


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ce;Lcom/chartboost/sdk/impl/cl;)V
    .locals 1

    .prologue
    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cd;->h:Z

    .line 83
    const/4 v0, 0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cd;->k:I

    .line 89
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cd;->a:Lcom/chartboost/sdk/impl/ce;

    .line 90
    iput-object p2, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    .line 91
    return-void
.end method

.method private a(Lcom/chartboost/sdk/impl/cn;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 117
    invoke-static {}, Lcom/chartboost/sdk/impl/cr;->a()Lcom/chartboost/sdk/impl/cr;

    move-result-object v5

    .line 120
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cd;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/cd;->b(Lcom/chartboost/sdk/impl/cn;)V

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cb;->d:Ljavax/net/ssl/SSLSocketFactory;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/cb;->b:Ljava/lang/String;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v6, v6, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget v6, v6, Lcom/chartboost/sdk/impl/cb;->c:I

    invoke-virtual {v0, v1, v2, v6, v3}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    .line 127
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    .line 128
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-boolean v1, v1, Lcom/chartboost/sdk/impl/cl;->d:Z

    if-eqz v1, :cond_3

    .line 129
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cb;->b:Ljava/lang/String;

    invoke-virtual {v5, v0, v1}, Lcom/chartboost/sdk/impl/cr;->a(Ljavax/net/ssl/SSLSocket;Ljava/lang/String;)V

    .line 134
    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-boolean v1, v1, Lcom/chartboost/sdk/impl/cl;->d:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cb;->g:Ljava/util/List;

    sget-object v2, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cb;->g:Ljava/util/List;

    sget-object v2, Lcom/chartboost/sdk/impl/cj;->b:Lcom/chartboost/sdk/impl/cj;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_1
    move v2, v3

    .line 139
    :goto_1
    if-eqz v2, :cond_2

    .line 140
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cb;->g:Ljava/util/List;

    sget-object v6, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    invoke-interface {v1, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cb;->g:Ljava/util/List;

    sget-object v6, Lcom/chartboost/sdk/impl/cj;->b:Lcom/chartboost/sdk/impl/cj;

    invoke-interface {v1, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 142
    sget-object v1, Lcom/chartboost/sdk/impl/cs;->f:Ljava/util/List;

    invoke-virtual {v5, v0, v1}, Lcom/chartboost/sdk/impl/cr;->a(Ljavax/net/ssl/SSLSocket;Ljava/util/List;)V

    .line 151
    :cond_2
    :goto_2
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 154
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cb;->e:Ljavax/net/ssl/HostnameVerifier;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v6, v6, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v6, v6, Lcom/chartboost/sdk/impl/cb;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object v7

    invoke-interface {v1, v6, v7}, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 155
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hostname \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/cb;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' was not verified"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_3
    invoke-virtual {v5, v0}, Lcom/chartboost/sdk/impl/cr;->a(Ljavax/net/ssl/SSLSocket;)V

    goto/16 :goto_0

    :cond_4
    move v2, v4

    .line 134
    goto :goto_1

    .line 143
    :cond_5
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cb;->g:Ljava/util/List;

    sget-object v6, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    invoke-interface {v1, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 144
    sget-object v1, Lcom/chartboost/sdk/impl/cs;->h:Ljava/util/List;

    invoke-virtual {v5, v0, v1}, Lcom/chartboost/sdk/impl/cr;->a(Ljavax/net/ssl/SSLSocket;Ljava/util/List;)V

    goto :goto_2

    .line 146
    :cond_6
    sget-object v1, Lcom/chartboost/sdk/impl/cs;->g:Ljava/util/List;

    invoke-virtual {v5, v0, v1}, Lcom/chartboost/sdk/impl/cr;->a(Ljavax/net/ssl/SSLSocket;Ljava/util/List;)V

    goto :goto_2

    .line 158
    :cond_7
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/cd;->e:Ljava/io/OutputStream;

    .line 159
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/cd;->d:Ljava/io/InputStream;

    .line 160
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/impl/cf;->a(Ljavax/net/ssl/SSLSession;)Lcom/chartboost/sdk/impl/cf;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/cd;->m:Lcom/chartboost/sdk/impl/cf;

    .line 161
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/cd;->o()V

    .line 164
    sget-object v1, Lcom/chartboost/sdk/impl/cj;->c:Lcom/chartboost/sdk/impl/cj;

    .line 165
    if-eqz v2, :cond_8

    invoke-virtual {v5, v0}, Lcom/chartboost/sdk/impl/cr;->b(Ljavax/net/ssl/SSLSocket;)Lcom/chartboost/sdk/impl/ds;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 166
    invoke-static {v2}, Lcom/chartboost/sdk/impl/cs;->a(Lcom/chartboost/sdk/impl/ds;)Lcom/chartboost/sdk/impl/cj;

    move-result-object v1

    .line 169
    :cond_8
    iget-boolean v2, v1, Lcom/chartboost/sdk/impl/cj;->e:Z

    if-eqz v2, :cond_9

    .line 170
    invoke-virtual {v0, v4}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    .line 171
    new-instance v0, Lcom/chartboost/sdk/impl/eu$a;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cb;->a()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/chartboost/sdk/impl/cd;->f:Lcom/chartboost/sdk/impl/dr;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/cd;->g:Lcom/chartboost/sdk/impl/dq;

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/chartboost/sdk/impl/eu$a;-><init>(Ljava/lang/String;ZLcom/chartboost/sdk/impl/dr;Lcom/chartboost/sdk/impl/dq;)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/eu$a;->a(Lcom/chartboost/sdk/impl/cj;)Lcom/chartboost/sdk/impl/eu$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/eu$a;->a()Lcom/chartboost/sdk/impl/eu;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    .line 173
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/eu;->e()V

    .line 177
    :goto_3
    return-void

    .line 175
    :cond_9
    new-instance v0, Lcom/chartboost/sdk/impl/cy;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->a:Lcom/chartboost/sdk/impl/ce;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->f:Lcom/chartboost/sdk/impl/dr;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/cd;->g:Lcom/chartboost/sdk/impl/dq;

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/chartboost/sdk/impl/cy;-><init>(Lcom/chartboost/sdk/impl/ce;Lcom/chartboost/sdk/impl/cd;Lcom/chartboost/sdk/impl/dr;Lcom/chartboost/sdk/impl/dq;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->i:Lcom/chartboost/sdk/impl/cy;

    goto :goto_3
.end method

.method private b(Lcom/chartboost/sdk/impl/cn;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 326
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->d:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/ee;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v1

    .line 327
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->e:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Ljava/io/OutputStream;)Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/ed;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    .line 328
    new-instance v2, Lcom/chartboost/sdk/impl/cy;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/cd;->a:Lcom/chartboost/sdk/impl/ce;

    invoke-direct {v2, v3, p0, v1, v0}, Lcom/chartboost/sdk/impl/cy;-><init>(Lcom/chartboost/sdk/impl/ce;Lcom/chartboost/sdk/impl/cd;Lcom/chartboost/sdk/impl/dr;Lcom/chartboost/sdk/impl/dq;)V

    .line 329
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cn;->b()Lcom/chartboost/sdk/impl/dg;

    move-result-object v0

    .line 330
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cn;->a()Ljava/lang/String;

    move-result-object v3

    .line 332
    :cond_0
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dg;->d()Lcom/chartboost/sdk/impl/cw;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cw;Ljava/lang/String;)V

    .line 333
    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cy;->d()V

    .line 334
    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cy;->e()Lcom/chartboost/sdk/impl/di$b;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di$b;->a()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    .line 335
    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cy;->g()V

    .line 337
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->c()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    .line 353
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected response code for CONNECT: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->c()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 341
    :sswitch_0
    invoke-interface {v1}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dx;->l()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 342
    new-instance v0, Ljava/io/IOException;

    const-string v1, "TLS tunnel buffered too many bytes!"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 347
    :sswitch_1
    iget-object v4, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v4, v4, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v4, v4, Lcom/chartboost/sdk/impl/cb;->f:Lcom/chartboost/sdk/impl/cg;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v5, v5, Lcom/chartboost/sdk/impl/cl;->b:Ljava/net/Proxy;

    invoke-static {v4, v0, v5}, Lcom/chartboost/sdk/impl/cx;->a(Lcom/chartboost/sdk/impl/cg;Lcom/chartboost/sdk/impl/di;Ljava/net/Proxy;)Lcom/chartboost/sdk/impl/dg;

    move-result-object v0

    .line 349
    if-nez v0, :cond_0

    .line 350
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to authenticate with proxy"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 344
    :cond_1
    return-void

    .line 337
    nop

    :sswitch_data_0
    .sparse-switch
        0xc8 -> :sswitch_0
        0x197 -> :sswitch_1
    .end sparse-switch
.end method

.method private o()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 360
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->d:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/ee;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->f:Lcom/chartboost/sdk/impl/dr;

    .line 361
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->e:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Ljava/io/OutputStream;)Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/ed;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->g:Lcom/chartboost/sdk/impl/dq;

    .line 362
    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/da;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 268
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/dm;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/dm;-><init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/eu;)V

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/impl/dc;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->i:Lcom/chartboost/sdk/impl/cy;

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/dc;-><init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/cy;)V

    goto :goto_0
.end method

.method public a(I)V
    .locals 0

    .prologue
    .line 291
    iput p1, p0, Lcom/chartboost/sdk/impl/cd;->k:I

    .line 292
    return-void
.end method

.method public a(IILcom/chartboost/sdk/impl/cn;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 95
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cd;->h:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "already connected"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cl;->b:Ljava/net/Proxy;

    invoke-virtual {v0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    sget-object v1, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    if-eq v0, v1, :cond_1

    new-instance v0, Ljava/net/Socket;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/cl;->b:Ljava/net/Proxy;

    invoke-direct {v0, v1}, Ljava/net/Socket;-><init>(Ljava/net/Proxy;)V

    :goto_0
    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    .line 98
    invoke-static {}, Lcom/chartboost/sdk/impl/cr;->a()Lcom/chartboost/sdk/impl/cr;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/cl;->c:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v1, v2, p1}, Lcom/chartboost/sdk/impl/cr;->a(Ljava/net/Socket;Ljava/net/InetSocketAddress;I)V

    .line 99
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0, p2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->d:Ljava/io/InputStream;

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->e:Ljava/io/OutputStream;

    .line 103
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cb;->d:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v0, :cond_2

    .line 104
    invoke-direct {p0, p3}, Lcom/chartboost/sdk/impl/cd;->a(Lcom/chartboost/sdk/impl/cn;)V

    .line 109
    :goto_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/cd;->h:Z

    .line 110
    return-void

    .line 97
    :cond_1
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    goto :goto_0

    .line 106
    :cond_2
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/cd;->o()V

    .line 107
    new-instance v0, Lcom/chartboost/sdk/impl/cy;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cd;->a:Lcom/chartboost/sdk/impl/ce;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->f:Lcom/chartboost/sdk/impl/dr;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/cd;->g:Lcom/chartboost/sdk/impl/dq;

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/chartboost/sdk/impl/cy;-><init>(Lcom/chartboost/sdk/impl/ce;Lcom/chartboost/sdk/impl/cd;Lcom/chartboost/sdk/impl/dr;Lcom/chartboost/sdk/impl/dq;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cd;->i:Lcom/chartboost/sdk/impl/cy;

    goto :goto_1
.end method

.method public a()Z
    .locals 1

    .prologue
    .line 181
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cd;->h:Z

    return v0
.end method

.method public a(J)Z
    .locals 5

    .prologue
    .line 251
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cd;->h()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, p1

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()Lcom/chartboost/sdk/impl/cl;
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    return-object v0
.end method

.method public b(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 304
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/cd;->h:Z

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "updateReadTimeout - not connected"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 305
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0, p1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 306
    return-void
.end method

.method public c()Ljava/net/Socket;
    .locals 1

    .prologue
    .line 198
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 185
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    .line 186
    return-void
.end method

.method public d()Z
    .locals 1

    .prologue
    .line 203
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isInputShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isOutputShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public e()Z
    .locals 5

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 212
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->f:Lcom/chartboost/sdk/impl/dr;

    if-nez v2, :cond_1

    .line 232
    :cond_0
    :goto_0
    return v0

    .line 215
    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cd;->j()Z

    move-result v2

    if-nez v2, :cond_0

    .line 219
    :try_start_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getSoTimeout()I
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v3

    .line 221
    :try_start_1
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 222
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->f:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v2}, Lcom/chartboost/sdk/impl/dr;->e()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v2

    if-eqz v2, :cond_2

    .line 227
    :try_start_2
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v2, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    move v0, v1

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v2, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    goto :goto_0

    .line 229
    :catch_0
    move-exception v1

    goto :goto_0

    .line 227
    :catchall_0
    move-exception v2

    iget-object v4, p0, Lcom/chartboost/sdk/impl/cd;->c:Ljava/net/Socket;

    invoke-virtual {v4, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    throw v2
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 231
    :catch_1
    move-exception v0

    move v0, v1

    .line 232
    goto :goto_0
.end method

.method public f()V
    .locals 2

    .prologue
    .line 237
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "spdyConnection != null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 238
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chartboost/sdk/impl/cd;->l:J

    .line 239
    return-void
.end method

.method public g()Z
    .locals 1

    .prologue
    .line 243
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/eu;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public h()J
    .locals 2

    .prologue
    .line 259
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/chartboost/sdk/impl/cd;->l:J

    :goto_0
    return-wide v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/eu;->c()J

    move-result-wide v0

    goto :goto_0
.end method

.method public i()Lcom/chartboost/sdk/impl/cf;
    .locals 1

    .prologue
    .line 263
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->m:Lcom/chartboost/sdk/impl/cf;

    return-object v0
.end method

.method public j()Z
    .locals 1

    .prologue
    .line 278
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->j:Lcom/chartboost/sdk/impl/eu;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public k()I
    .locals 1

    .prologue
    .line 287
    iget v0, p0, Lcom/chartboost/sdk/impl/cd;->k:I

    return v0
.end method

.method public l()Z
    .locals 2

    .prologue
    .line 300
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cb;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cb;->d:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cd;->b:Lcom/chartboost/sdk/impl/cl;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/cl;->b:Ljava/net/Proxy;

    invoke-virtual {v0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    sget-object v1, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public m()V
    .locals 1

    .prologue
    .line 309
    iget v0, p0, Lcom/chartboost/sdk/impl/cd;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cd;->n:I

    .line 310
    return-void
.end method

.method public n()I
    .locals 1

    .prologue
    .line 317
    iget v0, p0, Lcom/chartboost/sdk/impl/cd;->n:I

    return v0
.end method
