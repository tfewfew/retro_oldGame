.class final Lcom/chartboost/sdk/impl/ct$1;
.super Lcom/chartboost/sdk/impl/di$a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ct;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/di$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 34
    sget-object v0, Lcom/chartboost/sdk/impl/cs;->c:Ljava/io/InputStream;

    return-object v0
.end method
