.class public final enum Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CBIAPType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AMAZON:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

.field public static final enum GOOGLE_PLAY:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

.field private static final synthetic a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 108
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    const-string v1, "GOOGLE_PLAY"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->GOOGLE_PLAY:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    .line 109
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    const-string v1, "AMAZON"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->AMAZON:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    .line 107
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->GOOGLE_PLAY:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->AMAZON:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 107
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 107
    const-class v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;
    .locals 1

    .prologue
    .line 107
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBIAPType;

    return-object v0
.end method
