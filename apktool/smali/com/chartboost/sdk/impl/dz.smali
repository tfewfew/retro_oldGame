.class final Lcom/chartboost/sdk/impl/dz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/dq;


# instance fields
.field public final a:Lcom/chartboost/sdk/impl/dx;

.field public final b:Lcom/chartboost/sdk/impl/ed;

.field private c:Z


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ed;)V
    .locals 1

    .prologue
    .line 33
    new-instance v0, Lcom/chartboost/sdk/impl/dx;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/dx;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/impl/dz;-><init>(Lcom/chartboost/sdk/impl/ed;Lcom/chartboost/sdk/impl/dx;)V

    .line 34
    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/impl/ed;Lcom/chartboost/sdk/impl/dx;)V
    .locals 2

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "sink == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 28
    :cond_0
    iput-object p2, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    .line 29
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dz;->b:Lcom/chartboost/sdk/impl/ed;

    .line 30
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/dz;)Z
    .locals 1

    .prologue
    .line 21
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/dz;->c:Z

    return v0
.end method

.method private e()V
    .locals 2

    .prologue
    .line 176
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/dz;->c:Z

    if-eqz v0, :cond_0

    .line 177
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_0
    return-void
.end method


# virtual methods
.method public a(I)Lcom/chartboost/sdk/impl/dq;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 78
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 79
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/dx;->d(I)Lcom/chartboost/sdk/impl/dx;

    .line 80
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    return-object v0
.end method

.method public a(Lcom/chartboost/sdk/impl/ds;)Lcom/chartboost/sdk/impl/dq;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 48
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 49
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/dx;->b(Lcom/chartboost/sdk/impl/ds;)Lcom/chartboost/sdk/impl/dx;

    .line 50
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    return-object v0
.end method

.method public a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 54
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/dx;->b(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dx;

    .line 56
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    return-object v0
.end method

.method public a([B)Lcom/chartboost/sdk/impl/dq;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 60
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 61
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/dx;->b([B)Lcom/chartboost/sdk/impl/dx;

    .line 62
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    return-object v0
.end method

.method public a([BII)Lcom/chartboost/sdk/impl/dq;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 66
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 67
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/dx;->c([BII)Lcom/chartboost/sdk/impl/dx;

    .line 68
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    return-object v0
.end method

.method public a()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 135
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 136
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    iget-wide v0, v0, Lcom/chartboost/sdk/impl/dx;->b:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->b:Lcom/chartboost/sdk/impl/ed;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    iget-wide v2, v2, Lcom/chartboost/sdk/impl/dx;->b:J

    invoke-interface {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/ed;->a(Lcom/chartboost/sdk/impl/dx;J)V

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->b:Lcom/chartboost/sdk/impl/ed;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/ed;->a()V

    .line 140
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/dx;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 43
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/dx;->a(Lcom/chartboost/sdk/impl/dx;J)V

    .line 44
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    .line 45
    return-void
.end method

.method public b(I)Lcom/chartboost/sdk/impl/dq;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 84
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 85
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/dx;->e(I)Lcom/chartboost/sdk/impl/dx;

    .line 86
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dz;->c()Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    return-object v0
.end method

.method public b()Lcom/chartboost/sdk/impl/dx;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    return-object v0
.end method

.method public c()Lcom/chartboost/sdk/impl/dq;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 90
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dz;->e()V

    .line 91
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dx;->n()J

    move-result-wide v0

    .line 92
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dz;->b:Lcom/chartboost/sdk/impl/ed;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-interface {v2, v3, v0, v1}, Lcom/chartboost/sdk/impl/ed;->a(Lcom/chartboost/sdk/impl/dx;J)V

    .line 93
    :cond_0
    return-object p0
.end method

.method public close()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 143
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/dz;->c:Z

    if-eqz v0, :cond_1

    .line 164
    :cond_0
    :goto_0
    return-void

    .line 147
    :cond_1
    const/4 v0, 0x0

    .line 149
    :try_start_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    iget-wide v2, v1, Lcom/chartboost/sdk/impl/dx;->b:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_2

    .line 150
    iget-object v1, p0, Lcom/chartboost/sdk/impl/dz;->b:Lcom/chartboost/sdk/impl/ed;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/dz;->a:Lcom/chartboost/sdk/impl/dx;

    iget-wide v4, v3, Lcom/chartboost/sdk/impl/dx;->b:J

    invoke-interface {v1, v2, v4, v5}, Lcom/chartboost/sdk/impl/ed;->a(Lcom/chartboost/sdk/impl/dx;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 157
    :cond_2
    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/dz;->b:Lcom/chartboost/sdk/impl/ed;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/ed;->close()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 161
    :cond_3
    :goto_2
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/dz;->c:Z

    .line 163
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ef;->a(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 158
    :catch_0
    move-exception v1

    .line 159
    if-nez v0, :cond_3

    move-object v0, v1

    goto :goto_2

    .line 152
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method public d()Ljava/io/OutputStream;
    .locals 1

    .prologue
    .line 97
    new-instance v0, Lcom/chartboost/sdk/impl/dz$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/dz$1;-><init>(Lcom/chartboost/sdk/impl/dz;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "buffer("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dz;->b:Lcom/chartboost/sdk/impl/ed;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
