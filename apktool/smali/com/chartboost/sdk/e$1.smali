.class Lcom/chartboost/sdk/e$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ay$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;

.field final synthetic b:Lcom/chartboost/sdk/e;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/e;Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;)V
    .locals 0

    .prologue
    .line 60
    iput-object p1, p0, Lcom/chartboost/sdk/e$1;->b:Lcom/chartboost/sdk/e;

    iput-object p2, p0, Lcom/chartboost/sdk/e$1;->a:Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;)V
    .locals 2

    .prologue
    .line 63
    iget-object v0, p0, Lcom/chartboost/sdk/e$1;->a:Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/chartboost/sdk/e$1;->a:Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->e()Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;->onSuccess(Lorg/json/JSONObject;)V

    .line 66
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V
    .locals 2

    .prologue
    .line 70
    iget-object v0, p0, Lcom/chartboost/sdk/e$1;->a:Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/chartboost/sdk/e$1;->a:Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError;->c()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/Chartboost$CBAPIResponseCallback;->onFailure(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 72
    :cond_0
    return-void
.end method
