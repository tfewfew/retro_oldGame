.class public final Lcom/chartboost/sdk/impl/ds;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/chartboost/sdk/impl/ds;

.field private static final c:[C


# instance fields
.field final b:[B

.field private transient d:I

.field private transient e:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 39
    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chartboost/sdk/impl/ds;->c:[C

    .line 43
    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ds;->a([B)Lcom/chartboost/sdk/impl/ds;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/ds;->a:Lcom/chartboost/sdk/impl/ds;

    return-void

    .line 39
    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method constructor <init>([B)V
    .locals 0

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    .line 51
    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ds;
    .locals 2

    .prologue
    .line 63
    :try_start_0
    new-instance v0, Lcom/chartboost/sdk/impl/ds;

    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/ds;-><init>([B)V

    .line 64
    iput-object p0, v0, Lcom/chartboost/sdk/impl/ds;->e:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    return-object v0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method public static varargs a([B)Lcom/chartboost/sdk/impl/ds;
    .locals 2

    .prologue
    .line 57
    new-instance v1, Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-direct {v1, v0}, Lcom/chartboost/sdk/impl/ds;-><init>([B)V

    return-object v1
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 3

    .prologue
    .line 73
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->e:Ljava/lang/String;

    .line 76
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ds;->e:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 77
    :catch_0
    move-exception v0

    .line 78
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method public b()Ljava/lang/String;
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dp;->a([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public b(Ljava/lang/String;)Z
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 136
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v0, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v0, v3, :cond_1

    .line 145
    :cond_0
    :goto_0
    return v1

    .line 139
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->e:Ljava/lang/String;

    if-ne p1, v0, :cond_2

    move v1, v2

    .line 140
    goto :goto_0

    :cond_2
    move v0, v1

    .line 142
    :goto_1
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v3, v3

    if-ge v0, v3, :cond_3

    .line 143
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    aget-byte v3, v3, v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v3, v4, :cond_0

    .line 142
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    move v1, v2

    .line 145
    goto :goto_0
.end method

.method public c()Ljava/lang/String;
    .locals 9

    .prologue
    const/4 v0, 0x0

    .line 102
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    new-array v2, v1, [C

    .line 104
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v4, v3

    move v1, v0

    :goto_0
    if-ge v0, v4, :cond_0

    aget-byte v5, v3, v0

    .line 105
    add-int/lit8 v6, v1, 0x1

    sget-object v7, Lcom/chartboost/sdk/impl/ds;->c:[C

    shr-int/lit8 v8, v5, 0x4

    and-int/lit8 v8, v8, 0xf

    aget-char v7, v7, v8

    aput-char v7, v2, v1

    .line 106
    add-int/lit8 v1, v6, 0x1

    sget-object v7, Lcom/chartboost/sdk/impl/ds;->c:[C

    and-int/lit8 v5, v5, 0xf

    aget-char v5, v7, v5

    aput-char v5, v2, v6

    .line 104
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 108
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public d()Lcom/chartboost/sdk/impl/ds;
    .locals 6

    .prologue
    const/16 v5, 0x5a

    const/16 v4, 0x41

    .line 170
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v0, v0

    if-ge v1, v0, :cond_5

    .line 171
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    aget-byte v3, v0, v1

    .line 172
    if-lt v3, v4, :cond_0

    if-le v3, v5, :cond_1

    .line 170
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 176
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 177
    add-int/lit8 v2, v1, 0x1

    add-int/lit8 v3, v3, 0x20

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    move v1, v2

    .line 178
    :goto_1
    array-length v2, v0

    if-ge v1, v2, :cond_4

    .line 179
    aget-byte v2, v0, v1

    .line 180
    if-lt v2, v4, :cond_2

    if-le v2, v5, :cond_3

    .line 178
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 181
    :cond_3
    add-int/lit8 v2, v2, 0x20

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto :goto_2

    .line 183
    :cond_4
    new-instance p0, Lcom/chartboost/sdk/impl/ds;

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/ds;-><init>([B)V

    .line 185
    :cond_5
    return-object p0
.end method

.method public e()I
    .locals 1

    .prologue
    .line 206
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v0, v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    .line 222
    if-eq p1, p0, :cond_0

    instance-of v0, p1, Lcom/chartboost/sdk/impl/ds;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/chartboost/sdk/impl/ds;

    .end local p1    # "o":Ljava/lang/Object;
    iget-object v0, p1, Lcom/chartboost/sdk/impl/ds;->b:[B

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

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

.method public f()[B
    .locals 1

    .prologue
    .line 213
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .prologue
    .line 226
    iget v0, p0, Lcom/chartboost/sdk/impl/ds;->d:I

    .line 227
    if-eqz v0, :cond_0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    iput v0, p0, Lcom/chartboost/sdk/impl/ds;->d:I

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v2, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 231
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v0, v0

    if-nez v0, :cond_0

    .line 232
    const-string v0, "ByteString[size=0]"

    .line 240
    :goto_0
    return-object v0

    .line 235
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v0, v0

    const/16 v1, 0x10

    if-gt v0, v1, :cond_1

    .line 236
    const-string v0, "ByteString[size=%s data=%s]"

    new-array v1, v2, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ds;->c()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 240
    :cond_1
    :try_start_0
    const-string v0, "ByteString[size=%s md5=%s]"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    array-length v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "MD5"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ds;->b:[B

    invoke-virtual {v3, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ds;->a([B)Lcom/chartboost/sdk/impl/ds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/ds;->c()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 242
    :catch_0
    move-exception v0

    .line 243
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
