.class public final enum Lcom/mediav/ads/sdk/c/a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum ar:Lcom/mediav/ads/sdk/c/a;

.field public static final enum as:Lcom/mediav/ads/sdk/c/a;

.field public static final enum at:Lcom/mediav/ads/sdk/c/a;

.field public static final enum au:Lcom/mediav/ads/sdk/c/a;

.field private static final synthetic av:[Lcom/mediav/ads/sdk/c/a;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/mediav/ads/sdk/c/a;

    const-string v1, "UNKOWN"

    invoke-direct {v0, v1, v2}, Lcom/mediav/ads/sdk/c/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/c/a;->ar:Lcom/mediav/ads/sdk/c/a;

    new-instance v0, Lcom/mediav/ads/sdk/c/a;

    const-string v1, "PAGE"

    invoke-direct {v0, v1, v3}, Lcom/mediav/ads/sdk/c/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/c/a;->as:Lcom/mediav/ads/sdk/c/a;

    new-instance v0, Lcom/mediav/ads/sdk/c/a;

    const-string v1, "SYS_BROWSER"

    invoke-direct {v0, v1, v4}, Lcom/mediav/ads/sdk/c/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/c/a;->at:Lcom/mediav/ads/sdk/c/a;

    new-instance v0, Lcom/mediav/ads/sdk/c/a;

    const-string v1, "DOWNLAND"

    invoke-direct {v0, v1, v5}, Lcom/mediav/ads/sdk/c/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/c/a;->au:Lcom/mediav/ads/sdk/c/a;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/mediav/ads/sdk/c/a;

    sget-object v1, Lcom/mediav/ads/sdk/c/a;->ar:Lcom/mediav/ads/sdk/c/a;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mediav/ads/sdk/c/a;->as:Lcom/mediav/ads/sdk/c/a;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mediav/ads/sdk/c/a;->at:Lcom/mediav/ads/sdk/c/a;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mediav/ads/sdk/c/a;->au:Lcom/mediav/ads/sdk/c/a;

    aput-object v1, v0, v5

    sput-object v0, Lcom/mediav/ads/sdk/c/a;->av:[Lcom/mediav/ads/sdk/c/a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static M()[Lcom/mediav/ads/sdk/c/a;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/mediav/ads/sdk/c/a;->av:[Lcom/mediav/ads/sdk/c/a;

    array-length v1, v0

    new-array v2, v1, [Lcom/mediav/ads/sdk/c/a;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method private static h(Ljava/lang/String;)Lcom/mediav/ads/sdk/c/a;
    .locals 1

    const-class v0, Lcom/mediav/ads/sdk/c/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/c/a;

    return-object v0
.end method
