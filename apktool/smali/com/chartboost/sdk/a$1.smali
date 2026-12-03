.class Lcom/chartboost/sdk/a$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Model/a;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/chartboost/sdk/a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 64
    iput-object p1, p0, Lcom/chartboost/sdk/a$1;->c:Lcom/chartboost/sdk/a;

    iput-object p2, p0, Lcom/chartboost/sdk/a$1;->a:Lcom/chartboost/sdk/Model/a;

    iput-object p3, p0, Lcom/chartboost/sdk/a$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 67
    iget-object v0, p0, Lcom/chartboost/sdk/a$1;->c:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->b(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/impl/ba;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/a$1;->a:Lcom/chartboost/sdk/Model/a;

    iget-object v2, p0, Lcom/chartboost/sdk/a$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/chartboost/sdk/a$1;->c:Lcom/chartboost/sdk/a;

    invoke-static {v3}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/Chartboost;->getHostActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Landroid/app/Activity;)V

    .line 68
    return-void
.end method
