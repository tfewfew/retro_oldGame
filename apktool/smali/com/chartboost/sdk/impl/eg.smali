.class public final enum Lcom/chartboost/sdk/impl/eg;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/impl/eg;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/eg;

.field public static final enum b:Lcom/chartboost/sdk/impl/eg;

.field public static final enum c:Lcom/chartboost/sdk/impl/eg;

.field public static final enum d:Lcom/chartboost/sdk/impl/eg;

.field public static final enum e:Lcom/chartboost/sdk/impl/eg;

.field public static final enum f:Lcom/chartboost/sdk/impl/eg;

.field public static final enum g:Lcom/chartboost/sdk/impl/eg;

.field public static final enum h:Lcom/chartboost/sdk/impl/eg;

.field public static final enum i:Lcom/chartboost/sdk/impl/eg;

.field public static final enum j:Lcom/chartboost/sdk/impl/eg;

.field public static final enum k:Lcom/chartboost/sdk/impl/eg;

.field public static final enum l:Lcom/chartboost/sdk/impl/eg;

.field public static final enum m:Lcom/chartboost/sdk/impl/eg;

.field public static final enum n:Lcom/chartboost/sdk/impl/eg;

.field private static final synthetic r:[Lcom/chartboost/sdk/impl/eg;


# instance fields
.field public final o:I

.field public final p:I

.field public final q:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .prologue
    const/4 v15, 0x3

    const/4 v2, 0x0

    const/4 v14, 0x2

    const/4 v7, 0x1

    const/4 v4, -0x1

    .line 7
    new-instance v0, Lcom/chartboost/sdk/impl/eg;

    const-string v1, "NO_ERROR"

    move v3, v2

    move v5, v2

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lcom/chartboost/sdk/impl/eg;->a:Lcom/chartboost/sdk/impl/eg;

    .line 9
    new-instance v5, Lcom/chartboost/sdk/impl/eg;

    const-string v6, "PROTOCOL_ERROR"

    move v8, v7

    move v9, v7

    move v10, v7

    invoke-direct/range {v5 .. v10}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v5, Lcom/chartboost/sdk/impl/eg;->b:Lcom/chartboost/sdk/impl/eg;

    .line 12
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "INVALID_STREAM"

    move v10, v14

    move v11, v7

    move v12, v14

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->c:Lcom/chartboost/sdk/impl/eg;

    .line 15
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "UNSUPPORTED_VERSION"

    const/4 v12, 0x4

    move v10, v15

    move v11, v7

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->d:Lcom/chartboost/sdk/impl/eg;

    .line 18
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "STREAM_IN_USE"

    const/4 v10, 0x4

    const/16 v12, 0x8

    move v11, v7

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->e:Lcom/chartboost/sdk/impl/eg;

    .line 21
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "STREAM_ALREADY_CLOSED"

    const/4 v10, 0x5

    const/16 v12, 0x9

    move v11, v7

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->f:Lcom/chartboost/sdk/impl/eg;

    .line 23
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "INTERNAL_ERROR"

    const/4 v10, 0x6

    const/4 v12, 0x6

    move v11, v14

    move v13, v14

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->g:Lcom/chartboost/sdk/impl/eg;

    .line 25
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "FLOW_CONTROL_ERROR"

    const/4 v10, 0x7

    const/4 v12, 0x7

    move v11, v15

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->h:Lcom/chartboost/sdk/impl/eg;

    .line 27
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "STREAM_CLOSED"

    const/16 v10, 0x8

    const/4 v11, 0x5

    move v12, v4

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->i:Lcom/chartboost/sdk/impl/eg;

    .line 29
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "FRAME_TOO_LARGE"

    const/16 v10, 0x9

    const/4 v11, 0x6

    const/16 v12, 0xb

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->j:Lcom/chartboost/sdk/impl/eg;

    .line 31
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "REFUSED_STREAM"

    const/16 v10, 0xa

    const/4 v11, 0x7

    move v12, v15

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->k:Lcom/chartboost/sdk/impl/eg;

    .line 33
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "CANCEL"

    const/16 v10, 0xb

    const/16 v11, 0x8

    const/4 v12, 0x5

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->l:Lcom/chartboost/sdk/impl/eg;

    .line 35
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "COMPRESSION_ERROR"

    const/16 v10, 0xc

    const/16 v11, 0x9

    move v12, v4

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->m:Lcom/chartboost/sdk/impl/eg;

    .line 37
    new-instance v8, Lcom/chartboost/sdk/impl/eg;

    const-string v9, "INVALID_CREDENTIALS"

    const/16 v10, 0xd

    const/16 v12, 0xa

    move v11, v4

    move v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/eg;-><init>(Ljava/lang/String;IIII)V

    sput-object v8, Lcom/chartboost/sdk/impl/eg;->n:Lcom/chartboost/sdk/impl/eg;

    .line 5
    const/16 v0, 0xe

    new-array v0, v0, [Lcom/chartboost/sdk/impl/eg;

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->a:Lcom/chartboost/sdk/impl/eg;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->b:Lcom/chartboost/sdk/impl/eg;

    aput-object v1, v0, v7

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->c:Lcom/chartboost/sdk/impl/eg;

    aput-object v1, v0, v14

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->d:Lcom/chartboost/sdk/impl/eg;

    aput-object v1, v0, v15

    const/4 v1, 0x4

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->e:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->f:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->g:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->h:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->i:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->j:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->k:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->l:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->m:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/chartboost/sdk/impl/eg;->n:Lcom/chartboost/sdk/impl/eg;

    aput-object v2, v0, v1

    sput-object v0, Lcom/chartboost/sdk/impl/eg;->r:[Lcom/chartboost/sdk/impl/eg;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)V"
        }
    .end annotation

    .prologue
    .line 43
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 44
    iput p3, p0, Lcom/chartboost/sdk/impl/eg;->o:I

    .line 45
    iput p4, p0, Lcom/chartboost/sdk/impl/eg;->p:I

    .line 46
    iput p5, p0, Lcom/chartboost/sdk/impl/eg;->q:I

    .line 47
    return-void
.end method

.method public static a(I)Lcom/chartboost/sdk/impl/eg;
    .locals 5

    .prologue
    .line 50
    invoke-static {}, Lcom/chartboost/sdk/impl/eg;->values()[Lcom/chartboost/sdk/impl/eg;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v0, v2, v1

    .line 51
    iget v4, v0, Lcom/chartboost/sdk/impl/eg;->p:I

    if-ne v4, p0, :cond_0

    .line 53
    :goto_1
    return-object v0

    .line 50
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 53
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static b(I)Lcom/chartboost/sdk/impl/eg;
    .locals 5

    .prologue
    .line 57
    invoke-static {}, Lcom/chartboost/sdk/impl/eg;->values()[Lcom/chartboost/sdk/impl/eg;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v0, v2, v1

    .line 58
    iget v4, v0, Lcom/chartboost/sdk/impl/eg;->o:I

    if-ne v4, p0, :cond_0

    .line 60
    :goto_1
    return-object v0

    .line 57
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 60
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static c(I)Lcom/chartboost/sdk/impl/eg;
    .locals 5

    .prologue
    .line 64
    invoke-static {}, Lcom/chartboost/sdk/impl/eg;->values()[Lcom/chartboost/sdk/impl/eg;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v0, v2, v1

    .line 65
    iget v4, v0, Lcom/chartboost/sdk/impl/eg;->q:I

    if-ne v4, p0, :cond_0

    .line 67
    :goto_1
    return-object v0

    .line 64
    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 67
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/eg;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 5
    const-class v0, Lcom/chartboost/sdk/impl/eg;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/eg;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/eg;
    .locals 1

    .prologue
    .line 5
    sget-object v0, Lcom/chartboost/sdk/impl/eg;->r:[Lcom/chartboost/sdk/impl/eg;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/eg;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/eg;

    return-object v0
.end method
