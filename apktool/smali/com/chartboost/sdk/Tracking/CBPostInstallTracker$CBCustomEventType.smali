.class public final enum Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Tracking/CBPostInstallTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CBCustomEventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CBCustomEventType1:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

.field public static final enum CBCustomEventType2:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

.field public static final enum CBCustomEventType3:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

.field private static final synthetic a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 94
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    const-string v1, "CBCustomEventType1"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->CBCustomEventType1:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    .line 95
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    const-string v1, "CBCustomEventType2"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->CBCustomEventType2:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    .line 96
    new-instance v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    const-string v1, "CBCustomEventType3"

    invoke-direct {v0, v1, v4}, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->CBCustomEventType3:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    .line 93
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->CBCustomEventType1:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->CBCustomEventType2:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->CBCustomEventType3:Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    aput-object v1, v0, v4

    sput-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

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
    .line 93
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 93
    const-class v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;
    .locals 1

    .prologue
    .line 93
    sget-object v0, Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->a:[Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/Tracking/CBPostInstallTracker$CBCustomEventType;

    return-object v0
.end method
