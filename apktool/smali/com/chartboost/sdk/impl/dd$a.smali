.class final enum Lcom/chartboost/sdk/impl/dd$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/dd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/impl/dd$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/dd$a;

.field public static final enum b:Lcom/chartboost/sdk/impl/dd$a;

.field public static final enum c:Lcom/chartboost/sdk/impl/dd$a;

.field private static final synthetic d:[Lcom/chartboost/sdk/impl/dd$a;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 390
    new-instance v0, Lcom/chartboost/sdk/impl/dd$a;

    const-string v1, "NONE"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/dd$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/dd$a;->a:Lcom/chartboost/sdk/impl/dd$a;

    .line 391
    new-instance v0, Lcom/chartboost/sdk/impl/dd$a;

    const-string v1, "SAME_CONNECTION"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/impl/dd$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/dd$a;->b:Lcom/chartboost/sdk/impl/dd$a;

    .line 392
    new-instance v0, Lcom/chartboost/sdk/impl/dd$a;

    const-string v1, "DIFFERENT_CONNECTION"

    invoke-direct {v0, v1, v4}, Lcom/chartboost/sdk/impl/dd$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/dd$a;->c:Lcom/chartboost/sdk/impl/dd$a;

    .line 389
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chartboost/sdk/impl/dd$a;

    sget-object v1, Lcom/chartboost/sdk/impl/dd$a;->a:Lcom/chartboost/sdk/impl/dd$a;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/impl/dd$a;->b:Lcom/chartboost/sdk/impl/dd$a;

    aput-object v1, v0, v3

    sget-object v1, Lcom/chartboost/sdk/impl/dd$a;->c:Lcom/chartboost/sdk/impl/dd$a;

    aput-object v1, v0, v4

    sput-object v0, Lcom/chartboost/sdk/impl/dd$a;->d:[Lcom/chartboost/sdk/impl/dd$a;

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
    .line 389
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/dd$a;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 389
    const-class v0, Lcom/chartboost/sdk/impl/dd$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/dd$a;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/dd$a;
    .locals 1

    .prologue
    .line 389
    sget-object v0, Lcom/chartboost/sdk/impl/dd$a;->d:[Lcom/chartboost/sdk/impl/dd$a;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/dd$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/dd$a;

    return-object v0
.end method
