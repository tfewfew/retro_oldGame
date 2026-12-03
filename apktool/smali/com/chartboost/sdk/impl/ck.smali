.class public final enum Lcom/chartboost/sdk/impl/ck;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/impl/ck;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/ck;

.field public static final enum b:Lcom/chartboost/sdk/impl/ck;

.field public static final enum c:Lcom/chartboost/sdk/impl/ck;

.field public static final enum d:Lcom/chartboost/sdk/impl/ck;

.field private static final synthetic e:[Lcom/chartboost/sdk/impl/ck;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 22
    new-instance v0, Lcom/chartboost/sdk/impl/ck;

    const-string v1, "CACHE"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/ck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/ck;->a:Lcom/chartboost/sdk/impl/ck;

    .line 29
    new-instance v0, Lcom/chartboost/sdk/impl/ck;

    const-string v1, "CONDITIONAL_CACHE"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/impl/ck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/ck;->b:Lcom/chartboost/sdk/impl/ck;

    .line 32
    new-instance v0, Lcom/chartboost/sdk/impl/ck;

    const-string v1, "NETWORK"

    invoke-direct {v0, v1, v4}, Lcom/chartboost/sdk/impl/ck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/ck;->c:Lcom/chartboost/sdk/impl/ck;

    .line 39
    new-instance v0, Lcom/chartboost/sdk/impl/ck;

    const-string v1, "NONE"

    invoke-direct {v0, v1, v5}, Lcom/chartboost/sdk/impl/ck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/ck;->d:Lcom/chartboost/sdk/impl/ck;

    .line 19
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/chartboost/sdk/impl/ck;

    sget-object v1, Lcom/chartboost/sdk/impl/ck;->a:Lcom/chartboost/sdk/impl/ck;

    aput-object v1, v0, v2

    sget-object v1, Lcom/chartboost/sdk/impl/ck;->b:Lcom/chartboost/sdk/impl/ck;

    aput-object v1, v0, v3

    sget-object v1, Lcom/chartboost/sdk/impl/ck;->c:Lcom/chartboost/sdk/impl/ck;

    aput-object v1, v0, v4

    sget-object v1, Lcom/chartboost/sdk/impl/ck;->d:Lcom/chartboost/sdk/impl/ck;

    aput-object v1, v0, v5

    sput-object v0, Lcom/chartboost/sdk/impl/ck;->e:[Lcom/chartboost/sdk/impl/ck;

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
    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ck;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 19
    const-class v0, Lcom/chartboost/sdk/impl/ck;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ck;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/ck;
    .locals 1

    .prologue
    .line 19
    sget-object v0, Lcom/chartboost/sdk/impl/ck;->e:[Lcom/chartboost/sdk/impl/ck;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/ck;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/ck;

    return-object v0
.end method


# virtual methods
.method public a()Z
    .locals 1

    .prologue
    .line 42
    sget-object v0, Lcom/chartboost/sdk/impl/ck;->b:Lcom/chartboost/sdk/impl/ck;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ck;->c:Lcom/chartboost/sdk/impl/ck;

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()Z
    .locals 1

    .prologue
    .line 46
    sget-object v0, Lcom/chartboost/sdk/impl/ck;->a:Lcom/chartboost/sdk/impl/ck;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ck;->b:Lcom/chartboost/sdk/impl/ck;

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
