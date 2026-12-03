.class public final enum Lcom/chartboost/sdk/Libraries/k$a$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Libraries/k$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/Libraries/k$a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/Libraries/k$a$a;

.field private static final synthetic c:[Lcom/chartboost/sdk/Libraries/k$a$a;


# instance fields
.field b:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 50
    new-instance v0, Lcom/chartboost/sdk/Libraries/k$a$a;

    const-string v1, "check_su_binary"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "/system/xbin/which"

    aput-object v3, v2, v4

    const-string v3, "su"

    aput-object v3, v2, v5

    invoke-direct {v0, v1, v4, v2}, Lcom/chartboost/sdk/Libraries/k$a$a;-><init>(Ljava/lang/String;I[Ljava/lang/String;)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/k$a$a;->a:Lcom/chartboost/sdk/Libraries/k$a$a;

    .line 49
    new-array v0, v5, [Lcom/chartboost/sdk/Libraries/k$a$a;

    sget-object v1, Lcom/chartboost/sdk/Libraries/k$a$a;->a:Lcom/chartboost/sdk/Libraries/k$a$a;

    aput-object v1, v0, v4

    sput-object v0, Lcom/chartboost/sdk/Libraries/k$a$a;->c:[Lcom/chartboost/sdk/Libraries/k$a$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    iput-object p3, p0, Lcom/chartboost/sdk/Libraries/k$a$a;->b:[Ljava/lang/String;

    .line 56
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/k$a$a;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 49
    const-class v0, Lcom/chartboost/sdk/Libraries/k$a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Libraries/k$a$a;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/Libraries/k$a$a;
    .locals 1

    .prologue
    .line 49
    sget-object v0, Lcom/chartboost/sdk/Libraries/k$a$a;->c:[Lcom/chartboost/sdk/Libraries/k$a$a;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/Libraries/k$a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/Libraries/k$a$a;

    return-object v0
.end method
