.class Lcom/chartboost/sdk/impl/ag$1;
.super Lcom/chartboost/sdk/impl/bh;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ag;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ag;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ag;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 53
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ag$1;->a:Lcom/chartboost/sdk/impl/ag;

    invoke-direct {p0, p2}, Lcom/chartboost/sdk/impl/bh;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/MotionEvent;)V
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ag$1;->a:Lcom/chartboost/sdk/impl/ag;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ag;->a(Lcom/chartboost/sdk/impl/ag;)Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->o()Lcom/chartboost/sdk/impl/ae$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae$a;->h()V

    .line 57
    return-void
.end method
