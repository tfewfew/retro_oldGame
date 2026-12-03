.class Lcom/chartboost/sdk/impl/eu$1;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/eu;->a(ILcom/chartboost/sdk/impl/eg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/chartboost/sdk/impl/eg;

.field final synthetic c:Lcom/chartboost/sdk/impl/eu;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/sdk/impl/eu;Ljava/lang/String;[Ljava/lang/Object;ILcom/chartboost/sdk/impl/eg;)V
    .locals 0

    .prologue
    .line 326
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$1;->c:Lcom/chartboost/sdk/impl/eu;

    iput p4, p0, Lcom/chartboost/sdk/impl/eu$1;->a:I

    iput-object p5, p0, Lcom/chartboost/sdk/impl/eu$1;->b:Lcom/chartboost/sdk/impl/eg;

    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .prologue
    .line 329
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$1;->c:Lcom/chartboost/sdk/impl/eu;

    iget v1, p0, Lcom/chartboost/sdk/impl/eu$1;->a:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$1;->b:Lcom/chartboost/sdk/impl/eg;

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/eu;->b(ILcom/chartboost/sdk/impl/eg;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 332
    :goto_0
    return-void

    .line 330
    :catch_0
    move-exception v0

    goto :goto_0
.end method
