.class public final enum Lcom/chartboost/sdk/impl/cj;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/chartboost/sdk/impl/cj;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/cj;

.field public static final enum b:Lcom/chartboost/sdk/impl/cj;

.field public static final enum c:Lcom/chartboost/sdk/impl/cj;

.field private static final synthetic f:[Lcom/chartboost/sdk/impl/cj;


# instance fields
.field public final d:Lcom/chartboost/sdk/impl/ds;

.field public final e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 33
    new-instance v0, Lcom/chartboost/sdk/impl/cj;

    const-string v1, "HTTP_2"

    const-string v2, "HTTP-draft-09/2.0"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/chartboost/sdk/impl/cj;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    sput-object v0, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    .line 34
    new-instance v0, Lcom/chartboost/sdk/impl/cj;

    const-string v1, "SPDY_3"

    const-string v2, "spdy/3.1"

    invoke-direct {v0, v1, v3, v2, v3}, Lcom/chartboost/sdk/impl/cj;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    sput-object v0, Lcom/chartboost/sdk/impl/cj;->b:Lcom/chartboost/sdk/impl/cj;

    .line 35
    new-instance v0, Lcom/chartboost/sdk/impl/cj;

    const-string v1, "HTTP_11"

    const-string v2, "http/1.1"

    invoke-direct {v0, v1, v5, v2, v4}, Lcom/chartboost/sdk/impl/cj;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    sput-object v0, Lcom/chartboost/sdk/impl/cj;->c:Lcom/chartboost/sdk/impl/cj;

    .line 32
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chartboost/sdk/impl/cj;

    sget-object v1, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    aput-object v1, v0, v4

    sget-object v1, Lcom/chartboost/sdk/impl/cj;->b:Lcom/chartboost/sdk/impl/cj;

    aput-object v1, v0, v3

    sget-object v1, Lcom/chartboost/sdk/impl/cj;->c:Lcom/chartboost/sdk/impl/cj;

    aput-object v1, v0, v5

    sput-object v0, Lcom/chartboost/sdk/impl/cj;->f:[Lcom/chartboost/sdk/impl/cj;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .prologue
    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 48
    invoke-static {p3}, Lcom/chartboost/sdk/impl/ds;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ds;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cj;->d:Lcom/chartboost/sdk/impl/ds;

    .line 49
    iput-boolean p4, p0, Lcom/chartboost/sdk/impl/cj;->e:Z

    .line 50
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/cj;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 32
    const-class v0, Lcom/chartboost/sdk/impl/cj;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/cj;

    return-object v0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/cj;
    .locals 1

    .prologue
    .line 32
    sget-object v0, Lcom/chartboost/sdk/impl/cj;->f:[Lcom/chartboost/sdk/impl/cj;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/cj;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/cj;

    return-object v0
.end method
