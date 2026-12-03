.class public final enum Lcom/mediav/ads/sdk/c/c;
.super Ljava/lang/Enum;


# static fields
.field public static final enum aA:Lcom/mediav/ads/sdk/c/c;

.field private static final synthetic aB:[Lcom/mediav/ads/sdk/c/c;

.field public static final enum ay:Lcom/mediav/ads/sdk/c/c;

.field public static final enum az:Lcom/mediav/ads/sdk/c/c;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/mediav/ads/sdk/c/c;

    const-string v1, "UNKOWN"

    invoke-direct {v0, v1, v2}, Lcom/mediav/ads/sdk/c/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/c/c;->ay:Lcom/mediav/ads/sdk/c/c;

    new-instance v0, Lcom/mediav/ads/sdk/c/c;

    const-string v1, "IMAGE"

    invoke-direct {v0, v1, v3}, Lcom/mediav/ads/sdk/c/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/c/c;->az:Lcom/mediav/ads/sdk/c/c;

    new-instance v0, Lcom/mediav/ads/sdk/c/c;

    const-string v1, "MRAID"

    invoke-direct {v0, v1, v4}, Lcom/mediav/ads/sdk/c/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/c/c;->aA:Lcom/mediav/ads/sdk/c/c;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/mediav/ads/sdk/c/c;

    sget-object v1, Lcom/mediav/ads/sdk/c/c;->ay:Lcom/mediav/ads/sdk/c/c;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mediav/ads/sdk/c/c;->az:Lcom/mediav/ads/sdk/c/c;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mediav/ads/sdk/c/c;->aA:Lcom/mediav/ads/sdk/c/c;

    aput-object v1, v0, v4

    sput-object v0, Lcom/mediav/ads/sdk/c/c;->aB:[Lcom/mediav/ads/sdk/c/c;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static N()[Lcom/mediav/ads/sdk/c/c;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/mediav/ads/sdk/c/c;->aB:[Lcom/mediav/ads/sdk/c/c;

    array-length v1, v0

    new-array v2, v1, [Lcom/mediav/ads/sdk/c/c;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method private static i(Ljava/lang/String;)Lcom/mediav/ads/sdk/c/c;
    .locals 1

    const-class v0, Lcom/mediav/ads/sdk/c/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/c/c;

    return-object v0
.end method
