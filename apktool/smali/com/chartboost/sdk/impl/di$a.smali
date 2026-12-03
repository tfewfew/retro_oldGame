.class public abstract Lcom/chartboost/sdk/impl/di$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/di;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ee;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/io/InputStream;
.end method

.method public b()Lcom/chartboost/sdk/impl/ee;
    .locals 1

    .prologue
    .line 224
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$a;->a:Lcom/chartboost/sdk/impl/ee;

    .line 225
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/di$a;->a()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dy;->a(Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/ee;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$a;->a:Lcom/chartboost/sdk/impl/ee;

    goto :goto_0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 273
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/di$a;->a()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 274
    return-void
.end method
