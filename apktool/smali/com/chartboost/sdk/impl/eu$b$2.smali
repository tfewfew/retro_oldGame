.class Lcom/chartboost/sdk/impl/eu$b$2;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/eu$b;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/eu$b;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/sdk/impl/eu$b;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 685
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$b$2;->a:Lcom/chartboost/sdk/impl/eu$b;

    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 688
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b$2;->a:Lcom/chartboost/sdk/impl/eu$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/eu;->h:Lcom/chartboost/sdk/impl/ei;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/ei;->b()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 691
    :goto_0
    return-void

    .line 689
    :catch_0
    move-exception v0

    goto :goto_0
.end method
