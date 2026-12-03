.class public final enum Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CBMiscRevenueGeneratingEventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CBMiscRevenueGeneratingEventType1:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

.field public static final enum CBMiscRevenueGeneratingEventType2:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

.field public static final enum CBMiscRevenueGeneratingEventType3:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

.field private static final synthetic a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 101
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    const-string v1, "CBMiscRevenueGeneratingEventType1"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->CBMiscRevenueGeneratingEventType1:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    .line 102
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    const-string v1, "CBMiscRevenueGeneratingEventType2"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->CBMiscRevenueGeneratingEventType2:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    .line 103
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    const-string v1, "CBMiscRevenueGeneratingEventType3"

    invoke-direct {v0, v1, v4}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->CBMiscRevenueGeneratingEventType3:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    .line 100
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->CBMiscRevenueGeneratingEventType1:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->CBMiscRevenueGeneratingEventType2:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->CBMiscRevenueGeneratingEventType3:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    aput-object v1, v0, v4

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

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
    .line 100
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 100
    const-class v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;
    .locals 1

    .prologue
    .line 100
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBMiscRevenueGeneratingEventType;

    return-object v0
.end method
