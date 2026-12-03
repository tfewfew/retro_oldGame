.class public Lcom/chartboost/sdk/Libraries/k;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Libraries/k$1;,
        Lcom/chartboost/sdk/Libraries/k$a;
    }
.end annotation


# static fields
.field public static a:Z

.field public static b:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/Libraries/k;->a:Z

    .line 16
    const/4 v0, 0x1

    sput-boolean v0, Lcom/chartboost/sdk/Libraries/k;->b:Z

    return-void
.end method

.method public static a()Z
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 22
    invoke-static {}, Lcom/chartboost/sdk/Libraries/k;->b()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Libraries/k;->c()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Libraries/k;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/chartboost/sdk/Libraries/k;->a:Z

    .line 23
    sput-boolean v1, Lcom/chartboost/sdk/Libraries/k;->b:Z

    .line 24
    sget-boolean v0, Lcom/chartboost/sdk/Libraries/k;->a:Z

    return v0

    :cond_1
    move v0, v1

    .line 22
    goto :goto_0
.end method

.method private static b()Z
    .locals 2

    .prologue
    .line 28
    sget-object v0, Landroid/os/Build;->TAGS:Ljava/lang/String;

    .line 29
    if-eqz v0, :cond_0

    const-string v1, "test-keys"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static c()Z
    .locals 2

    .prologue
    .line 34
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/app/Superuser.apk"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 35
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 37
    :goto_0
    return v0

    .line 36
    :catch_0
    move-exception v0

    .line 37
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static d()Z
    .locals 2

    .prologue
    .line 42
    new-instance v0, Lcom/chartboost/sdk/Libraries/k$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/Libraries/k$a;-><init>(Lcom/chartboost/sdk/Libraries/k$1;)V

    sget-object v1, Lcom/chartboost/sdk/Libraries/k$a$a;->a:Lcom/chartboost/sdk/Libraries/k$a$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/k$a;->a(Lcom/chartboost/sdk/Libraries/k$a$a;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
