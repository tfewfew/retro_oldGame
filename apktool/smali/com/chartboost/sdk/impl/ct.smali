.class public final Lcom/chartboost/sdk/impl/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ct$a;
    }
.end annotation


# static fields
.field private static final d:Lcom/chartboost/sdk/impl/di$a;

.field private static final e:Lcom/chartboost/sdk/impl/dn;


# instance fields
.field public final a:Lcom/chartboost/sdk/impl/dg;

.field public final b:Lcom/chartboost/sdk/impl/di;

.field public final c:Lcom/chartboost/sdk/impl/ck;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 23
    new-instance v0, Lcom/chartboost/sdk/impl/ct$1;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/ct$1;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/ct;->d:Lcom/chartboost/sdk/impl/di$a;

    .line 41
    :try_start_0
    new-instance v0, Lcom/chartboost/sdk/impl/dn;

    const-string v1, "HTTP/1.1 504 Gateway Timeout"

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/dn;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/chartboost/sdk/impl/ct;->e:Lcom/chartboost/sdk/impl/dn;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    return-void

    .line 42
    :catch_0
    move-exception v0

    .line 43
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private constructor <init>(Lcom/chartboost/sdk/impl/dg;Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/ck;)V
    .locals 0

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ct;->a:Lcom/chartboost/sdk/impl/dg;

    .line 54
    iput-object p2, p0, Lcom/chartboost/sdk/impl/ct;->b:Lcom/chartboost/sdk/impl/di;

    .line 55
    iput-object p3, p0, Lcom/chartboost/sdk/impl/ct;->c:Lcom/chartboost/sdk/impl/ck;

    .line 56
    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/dg;Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/ck;Lcom/chartboost/sdk/impl/ct$1;)V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/ct;-><init>(Lcom/chartboost/sdk/impl/dg;Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/ck;)V

    return-void
.end method

.method static synthetic a()Lcom/chartboost/sdk/impl/di$a;
    .locals 1

    .prologue
    .line 22
    sget-object v0, Lcom/chartboost/sdk/impl/ct;->d:Lcom/chartboost/sdk/impl/di$a;

    return-object v0
.end method

.method public static a(Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/dg;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 65
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/di;->c()I

    move-result v1

    .line 66
    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    const/16 v2, 0xcb

    if-eq v1, v2, :cond_1

    const/16 v2, 0x12c

    if-eq v1, v2, :cond_1

    const/16 v2, 0x12d

    if-eq v1, v2, :cond_1

    const/16 v2, 0x19a

    if-eq v1, v2, :cond_1

    .line 88
    :cond_0
    :goto_0
    return v0

    .line 76
    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/di;->j()Lcom/chartboost/sdk/impl/cc;

    move-result-object v1

    .line 77
    const-string v2, "Authorization"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/dg;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cc;->e()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cc;->f()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cc;->d()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 84
    :cond_2
    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cc;->b()Z

    move-result v1

    if-nez v1, :cond_0

    .line 88
    const/4 v0, 0x1

    goto :goto_0
.end method

.method static synthetic b()Lcom/chartboost/sdk/impl/dn;
    .locals 1

    .prologue
    .line 22
    sget-object v0, Lcom/chartboost/sdk/impl/ct;->e:Lcom/chartboost/sdk/impl/dn;

    return-object v0
.end method
