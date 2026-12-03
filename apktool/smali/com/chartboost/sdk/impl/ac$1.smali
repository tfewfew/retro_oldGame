.class Lcom/chartboost/sdk/impl/ac$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ac;->g(Lcom/chartboost/sdk/Model/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Model/a;

.field final synthetic b:Lcom/chartboost/sdk/impl/ac;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ac;Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 100
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ac$1;->b:Lcom/chartboost/sdk/impl/ac;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/ac$1;->a:Lcom/chartboost/sdk/Model/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    .line 102
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 103
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ac$1;->b:Lcom/chartboost/sdk/impl/ac;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ac$1;->a:Lcom/chartboost/sdk/Model/a;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->USER_CANCELLATION:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/impl/ac;->a(Lcom/chartboost/sdk/impl/ac;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 105
    return-void
.end method
