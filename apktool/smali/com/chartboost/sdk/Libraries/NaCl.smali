.class public Lcom/chartboost/sdk/Libraries/NaCl;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static a:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 7
    const-string v0, "chartboost"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 10
    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/Libraries/NaCl;->a:Z

    return-void
.end method

.method public static a()[B
    .locals 5

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x1

    .line 24
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/CBPreferences;->getAppPublicKey()Ljava/lang/String;

    move-result-object v1

    .line 25
    if-nez v1, :cond_1

    .line 26
    sget-boolean v1, Lcom/chartboost/sdk/Libraries/NaCl;->a:Z

    if-nez v1, :cond_0

    .line 27
    const-string v1, "The Chartboost public key is *not* set. The Store requires this to be set."

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/String;)V

    .line 28
    sput-boolean v4, Lcom/chartboost/sdk/Libraries/NaCl;->a:Z

    .line 38
    :cond_0
    :goto_0
    return-object v0

    .line 31
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x40

    if-ne v2, v3, :cond_2

    .line 32
    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/b;->a(Ljava/lang/String;)[B

    move-result-object v0

    goto :goto_0

    .line 34
    :cond_2
    sget-boolean v1, Lcom/chartboost/sdk/Libraries/NaCl;->a:Z

    if-nez v1, :cond_0

    .line 35
    const-string v1, "The Chartboost public key is *not* valid. The Store requires this to be properly set."

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/String;)V

    .line 36
    sput-boolean v4, Lcom/chartboost/sdk/Libraries/NaCl;->a:Z

    goto :goto_0
.end method

.method public static native decrypt([B[B[B[B)[B
.end method

.method public static native encrypt([B[B[B[B)[B
.end method

.method public static native keypair()Lcom/chartboost/sdk/Libraries/j;
.end method

.method public static native randombytes(I)[B
.end method
