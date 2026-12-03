.class public final Lcom/mediav/ads/sdk/e/e;
.super Ljava/lang/Object;


# static fields
.field private static BLOCK_SIZE:I = 0x10

.field private static bB:I = 0x1

.field private static bC:I = 0x2

.field private static bD:I = 0x3

.field private static bE:I = 0x80

.field private static final bF:Ljava/lang/String; = "\u637c\u777b\uf26b\u6fc5\u3001\u672b\ufed7\uab76\uca82\uc97d\ufa59\u47f0\uadd4\ua2af\u9ca4\u72c0\ub7fd\u9326\u363f\uf7cc\u34a5\ue5f1\u71d8\u3115\u04c7\u23c3\u1896\u059a\u0712\u80e2\ueb27\ub275\u0983\u2c1a\u1b6e\u5aa0\u523b\ud6b3\u29e3\u2f84\u53d1\u00ed\u20fc\ub15b\u6acb\ube39\u4a4c\u58cf\ud0ef\uaafb\u434d\u3385\u45f9\u027f\u503c\u9fa8\u51a3\u408f\u929d\u38f5\ubcb6\uda21\u10ff\uf3d2\ucd0c\u13ec\u5f97\u4417\uc4a7\u7e3d\u645d\u1973\u6081\u4fdc\u222a\u9088\u46ee\ub814\ude5e\u0bdb\ue032\u3a0a\u4906\u245c\uc2d3\uac62\u9195\ue479\ue7c8\u376d\u8dd5\u4ea9\u6c56\uf4ea\u657a\uae08\uba78\u252e\u1ca6\ub4c6\ue8dd\u741f\u4bbd\u8b8a\u703e\ub566\u4803\uf60e\u6135\u57b9\u86c1\u1d9e\ue1f8\u9811\u69d9\u8e94\u9b1e\u87e9\uce55\u28df\u8ca1\u890d\ubfe6\u4268\u4199\u2d0f\ub054\ubb16"

.field private static final bG:[B

.field private static final bH:[I

.field private static final bI:[I

.field private static final bJ:[I

.field private static final bK:[I

.field private static final bL:[B

.field private static final bM:[I

.field private static final bN:[I

.field private static final bO:[I

.field private static final bP:[I

.field private static final bQ:[I


# instance fields
.field private bR:I

.field private bS:I

.field private bT:I

.field private bU:[I

.field private bV:[I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    const/16 v13, 0xa

    const/4 v1, 0x1

    const/4 v6, 0x0

    const/16 v12, 0x100

    new-array v0, v12, [B

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bG:[B

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bH:[I

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bI:[I

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bJ:[I

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bK:[I

    new-array v0, v12, [B

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bL:[B

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bM:[I

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bN:[I

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bO:[I

    new-array v0, v12, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bP:[I

    new-array v0, v13, [I

    sput-object v0, Lcom/mediav/ads/sdk/e/e;->bQ:[I

    move v5, v6

    :goto_0
    if-lt v5, v12, :cond_0

    sget-object v0, Lcom/mediav/ads/sdk/e/e;->bQ:[I

    const/high16 v2, 0x1000000

    aput v2, v0, v6

    move v0, v1

    :goto_1
    if-lt v1, v13, :cond_3

    return-void

    :cond_0
    const-string v0, "\u637c\u777b\uf26b\u6fc5\u3001\u672b\ufed7\uab76\uca82\uc97d\ufa59\u47f0\uadd4\ua2af\u9ca4\u72c0\ub7fd\u9326\u363f\uf7cc\u34a5\ue5f1\u71d8\u3115\u04c7\u23c3\u1896\u059a\u0712\u80e2\ueb27\ub275\u0983\u2c1a\u1b6e\u5aa0\u523b\ud6b3\u29e3\u2f84\u53d1\u00ed\u20fc\ub15b\u6acb\ube39\u4a4c\u58cf\ud0ef\uaafb\u434d\u3385\u45f9\u027f\u503c\u9fa8\u51a3\u408f\u929d\u38f5\ubcb6\uda21\u10ff\uf3d2\ucd0c\u13ec\u5f97\u4417\uc4a7\u7e3d\u645d\u1973\u6081\u4fdc\u222a\u9088\u46ee\ub814\ude5e\u0bdb\ue032\u3a0a\u4906\u245c\uc2d3\uac62\u9195\ue479\ue7c8\u376d\u8dd5\u4ea9\u6c56\uf4ea\u657a\uae08\uba78\u252e\u1ca6\ub4c6\ue8dd\u741f\u4bbd\u8b8a\u703e\ub566\u4803\uf60e\u6135\u57b9\u86c1\u1d9e\ue1f8\u9811\u69d9\u8e94\u9b1e\u87e9\uce55\u28df\u8ca1\u890d\ubfe6\u4268\u4199\u2d0f\ub054\ubb16"

    ushr-int/lit8 v2, v5, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    and-int/lit8 v2, v5, 0x1

    if-nez v2, :cond_1

    ushr-int/lit8 v0, v0, 0x8

    :cond_1
    int-to-byte v0, v0

    and-int/lit16 v7, v0, 0xff

    shl-int/lit8 v0, v7, 0x1

    if-lt v0, v12, :cond_7

    xor-int/lit16 v0, v0, 0x11b

    move v4, v0

    :goto_2
    xor-int v8, v4, v7

    shl-int/lit8 v0, v5, 0x1

    if-lt v0, v12, :cond_6

    xor-int/lit16 v0, v0, 0x11b

    move v3, v0

    :goto_3
    shl-int/lit8 v0, v3, 0x1

    if-lt v0, v12, :cond_5

    xor-int/lit16 v0, v0, 0x11b

    move v2, v0

    :goto_4
    shl-int/lit8 v0, v2, 0x1

    if-lt v0, v12, :cond_2

    xor-int/lit16 v0, v0, 0x11b

    :cond_2
    xor-int v9, v0, v5

    xor-int v10, v9, v3

    xor-int v11, v9, v2

    xor-int/2addr v0, v2

    xor-int/2addr v0, v3

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bG:[B

    int-to-byte v3, v7

    aput-byte v3, v2, v5

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bH:[I

    shl-int/lit8 v3, v4, 0x18

    shl-int/lit8 v4, v7, 0x10

    or-int/2addr v3, v4

    shl-int/lit8 v4, v7, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v8

    aput v3, v2, v5

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bI:[I

    ushr-int/lit8 v4, v3, 0x8

    shl-int/lit8 v8, v3, 0x18

    or-int/2addr v4, v8

    aput v4, v2, v5

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bJ:[I

    ushr-int/lit8 v4, v3, 0x10

    shl-int/lit8 v8, v3, 0x10

    or-int/2addr v4, v8

    aput v4, v2, v5

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bK:[I

    ushr-int/lit8 v4, v3, 0x18

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v4

    aput v3, v2, v5

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bL:[B

    int-to-byte v3, v5

    aput-byte v3, v2, v7

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bM:[I

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v3, v9, 0x10

    or-int/2addr v0, v3

    shl-int/lit8 v3, v11, 0x8

    or-int/2addr v0, v3

    or-int/2addr v0, v10

    aput v0, v2, v7

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bN:[I

    ushr-int/lit8 v3, v0, 0x8

    shl-int/lit8 v4, v0, 0x18

    or-int/2addr v3, v4

    aput v3, v2, v7

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bO:[I

    ushr-int/lit8 v3, v0, 0x10

    shl-int/lit8 v4, v0, 0x10

    or-int/2addr v3, v4

    aput v3, v2, v7

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bP:[I

    ushr-int/lit8 v3, v0, 0x18

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v3

    aput v0, v2, v7

    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto/16 :goto_0

    :cond_3
    shl-int/lit8 v0, v0, 0x1

    if-lt v0, v12, :cond_4

    xor-int/lit16 v0, v0, 0x11b

    :cond_4
    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bQ:[I

    shl-int/lit8 v3, v0, 0x18

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    :cond_5
    move v2, v0

    goto :goto_4

    :cond_6
    move v3, v0

    goto/16 :goto_3

    :cond_7
    move v4, v0

    goto/16 :goto_2
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    iput-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    iput-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    return-void
.end method

.method private X()V
    .locals 10

    const/4 v0, 0x1

    iget v1, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    mul-int/lit8 v1, v1, 0x4

    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    aget v4, v4, v1

    aput v4, v2, v3

    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v4, v1, 0x1

    aget v3, v3, v4

    aput v3, v2, v0

    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v5, v1, 0x2

    aget v4, v4, v5

    aput v4, v2, v3

    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v5, v1, 0x3

    aget v4, v4, v5

    aput v4, v2, v3

    const/4 v2, 0x4

    add-int/lit8 v1, v1, -0x4

    :goto_0
    iget v3, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    if-lt v0, v3, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    aget v3, v3, v1

    aput v3, v0, v2

    iget-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v5, v1, 0x1

    aget v4, v4, v5

    aput v4, v0, v3

    iget-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v3, v2, 0x2

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v5, v1, 0x2

    aget v4, v4, v5

    aput v4, v0, v3

    iget-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v2, v2, 0x3

    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v1, v1, 0x3

    aget v1, v3, v1

    aput v1, v0, v2

    return-void

    :cond_0
    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    aget v3, v3, v1

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bM:[I

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v7, v3, 0x18

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    aget v5, v5, v6

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bN:[I

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v3, 0x10

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    xor-int/2addr v5, v6

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bO:[I

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v3, 0x8

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    xor-int/2addr v5, v6

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bP:[I

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v3, v3, 0xff

    aget-byte v3, v7, v3

    and-int/lit16 v3, v3, 0xff

    aget v3, v6, v3

    xor-int/2addr v3, v5

    aput v3, v4, v2

    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v4, v1, 0x1

    aget v3, v3, v4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v5, v2, 0x1

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bM:[I

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v3, 0x18

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bN:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v9, v3, 0x10

    and-int/lit16 v9, v9, 0xff

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    xor-int/2addr v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bO:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v9, v3, 0x8

    and-int/lit16 v9, v9, 0xff

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    xor-int/2addr v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bP:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v3, v3, 0xff

    aget-byte v3, v8, v3

    and-int/lit16 v3, v3, 0xff

    aget v3, v7, v3

    xor-int/2addr v3, v6

    aput v3, v4, v5

    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v4, v1, 0x2

    aget v3, v3, v4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v5, v2, 0x2

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bM:[I

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v3, 0x18

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bN:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v9, v3, 0x10

    and-int/lit16 v9, v9, 0xff

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    xor-int/2addr v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bO:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v9, v3, 0x8

    and-int/lit16 v9, v9, 0xff

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    xor-int/2addr v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bP:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v3, v3, 0xff

    aget-byte v3, v8, v3

    and-int/lit16 v3, v3, 0xff

    aget v3, v7, v3

    xor-int/2addr v3, v6

    aput v3, v4, v5

    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v4, v1, 0x3

    aget v3, v3, v4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v5, v2, 0x3

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bM:[I

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v3, 0x18

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bN:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v9, v3, 0x10

    and-int/lit16 v9, v9, 0xff

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    xor-int/2addr v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bO:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v9, v3, 0x8

    and-int/lit16 v9, v9, 0xff

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    xor-int/2addr v6, v7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bP:[I

    sget-object v8, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v3, v3, 0xff

    aget-byte v3, v8, v3

    and-int/lit16 v3, v3, 0xff

    aget v3, v7, v3

    xor-int/2addr v3, v6

    aput v3, v4, v5

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v1, v1, -0x4

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0
.end method

.method private a([BII)V
    .locals 3

    const/16 v0, 0x80

    if-eq p2, v0, :cond_0

    const/16 v0, 0xc0

    if-eq p2, v0, :cond_0

    const/16 v0, 0x100

    if-eq p2, v0, :cond_0

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid AES key size ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bits)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    ushr-int/lit8 v0, p2, 0x5

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    add-int/lit8 v0, v0, 0x6

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    invoke-direct {p0, p1}, Lcom/mediav/ads/sdk/e/e;->c([B)V

    invoke-direct {p0}, Lcom/mediav/ads/sdk/e/e;->X()V

    return-void
.end method

.method private c([B)V
    .locals 8

    const/4 v1, 0x0

    move v0, v1

    move v2, v1

    :goto_0
    iget v3, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    if-lt v2, v3, :cond_0

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    move v3, v0

    move v2, v1

    move v0, v1

    :goto_1
    iget v1, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    if-lt v3, v1, :cond_1

    return-void

    :cond_0
    iget-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    aget-byte v4, p1, v0

    shl-int/lit8 v4, v4, 0x18

    add-int/lit8 v5, v0, 0x1

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    add-int/lit8 v5, v0, 0x2

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    add-int/lit8 v5, v0, 0x3

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v4, v3, -0x1

    aget v1, v1, v4

    if-nez v0, :cond_2

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v5, v1, 0x10

    and-int/lit16 v5, v5, 0xff

    aget-byte v4, v4, v5

    shl-int/lit8 v4, v4, 0x18

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v6, v1, 0x8

    and-int/lit16 v6, v6, 0xff

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v6, v1, 0xff

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v1, v1, 0x18

    aget-byte v1, v5, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v4, v1

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bQ:[I

    add-int/lit8 v1, v2, 0x1

    aget v2, v5, v2

    xor-int/2addr v2, v4

    :goto_2
    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    iget-object v5, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    iget v6, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    sub-int v6, v3, v6

    aget v5, v5, v6

    xor-int/2addr v2, v5

    aput v2, v4, v3

    add-int/lit8 v2, v3, 0x1

    add-int/lit8 v0, v0, -0x1

    move v3, v2

    move v2, v1

    goto :goto_1

    :cond_2
    iget v4, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    const/16 v5, 0x8

    if-ne v4, v5, :cond_3

    const/4 v4, 0x4

    if-ne v0, v4, :cond_3

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v5, v1, 0x18

    aget-byte v4, v4, v5

    shl-int/lit8 v4, v4, 0x18

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v6, v1, 0x10

    and-int/lit16 v6, v6, 0xff

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v6, v1, 0x8

    and-int/lit16 v6, v6, 0xff

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v1, v1, 0xff

    aget-byte v1, v5, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v4

    move v7, v2

    move v2, v1

    move v1, v7

    goto :goto_2

    :cond_3
    move v7, v2

    move v2, v1

    move v1, v7

    goto :goto_2
.end method


# virtual methods
.method public final a([BI)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bS:I

    add-int/lit8 v0, v0, 0x6

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    iget v0, p0, Lcom/mediav/ads/sdk/e/e;->bT:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    invoke-direct {p0, p1}, Lcom/mediav/ads/sdk/e/e;->c([B)V

    invoke-direct {p0}, Lcom/mediav/ads/sdk/e/e;->X()V

    return-void
.end method

.method public final a([B[B)V
    .locals 11

    const/4 v4, 0x0

    const/4 v0, 0x0

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    xor-int v3, v0, v1

    const/4 v0, 0x4

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x5

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x6

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x7

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    xor-int v2, v0, v1

    const/16 v0, 0x8

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/16 v1, 0x9

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/16 v1, 0xa

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/16 v1, 0xb

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    const/4 v5, 0x2

    aget v1, v1, v5

    xor-int/2addr v1, v0

    const/16 v0, 0xc

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/16 v5, 0xd

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v0, v5

    const/16 v5, 0xe

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v0, v5

    const/16 v5, 0xf

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v0, v5

    iget-object v5, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    const/4 v6, 0x3

    aget v5, v5, v6

    xor-int/2addr v0, v5

    const/4 v5, 0x1

    move v8, v5

    move v5, v3

    move v3, v2

    move v2, v4

    :goto_0
    iget v4, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    if-lt v8, v4, :cond_0

    add-int/lit8 v2, v2, 0x4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    aget v4, v4, v2

    const/4 v6, 0x0

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v5, 0x18

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x18

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x1

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v3, 0x10

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x10

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x2

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v1, 0x8

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x8

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x3

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v8, v0, 0xff

    aget-byte v7, v7, v8

    xor-int/2addr v4, v7

    int-to-byte v4, v4

    aput-byte v4, p2, v6

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v6, v2, 0x1

    aget v4, v4, v6

    const/4 v6, 0x4

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v3, 0x18

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x18

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x5

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v1, 0x10

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x10

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x6

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v0, 0x8

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x8

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v8, v5, 0xff

    aget-byte v7, v7, v8

    xor-int/2addr v4, v7

    int-to-byte v4, v4

    aput-byte v4, p2, v6

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v6, v2, 0x2

    aget v4, v4, v6

    const/16 v6, 0x8

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v1, 0x18

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x18

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/16 v6, 0x9

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v0, 0x10

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x10

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/16 v6, 0xa

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v8, v5, 0x8

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x8

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/16 v6, 0xb

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v8, v3, 0xff

    aget-byte v7, v7, v8

    xor-int/2addr v4, v7

    int-to-byte v4, v4

    aput-byte v4, p2, v6

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v2, v2, 0x3

    aget v2, v4, v2

    const/16 v4, 0xc

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v0, v0, 0x18

    aget-byte v0, v6, v0

    ushr-int/lit8 v6, v2, 0x18

    xor-int/2addr v0, v6

    int-to-byte v0, v0

    aput-byte v0, p2, v4

    const/16 v0, 0xd

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v5, v5, 0x10

    and-int/lit16 v5, v5, 0xff

    aget-byte v4, v4, v5

    ushr-int/lit8 v5, v2, 0x10

    xor-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, p2, v0

    const/16 v0, 0xe

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bG:[B

    ushr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    aget-byte v3, v4, v3

    ushr-int/lit8 v4, v2, 0x8

    xor-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, p2, v0

    const/16 v0, 0xf

    sget-object v3, Lcom/mediav/ads/sdk/e/e;->bG:[B

    and-int/lit16 v1, v1, 0xff

    aget-byte v1, v3, v1

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    return-void

    :cond_0
    add-int/lit8 v7, v2, 0x4

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bH:[I

    ushr-int/lit8 v4, v5, 0x18

    aget v2, v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bI:[I

    ushr-int/lit8 v6, v3, 0x10

    and-int/lit16 v6, v6, 0xff

    aget v4, v4, v6

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bJ:[I

    ushr-int/lit8 v6, v1, 0x8

    and-int/lit16 v6, v6, 0xff

    aget v4, v4, v6

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bK:[I

    and-int/lit16 v6, v0, 0xff

    aget v4, v4, v6

    xor-int/2addr v2, v4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    aget v4, v4, v7

    xor-int v6, v2, v4

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bH:[I

    ushr-int/lit8 v4, v3, 0x18

    aget v2, v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bI:[I

    ushr-int/lit8 v9, v1, 0x10

    and-int/lit16 v9, v9, 0xff

    aget v4, v4, v9

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bJ:[I

    ushr-int/lit8 v9, v0, 0x8

    and-int/lit16 v9, v9, 0xff

    aget v4, v4, v9

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bK:[I

    and-int/lit16 v9, v5, 0xff

    aget v4, v4, v9

    xor-int/2addr v2, v4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v9, v7, 0x1

    aget v4, v4, v9

    xor-int/2addr v4, v2

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bH:[I

    ushr-int/lit8 v9, v1, 0x18

    aget v2, v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bI:[I

    ushr-int/lit8 v10, v0, 0x10

    and-int/lit16 v10, v10, 0xff

    aget v9, v9, v10

    xor-int/2addr v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bJ:[I

    ushr-int/lit8 v10, v5, 0x8

    and-int/lit16 v10, v10, 0xff

    aget v9, v9, v10

    xor-int/2addr v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bK:[I

    and-int/lit16 v10, v3, 0xff

    aget v9, v9, v10

    xor-int/2addr v2, v9

    iget-object v9, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v10, v7, 0x2

    aget v9, v9, v10

    xor-int/2addr v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bH:[I

    ushr-int/lit8 v0, v0, 0x18

    aget v0, v9, v0

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bI:[I

    ushr-int/lit8 v5, v5, 0x10

    and-int/lit16 v5, v5, 0xff

    aget v5, v9, v5

    xor-int/2addr v0, v5

    sget-object v5, Lcom/mediav/ads/sdk/e/e;->bJ:[I

    ushr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    aget v3, v5, v3

    xor-int/2addr v0, v3

    sget-object v3, Lcom/mediav/ads/sdk/e/e;->bK:[I

    and-int/lit16 v1, v1, 0xff

    aget v1, v3, v1

    xor-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    add-int/lit8 v3, v7, 0x3

    aget v1, v1, v3

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0x1

    move v3, v4

    move v5, v6

    move v8, v1

    move v1, v2

    move v2, v7

    goto/16 :goto_0
.end method

.method public final b([B[B)V
    .locals 11

    const/4 v4, 0x0

    const/4 v0, 0x0

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    xor-int v3, v0, v1

    const/4 v0, 0x4

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x5

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x6

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x7

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    xor-int v2, v0, v1

    const/16 v0, 0x8

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/16 v1, 0x9

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/16 v1, 0xa

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/16 v1, 0xb

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    const/4 v5, 0x2

    aget v1, v1, v5

    xor-int/2addr v1, v0

    const/16 v0, 0xc

    aget-byte v0, p1, v0

    shl-int/lit8 v0, v0, 0x18

    const/16 v5, 0xd

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v0, v5

    const/16 v5, 0xe

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v0, v5

    const/16 v5, 0xf

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v0, v5

    iget-object v5, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    const/4 v6, 0x3

    aget v5, v5, v6

    xor-int/2addr v0, v5

    const/4 v5, 0x1

    move v8, v5

    move v5, v3

    move v3, v2

    move v2, v4

    :goto_0
    iget v4, p0, Lcom/mediav/ads/sdk/e/e;->bR:I

    if-lt v8, v4, :cond_0

    add-int/lit8 v2, v2, 0x4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    aget v4, v4, v2

    const/4 v6, 0x0

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v5, 0x18

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x18

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x1

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v0, 0x10

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x10

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x2

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v1, 0x8

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x8

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x3

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    and-int/lit16 v8, v3, 0xff

    aget-byte v7, v7, v8

    xor-int/2addr v4, v7

    int-to-byte v4, v4

    aput-byte v4, p2, v6

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v6, v2, 0x1

    aget v4, v4, v6

    const/4 v6, 0x4

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v3, 0x18

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x18

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x5

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v5, 0x10

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x10

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x6

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v0, 0x8

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x8

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/4 v6, 0x7

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    and-int/lit16 v8, v1, 0xff

    aget-byte v7, v7, v8

    xor-int/2addr v4, v7

    int-to-byte v4, v4

    aput-byte v4, p2, v6

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v6, v2, 0x2

    aget v4, v4, v6

    const/16 v6, 0x8

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v1, 0x18

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x18

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/16 v6, 0x9

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v3, 0x10

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x10

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/16 v6, 0xa

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v8, v5, 0x8

    and-int/lit16 v8, v8, 0xff

    aget-byte v7, v7, v8

    ushr-int/lit8 v8, v4, 0x8

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, p2, v6

    const/16 v6, 0xb

    sget-object v7, Lcom/mediav/ads/sdk/e/e;->bL:[B

    and-int/lit16 v8, v0, 0xff

    aget-byte v7, v7, v8

    xor-int/2addr v4, v7

    int-to-byte v4, v4

    aput-byte v4, p2, v6

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v2, v2, 0x3

    aget v2, v4, v2

    const/16 v4, 0xc

    sget-object v6, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v0, v0, 0x18

    aget-byte v0, v6, v0

    ushr-int/lit8 v6, v2, 0x18

    xor-int/2addr v0, v6

    int-to-byte v0, v0

    aput-byte v0, p2, v4

    const/16 v0, 0xd

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v1, v1, 0x10

    and-int/lit16 v1, v1, 0xff

    aget-byte v1, v4, v1

    ushr-int/lit8 v4, v2, 0x10

    xor-int/2addr v1, v4

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    const/16 v0, 0xe

    sget-object v1, Lcom/mediav/ads/sdk/e/e;->bL:[B

    ushr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    aget-byte v1, v1, v3

    ushr-int/lit8 v3, v2, 0x8

    xor-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    const/16 v0, 0xf

    sget-object v1, Lcom/mediav/ads/sdk/e/e;->bL:[B

    and-int/lit16 v3, v5, 0xff

    aget-byte v1, v1, v3

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    return-void

    :cond_0
    add-int/lit8 v7, v2, 0x4

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bM:[I

    ushr-int/lit8 v4, v5, 0x18

    aget v2, v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bN:[I

    ushr-int/lit8 v6, v0, 0x10

    and-int/lit16 v6, v6, 0xff

    aget v4, v4, v6

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bO:[I

    ushr-int/lit8 v6, v1, 0x8

    and-int/lit16 v6, v6, 0xff

    aget v4, v4, v6

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bP:[I

    and-int/lit16 v6, v3, 0xff

    aget v4, v4, v6

    xor-int/2addr v2, v4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    aget v4, v4, v7

    xor-int v6, v2, v4

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bM:[I

    ushr-int/lit8 v4, v3, 0x18

    aget v2, v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bN:[I

    ushr-int/lit8 v9, v5, 0x10

    and-int/lit16 v9, v9, 0xff

    aget v4, v4, v9

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bO:[I

    ushr-int/lit8 v9, v0, 0x8

    and-int/lit16 v9, v9, 0xff

    aget v4, v4, v9

    xor-int/2addr v2, v4

    sget-object v4, Lcom/mediav/ads/sdk/e/e;->bP:[I

    and-int/lit16 v9, v1, 0xff

    aget v4, v4, v9

    xor-int/2addr v2, v4

    iget-object v4, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v9, v7, 0x1

    aget v4, v4, v9

    xor-int/2addr v4, v2

    sget-object v2, Lcom/mediav/ads/sdk/e/e;->bM:[I

    ushr-int/lit8 v9, v1, 0x18

    aget v2, v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bN:[I

    ushr-int/lit8 v10, v3, 0x10

    and-int/lit16 v10, v10, 0xff

    aget v9, v9, v10

    xor-int/2addr v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bO:[I

    ushr-int/lit8 v10, v5, 0x8

    and-int/lit16 v10, v10, 0xff

    aget v9, v9, v10

    xor-int/2addr v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bP:[I

    and-int/lit16 v10, v0, 0xff

    aget v9, v9, v10

    xor-int/2addr v2, v9

    iget-object v9, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v10, v7, 0x2

    aget v9, v9, v10

    xor-int/2addr v2, v9

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bM:[I

    ushr-int/lit8 v0, v0, 0x18

    aget v0, v9, v0

    sget-object v9, Lcom/mediav/ads/sdk/e/e;->bN:[I

    ushr-int/lit8 v1, v1, 0x10

    and-int/lit16 v1, v1, 0xff

    aget v1, v9, v1

    xor-int/2addr v0, v1

    sget-object v1, Lcom/mediav/ads/sdk/e/e;->bO:[I

    ushr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    aget v1, v1, v3

    xor-int/2addr v0, v1

    sget-object v1, Lcom/mediav/ads/sdk/e/e;->bP:[I

    and-int/lit16 v3, v5, 0xff

    aget v1, v1, v3

    xor-int/2addr v0, v1

    iget-object v1, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    add-int/lit8 v3, v7, 0x3

    aget v1, v1, v3

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0x1

    move v3, v4

    move v5, v6

    move v8, v1

    move v1, v2

    move v2, v7

    goto/16 :goto_0
.end method

.method protected final finalize()V
    .locals 4

    const/4 v3, 0x0

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    array-length v2, v2

    if-lt v0, v2, :cond_2

    iput-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    if-eqz v0, :cond_1

    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    array-length v2, v2

    if-lt v0, v2, :cond_3

    iput-object v3, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    :cond_1
    return-void

    :cond_2
    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bU:[I

    aput v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    iget-object v2, p0, Lcom/mediav/ads/sdk/e/e;->bV:[I

    aput v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method
