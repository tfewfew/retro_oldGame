.class public final Lcom/chartboost/sdk/impl/cy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/cy$1;,
        Lcom/chartboost/sdk/impl/cy$f;,
        Lcom/chartboost/sdk/impl/cy$c;,
        Lcom/chartboost/sdk/impl/cy$e;,
        Lcom/chartboost/sdk/impl/cy$a;,
        Lcom/chartboost/sdk/impl/cy$b;,
        Lcom/chartboost/sdk/impl/cy$d;
    }
.end annotation


# static fields
.field private static final g:[B

.field private static final h:[B


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/ce;

.field private final b:Lcom/chartboost/sdk/impl/cd;

.field private final c:Lcom/chartboost/sdk/impl/dr;

.field private final d:Lcom/chartboost/sdk/impl/dq;

.field private e:I

.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 276
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chartboost/sdk/impl/cy;->g:[B

    .line 279
    const/4 v0, 0x5

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chartboost/sdk/impl/cy;->h:[B

    return-void

    .line 276
    :array_0
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
    .end array-data

    .line 279
    :array_1
    .array-data 1
        0x30t
        0xdt
        0xat
        0xdt
        0xat
    .end array-data
.end method

.method public constructor <init>(Lcom/chartboost/sdk/impl/ce;Lcom/chartboost/sdk/impl/cd;Lcom/chartboost/sdk/impl/dr;Lcom/chartboost/sdk/impl/dq;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 77
    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->f:I

    .line 81
    iput-object p1, p0, Lcom/chartboost/sdk/impl/cy;->a:Lcom/chartboost/sdk/impl/ce;

    .line 82
    iput-object p2, p0, Lcom/chartboost/sdk/impl/cy;->b:Lcom/chartboost/sdk/impl/cd;

    .line 83
    iput-object p3, p0, Lcom/chartboost/sdk/impl/cy;->c:Lcom/chartboost/sdk/impl/dr;

    .line 84
    iput-object p4, p0, Lcom/chartboost/sdk/impl/cy;->d:Lcom/chartboost/sdk/impl/dq;

    .line 85
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/cy;I)I
    .locals 0

    .prologue
    .line 58
    iput p1, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    return p1
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dq;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->d:Lcom/chartboost/sdk/impl/dq;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/cy;)I
    .locals 1

    .prologue
    .line 58
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    return v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/cy;I)I
    .locals 0

    .prologue
    .line 58
    iput p1, p0, Lcom/chartboost/sdk/impl/cy;->f:I

    return p1
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/cy;)I
    .locals 1

    .prologue
    .line 58
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->f:I

    return v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/cd;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->b:Lcom/chartboost/sdk/impl/cd;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/ce;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->a:Lcom/chartboost/sdk/impl/ce;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/cy;)Lcom/chartboost/sdk/impl/dr;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->c:Lcom/chartboost/sdk/impl/dr;

    return-object v0
.end method

.method static synthetic h()[B
    .locals 1

    .prologue
    .line 58
    sget-object v0, Lcom/chartboost/sdk/impl/cy;->h:[B

    return-object v0
.end method

.method static synthetic i()[B
    .locals 1

    .prologue
    .line 58
    sget-object v0, Lcom/chartboost/sdk/impl/cy;->g:[B

    return-object v0
.end method


# virtual methods
.method public a(J)Lcom/chartboost/sdk/impl/ed;
    .locals 3

    .prologue
    .line 199
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 200
    :cond_0
    const/4 v0, 0x2

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 201
    new-instance v0, Lcom/chartboost/sdk/impl/cy$d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/chartboost/sdk/impl/cy$d;-><init>(Lcom/chartboost/sdk/impl/cy;JLcom/chartboost/sdk/impl/cy$1;)V

    return-object v0
.end method

.method public a(Ljava/net/CacheRequest;)Lcom/chartboost/sdk/impl/ee;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 233
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_0
    const/4 v0, 0x5

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 235
    new-instance v0, Lcom/chartboost/sdk/impl/cy$f;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/cy$f;-><init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;)V

    return-object v0
.end method

.method public a(Ljava/net/CacheRequest;J)Lcom/chartboost/sdk/impl/ee;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 212
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 213
    :cond_0
    const/4 v0, 0x5

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 214
    new-instance v0, Lcom/chartboost/sdk/impl/cy$e;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/cy$e;-><init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;J)V

    return-object v0
.end method

.method public a(Ljava/net/CacheRequest;Lcom/chartboost/sdk/impl/da;)Lcom/chartboost/sdk/impl/ee;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 227
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 228
    :cond_0
    const/4 v0, 0x5

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 229
    new-instance v0, Lcom/chartboost/sdk/impl/cy$c;

    invoke-direct {v0, p0, p1, p2}, Lcom/chartboost/sdk/impl/cy$c;-><init>(Lcom/chartboost/sdk/impl/cy;Ljava/net/CacheRequest;Lcom/chartboost/sdk/impl/da;)V

    return-object v0
.end method

.method public a()V
    .locals 2

    .prologue
    .line 92
    const/4 v0, 0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->f:I

    .line 95
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    if-nez v0, :cond_0

    .line 96
    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->f:I

    .line 97
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->a:Lcom/chartboost/sdk/impl/ce;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cy;->b:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ce;->a(Lcom/chartboost/sdk/impl/cd;)V

    .line 99
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/cw$a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 166
    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->c:Lcom/chartboost/sdk/impl/dr;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/dr;->a(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 167
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cw$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    goto :goto_0

    .line 169
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/cw;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 126
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->d:Lcom/chartboost/sdk/impl/dq;

    invoke-interface {v0, p2}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v0

    const-string v1, "\r\n"

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    .line 128
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cw;->a()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 129
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cy;->d:Lcom/chartboost/sdk/impl/dq;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cw;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v1

    const-string v2, ": "

    invoke-interface {v1, v2}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v1

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cw;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    move-result-object v1

    const-string v2, "\r\n"

    invoke-interface {v1, v2}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    .line 128
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 134
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->d:Lcom/chartboost/sdk/impl/dq;

    const-string v1, "\r\n"

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/dq;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dq;

    .line 135
    const/4 v0, 0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 136
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/dk;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 205
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 206
    :cond_0
    const/4 v0, 0x3

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 207
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->d:Lcom/chartboost/sdk/impl/dq;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/dk;->a(Lcom/chartboost/sdk/impl/dq;)V

    .line 208
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/ee;I)Z
    .locals 3

    .prologue
    .line 178
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->b:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->c()Ljava/net/Socket;

    move-result-object v1

    .line 180
    :try_start_0
    invoke-virtual {v1}, Ljava/net/Socket;->getSoTimeout()I

    move-result v2

    .line 181
    invoke-virtual {v1, p2}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    :try_start_1
    invoke-static {p1, p2}, Lcom/chartboost/sdk/impl/cs;->a(Lcom/chartboost/sdk/impl/ee;I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v0

    .line 185
    :try_start_2
    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 188
    :goto_0
    return v0

    .line 185
    :catchall_0
    move-exception v0

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    throw v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 187
    :catch_0
    move-exception v0

    .line 188
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 106
    const/4 v0, 0x2

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->f:I

    .line 109
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    if-nez v0, :cond_0

    .line 110
    const/4 v0, 0x6

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 111
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->b:Lcom/chartboost/sdk/impl/cd;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cd;->close()V

    .line 113
    :cond_0
    return-void
.end method

.method public c()Z
    .locals 2

    .prologue
    .line 117
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public d()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 121
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->d:Lcom/chartboost/sdk/impl/dq;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dq;->a()V

    .line 122
    return-void
.end method

.method public e()Lcom/chartboost/sdk/impl/di$b;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    .line 140
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    if-eq v0, v4, :cond_0

    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 141
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cy;->c:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0, v4}, Lcom/chartboost/sdk/impl/dr;->a(Z)Ljava/lang/String;

    move-result-object v0

    .line 146
    new-instance v1, Lcom/chartboost/sdk/impl/dn;

    invoke-direct {v1, v0}, Lcom/chartboost/sdk/impl/dn;-><init>(Ljava/lang/String;)V

    .line 148
    new-instance v0, Lcom/chartboost/sdk/impl/di$b;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/di$b;-><init>()V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/dn;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    sget-object v2, Lcom/chartboost/sdk/impl/df;->e:Ljava/lang/String;

    sget-object v3, Lcom/chartboost/sdk/impl/cj;->c:Lcom/chartboost/sdk/impl/cj;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/cj;->d:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/ds;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/chartboost/sdk/impl/di$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    .line 152
    new-instance v2, Lcom/chartboost/sdk/impl/cw$a;

    invoke-direct {v2}, Lcom/chartboost/sdk/impl/cw$a;-><init>()V

    .line 153
    invoke-virtual {p0, v2}, Lcom/chartboost/sdk/impl/cy;->a(Lcom/chartboost/sdk/impl/cw$a;)V

    .line 154
    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cw$a;->a()Lcom/chartboost/sdk/impl/cw;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/cw;)Lcom/chartboost/sdk/impl/di$b;

    .line 156
    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dn;->c()I

    move-result v1

    const/16 v2, 0x64

    if-eq v1, v2, :cond_0

    .line 157
    const/4 v1, 0x4

    iput v1, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 158
    return-object v0
.end method

.method public f()Lcom/chartboost/sdk/impl/ed;
    .locals 3

    .prologue
    .line 193
    iget v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 194
    :cond_0
    const/4 v0, 0x2

    iput v0, p0, Lcom/chartboost/sdk/impl/cy;->e:I

    .line 195
    new-instance v0, Lcom/chartboost/sdk/impl/cy$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/impl/cy$b;-><init>(Lcom/chartboost/sdk/impl/cy;Lcom/chartboost/sdk/impl/cy$1;)V

    return-object v0
.end method

.method public g()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 222
    const/4 v0, 0x0

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lcom/chartboost/sdk/impl/cy;->a(Ljava/net/CacheRequest;J)Lcom/chartboost/sdk/impl/ee;

    .line 223
    return-void
.end method
