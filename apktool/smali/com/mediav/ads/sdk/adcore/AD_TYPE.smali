.class public final enum Lcom/mediav/ads/sdk/adcore/AD_TYPE;
.super Ljava/lang/Enum;


# static fields
.field public static final enum BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

.field public static final enum INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

.field private static final synthetic f:[Lcom/mediav/ads/sdk/adcore/AD_TYPE;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    const-string v1, "BANNER"

    invoke-direct {v0, v1, v2}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    new-instance v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    const-string v1, "INTERSTITIAL"

    invoke-direct {v0, v1, v3}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    aput-object v1, v0, v3

    sput-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->f:[Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mediav/ads/sdk/adcore/AD_TYPE;
    .locals 1

    const-class v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    return-object v0
.end method

.method public static values()[Lcom/mediav/ads/sdk/adcore/AD_TYPE;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->f:[Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    array-length v1, v0

    new-array v2, v1, [Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
