.class final Lcom/chartboost/sdk/impl/dj$1;
.super Lcom/chartboost/sdk/impl/di$a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/dj;->a(Lcom/chartboost/sdk/impl/cw;Ljava/io/InputStream;)Lcom/chartboost/sdk/impl/di$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/cw;

.field final synthetic b:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/cw;Ljava/io/InputStream;)V
    .locals 0

    .prologue
    .line 208
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dj$1;->a:Lcom/chartboost/sdk/impl/cw;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/dj$1;->b:Ljava/io/InputStream;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/di$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 228
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dj$1;->b:Ljava/io/InputStream;

    return-object v0
.end method
