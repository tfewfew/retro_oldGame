.class public Lcom/chartboost/sdk/impl/bc;
.super Lcom/chartboost/sdk/impl/av;
.source "SourceFile"


# static fields
.field private static final v:Ljava/lang/String;

.field private static y:[B


# instance fields
.field private A:Lcom/chartboost/sdk/Libraries/e$a;

.field private w:[B

.field private x:Lcom/chartboost/sdk/Libraries/j;

.field private z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 18
    const-class v0, Lcom/chartboost/sdk/impl/bc;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/bc;->v:Ljava/lang/String;

    .line 24
    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/impl/bc;->y:[B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .prologue
    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/bc;->z:Z

    .line 29
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bc;->A:Lcom/chartboost/sdk/Libraries/e$a;

    .line 33
    const/16 v0, 0x18

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/NaCl;->randombytes(I)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bc;->w:[B

    .line 35
    invoke-static {}, Lcom/chartboost/sdk/Libraries/NaCl;->keypair()Lcom/chartboost/sdk/Libraries/j;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bc;->x:Lcom/chartboost/sdk/Libraries/j;

    .line 36
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/bc;->j:Z

    .line 37
    return-void
.end method

.method public static b(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/bc;
    .locals 4

    .prologue
    .line 77
    :try_start_0
    new-instance v0, Lcom/chartboost/sdk/impl/bc;

    const-string v1, "path"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "endpoint"

    invoke-virtual {p0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "identifier"

    invoke-virtual {p0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/bc;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v1, "method"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->g:Ljava/lang/String;

    .line 79
    const-string v1, "query"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->f()Ljava/util/Map;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->d:Ljava/util/Map;

    .line 80
    const-string v1, "body"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->c:Lcom/chartboost/sdk/Libraries/e$a;

    .line 81
    const-string v1, "headers"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->f()Ljava/util/Map;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->e:Ljava/util/Map;

    .line 82
    const-string v1, "ensureDelivery"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->i(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/chartboost/sdk/impl/bc;->l:Z

    .line 83
    const-string v1, "eventType"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/lang/String;

    .line 84
    const-string v1, "endPoint"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->o:Ljava/lang/String;

    .line 85
    const-string v1, "path"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->a:Ljava/lang/String;

    .line 86
    const-string v1, "identifier"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->p:Ljava/lang/String;

    .line 87
    const-string v1, "entity"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->f:Ljava/lang/Object;

    .line 88
    const-string v1, "preEncrypt"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    iput-object v1, v0, Lcom/chartboost/sdk/impl/bc;->A:Lcom/chartboost/sdk/Libraries/e$a;

    .line 89
    const-string v1, "isEncryptedCBRequest"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->i(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/chartboost/sdk/impl/bc;->j:Z

    .line 90
    const-string v1, "retryCount"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/chartboost/sdk/impl/bc;->r:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    :goto_0
    return-object v0

    .line 92
    :catch_0
    move-exception v0

    .line 93
    sget-object v1, Lcom/chartboost/sdk/impl/bc;->v:Ljava/lang/String;

    const-string v2, "Unable to deserialize failed request"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static l()[B
    .locals 1

    .prologue
    .line 108
    sget-object v0, Lcom/chartboost/sdk/impl/bc;->y:[B

    if-nez v0, :cond_0

    .line 109
    invoke-static {}, Lcom/chartboost/sdk/Libraries/NaCl;->a()[B

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/bc;->y:[B

    .line 110
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/bc;->y:[B

    return-object v0
.end method


# virtual methods
.method public a()Lcom/chartboost/sdk/Libraries/e$a;
    .locals 3

    .prologue
    .line 100
    invoke-super {p0}, Lcom/chartboost/sdk/impl/av;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 101
    const-string v1, "preEncrypt"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bc;->A:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 102
    const-string v1, "isEncryptedCBRequest"

    iget-boolean v2, p0, Lcom/chartboost/sdk/impl/bc;->j:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 103
    return-object v0
.end method

.method protected b()V
    .locals 4

    .prologue
    .line 123
    invoke-super {p0}, Lcom/chartboost/sdk/impl/av;->b()V

    .line 124
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->e:Ljava/util/Map;

    const-string v1, "Content-Type"

    const-string v2, "application/x-chartboost-encrypted"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->e:Ljava/util/Map;

    const-string v1, "Accept"

    const-string v2, "application/x-chartboost-encrypted"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/bc;->z:Z

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bc;->c(Z)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 128
    :try_start_0
    new-instance v1, Lorg/apache/http/entity/ByteArrayEntity;

    const-string v2, "body"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/apache/http/entity/ByteArrayEntity;-><init>([B)V

    .line 129
    iput-object v1, p0, Lcom/chartboost/sdk/impl/bc;->f:Ljava/lang/Object;

    .line 130
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc;->e:Ljava/util/Map;

    const-string v2, "X-Chartboost-Crypto-Nonce"

    const-string v3, "nonce"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc;->e:Ljava/util/Map;

    const-string v2, "X-Chartboost-Crypto-Public-Key"

    const-string v3, "publicKey"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    :goto_0
    return-void

    .line 134
    :catch_0
    move-exception v0

    .line 135
    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$a;->a:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v2, "failed to decrypt request data"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    .line 136
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Model/CBError;->a(Z)V

    goto :goto_0
.end method

.method public c(Z)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 7

    .prologue
    .line 44
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->A:Lcom/chartboost/sdk/Libraries/e$a;

    if-eqz v0, :cond_0

    .line 45
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->A:Lcom/chartboost/sdk/Libraries/e$a;

    .line 62
    :goto_0
    return-object v0

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->A:Lcom/chartboost/sdk/Libraries/e$a;

    if-nez v0, :cond_1

    if-nez p1, :cond_1

    .line 47
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc;->k()[B

    move-result-object v1

    invoke-static {}, Lcom/chartboost/sdk/impl/bc;->l()[B

    move-result-object v2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc;->m()Lcom/chartboost/sdk/Libraries/j;

    move-result-object v3

    iget-object v3, v3, Lcom/chartboost/sdk/Libraries/j;->b:[B

    invoke-static {v0, v1, v2, v3}, Lcom/chartboost/sdk/Libraries/NaCl;->encrypt([B[B[B[B)[B

    move-result-object v0

    .line 52
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc;->k()[B

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/b;->b([B)Ljava/lang/String;

    move-result-object v1

    .line 53
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc;->m()Lcom/chartboost/sdk/Libraries/j;

    move-result-object v2

    iget-object v2, v2, Lcom/chartboost/sdk/Libraries/j;->a:[B

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/b;->b([B)Ljava/lang/String;

    move-result-object v2

    .line 55
    const/4 v3, 0x3

    new-array v3, v3, [Lcom/chartboost/sdk/Libraries/e$b;

    const/4 v4, 0x0

    const-string v5, "body"

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v0}, Ljava/lang/String;-><init>([B)V

    invoke-static {v5, v6}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    const-string v4, "nonce"

    invoke-static {v4, v1}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "publicKey"

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v1

    aput-object v1, v3, v0

    invoke-static {v3}, Lcom/chartboost/sdk/Libraries/e;->a([Lcom/chartboost/sdk/Libraries/e$b;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    goto :goto_0

    .line 62
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public k()[B
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->w:[B

    return-object v0
.end method

.method protected m()Lcom/chartboost/sdk/Libraries/j;
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->x:Lcom/chartboost/sdk/Libraries/j;

    return-object v0
.end method
