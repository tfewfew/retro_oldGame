.class public final enum Lcom/chartboost/sdk/Libraries/CBOrientation;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Libraries/CBOrientation$1;,
        Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/Libraries/CBOrientation;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum LANDSCAPE:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final LANDSCAPE_LEFT:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final enum LANDSCAPE_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final LANDSCAPE_RIGHT:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final enum PORTRAIT:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final PORTRAIT_LEFT:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final enum PORTRAIT_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final PORTRAIT_RIGHT:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field public static final enum UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

.field private static final synthetic a:[Lcom/chartboost/sdk/Libraries/CBOrientation;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 13
    new-instance v0, Lcom/chartboost/sdk/Libraries/CBOrientation;

    const-string v1, "UNSPECIFIED"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/CBOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 15
    new-instance v0, Lcom/chartboost/sdk/Libraries/CBOrientation;

    const-string v1, "PORTRAIT"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/Libraries/CBOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 17
    new-instance v0, Lcom/chartboost/sdk/Libraries/CBOrientation;

    const-string v1, "LANDSCAPE"

    invoke-direct {v0, v1, v4}, Lcom/chartboost/sdk/Libraries/CBOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 19
    new-instance v0, Lcom/chartboost/sdk/Libraries/CBOrientation;

    const-string v1, "PORTRAIT_REVERSE"

    invoke-direct {v0, v1, v5}, Lcom/chartboost/sdk/Libraries/CBOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 21
    new-instance v0, Lcom/chartboost/sdk/Libraries/CBOrientation;

    const-string v1, "LANDSCAPE_REVERSE"

    invoke-direct {v0, v1, v6}, Lcom/chartboost/sdk/Libraries/CBOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 11
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/chartboost/sdk/Libraries/CBOrientation;

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    aput-object v1, v0, v3

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    aput-object v1, v0, v4

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    aput-object v1, v0, v5

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    aput-object v1, v0, v6

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->a:[Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 24
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_LEFT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 26
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_RIGHT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 28
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_LEFT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    .line 30
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    sput-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_RIGHT:Lcom/chartboost/sdk/Libraries/CBOrientation;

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
    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 72
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 11
    const-class v0, Lcom/chartboost/sdk/Libraries/CBOrientation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Libraries/CBOrientation;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 1

    .prologue
    .line 11
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->a:[Lcom/chartboost/sdk/Libraries/CBOrientation;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/Libraries/CBOrientation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/Libraries/CBOrientation;

    return-object v0
.end method


# virtual methods
.method public isLandscape()Z
    .locals 1

    .prologue
    .line 67
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPortrait()Z
    .locals 1

    .prologue
    .line 63
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_REVERSE:Lcom/chartboost/sdk/Libraries/CBOrientation;

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public rotate180()Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 1

    .prologue
    .line 53
    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    return-object v0
.end method

.method public rotate270()Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 1

    .prologue
    .line 59
    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    return-object v0
.end method

.method public rotate90()Lcom/chartboost/sdk/Libraries/CBOrientation;
    .locals 2

    .prologue
    .line 35
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$1;->a:[I

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 46
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->UNSPECIFIED:Lcom/chartboost/sdk/Libraries/CBOrientation;

    :goto_0
    return-object v0

    .line 37
    :pswitch_0
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_LEFT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    goto :goto_0

    .line 39
    :pswitch_1
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_RIGHT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    goto :goto_0

    .line 41
    :pswitch_2
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->PORTRAIT_RIGHT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    goto :goto_0

    .line 43
    :pswitch_3
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation;->LANDSCAPE_LEFT:Lcom/chartboost/sdk/Libraries/CBOrientation;

    goto :goto_0

    .line 35
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
