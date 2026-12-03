.class public final Lcom/chartboost/sdk/impl/dc;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/do;


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/da;

.field private final b:Lcom/chartboost/sdk/impl/cy;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/cy;)V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    .line 30
    iput-object p2, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    .line 31
    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/ed;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v4, -0x1

    .line 34
    invoke-static {p1}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/dg;)J

    move-result-wide v2

    .line 36
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/da;->c:Z

    if-eqz v0, :cond_2

    .line 37
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, v2, v0

    if-lez v0, :cond_0

    .line 38
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Use setFixedLengthStreamingMode() or setChunkedStreamingMode() for requests larger than 2 GiB."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 42
    :cond_0
    cmp-long v0, v2, v4

    if-eqz v0, :cond_1

    .line 44
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/dc;->b(Lcom/chartboost/sdk/impl/dg;)V

    .line 45
    new-instance v0, Lcom/chartboost/sdk/impl/dk;

    long-to-int v1, v2

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/dk;-><init>(I)V

    .line 63
    :goto_0
    return-object v0

    .line 50
    :cond_1
    new-instance v0, Lcom/chartboost/sdk/impl/dk;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/dk;-><init>()V

    goto :goto_0

    .line 54
    :cond_2
    const-string v0, "chunked"

    const-string v1, "Transfer-Encoding"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/dg;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 56
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/dc;->b(Lcom/chartboost/sdk/impl/dg;)V

    .line 57
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cy;->f()Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    goto :goto_0

    .line 60
    :cond_3
    cmp-long v0, v2, v4

    if-eqz v0, :cond_4

    .line 62
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/dc;->b(Lcom/chartboost/sdk/impl/dg;)V

    .line 63
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0, v2, v3}, Lcom/chartboost/sdk/impl/cy;->a(J)Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    goto :goto_0

    .line 66
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot stream a request body without chunked encoding or a known content length!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(Ljava/net/CacheRequest;)Lcom/chartboost/sdk/impl/ee;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 133
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->o()Z

    move-result v0

    if-nez v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, p1, v2, v3}, Lcom/chartboost/sdk/impl/cy;->a(Ljava/net/CacheRequest;J)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    .line 149
    :goto_0
    return-object v0

    .line 137
    :cond_0
    const-string v0, "chunked"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/da;->h()Lcom/chartboost/sdk/impl/di;

    move-result-object v1

    const-string v2, "Transfer-Encoding"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/di;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0, p1, v1}, Lcom/chartboost/sdk/impl/cy;->a(Ljava/net/CacheRequest;Lcom/chartboost/sdk/impl/da;)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    goto :goto_0

    .line 141
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->h()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/df;->a(Lcom/chartboost/sdk/impl/di;)J

    move-result-wide v0

    .line 142
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_2

    .line 143
    iget-object v2, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v2, p1, v0, v1}, Lcom/chartboost/sdk/impl/cy;->a(Ljava/net/CacheRequest;J)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    goto :goto_0

    .line 149
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/cy;->a(Ljava/net/CacheRequest;)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    goto :goto_0
.end method

.method public a()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 71
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cy;->d()V

    .line 72
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/dk;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 75
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/dk;)V

    .line 76
    return-void
.end method

.method public b()Lcom/chartboost/sdk/impl/di$b;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 99
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cy;->e()Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    return-object v0
.end method

.method public b(Lcom/chartboost/sdk/impl/dg;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 91
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->b()V

    .line 92
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->k()Lcom/chartboost/sdk/impl/cd;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->b()Lcom/chartboost/sdk/impl/cl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cl;->b()Ljava/net/Proxy;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/da;->k()Lcom/chartboost/sdk/impl/cd;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cd;->k()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/chartboost/sdk/impl/dh;->a(Lcom/chartboost/sdk/impl/dg;Ljava/net/Proxy$Type;I)Ljava/lang/String;

    move-result-object v0

    .line 95
    iget-object v1, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/dg;->g()Lcom/chartboost/sdk/impl/cw;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cw;Ljava/lang/String;)V

    .line 96
    return-void
.end method

.method public c()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 103
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dc;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cy;->a()V

    .line 108
    :goto_0
    return-void

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cy;->b()V

    goto :goto_0
.end method

.method public d()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 112
    const-string v1, "close"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/da;->g()Lcom/chartboost/sdk/impl/dg;

    move-result-object v2

    const-string v3, "Connection"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/dg;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 125
    :cond_0
    :goto_0
    return v0

    .line 117
    :cond_1
    const-string v1, "close"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dc;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/da;->h()Lcom/chartboost/sdk/impl/di;

    move-result-object v2

    const-string v3, "Connection"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/di;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 121
    iget-object v1, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cy;->c()Z

    move-result v1

    if-nez v1, :cond_0

    .line 125
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public e()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 129
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dc;->b:Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cy;->g()V

    .line 130
    return-void
.end method
