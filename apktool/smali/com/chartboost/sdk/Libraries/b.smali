.class public final Lcom/chartboost/sdk/Libraries/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Ljava/lang/String;)[B
    .locals 12

    .prologue
    const/16 v11, 0x46

    const/16 v10, 0x41

    const/16 v9, 0x39

    const/16 v8, 0x30

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 37
    array-length v4, v3

    .line 38
    div-int/lit8 v0, v4, 0x2

    new-array v5, v0, [B

    move v2, v1

    .line 39
    :goto_0
    if-ge v2, v4, :cond_5

    .line 40
    aget-byte v0, v3, v2

    .line 41
    add-int/lit8 v6, v2, 0x1

    aget-byte v6, v3, v6

    .line 45
    if-gt v8, v0, :cond_1

    if-gt v0, v9, :cond_1

    .line 46
    add-int/lit8 v0, v0, -0x30

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    int-to-byte v0, v0

    .line 53
    :goto_1
    if-gt v8, v6, :cond_3

    if-gt v6, v9, :cond_3

    .line 54
    add-int/lit8 v6, v6, -0x30

    add-int/2addr v0, v6

    int-to-byte v0, v0

    .line 61
    :cond_0
    :goto_2
    div-int/lit8 v6, v2, 0x2

    aput-byte v0, v5, v6

    .line 39
    add-int/lit8 v0, v2, 0x2

    move v2, v0

    goto :goto_0

    .line 47
    :cond_1
    const/16 v7, 0x61

    if-gt v7, v0, :cond_2

    const/16 v7, 0x66

    if-gt v0, v7, :cond_2

    .line 48
    add-int/lit8 v0, v0, -0x61

    add-int/lit8 v0, v0, 0xa

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    int-to-byte v0, v0

    goto :goto_1

    .line 49
    :cond_2
    if-gt v10, v0, :cond_6

    if-gt v0, v11, :cond_6

    .line 50
    add-int/lit8 v0, v0, -0x41

    add-int/lit8 v0, v0, 0xa

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    int-to-byte v0, v0

    goto :goto_1

    .line 55
    :cond_3
    const/16 v7, 0x61

    if-gt v7, v6, :cond_4

    const/16 v7, 0x66

    if-gt v6, v7, :cond_4

    .line 56
    add-int/lit8 v6, v6, -0x61

    add-int/lit8 v6, v6, 0xa

    add-int/2addr v0, v6

    int-to-byte v0, v0

    goto :goto_2

    .line 57
    :cond_4
    if-gt v10, v6, :cond_0

    if-gt v6, v11, :cond_0

    .line 58
    add-int/lit8 v6, v6, -0x41

    add-int/lit8 v6, v6, 0xa

    add-int/2addr v0, v6

    int-to-byte v0, v0

    goto :goto_2

    .line 63
    :cond_5
    return-object v5

    :cond_6
    move v0, v1

    goto :goto_1
.end method

.method public static a([B)[B
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 17
    if-eqz p0, :cond_0

    .line 18
    :try_start_0
    const-string v1, "SHA-1"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 19
    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 20
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 24
    :cond_0
    :goto_0
    return-object v0

    .line 23
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static b([B)Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 29
    if-nez p0, :cond_0

    .line 30
    const/4 v0, 0x0

    .line 32
    :goto_0
    return-object v0

    .line 31
    :cond_0
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v4, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 32
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "%0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p0

    shl-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
