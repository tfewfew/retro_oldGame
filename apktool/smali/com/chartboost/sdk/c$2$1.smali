.class Lcom/chartboost/sdk/c$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/be$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/c$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/c$2;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/c$2;)V
    .locals 0

    .prologue
    .line 147
    iput-object p1, p0, Lcom/chartboost/sdk/c$2$1;->a:Lcom/chartboost/sdk/c$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    .prologue
    .line 152
    iget-object v0, p0, Lcom/chartboost/sdk/c$2$1;->a:Lcom/chartboost/sdk/c$2;

    iget-object v0, v0, Lcom/chartboost/sdk/c$2;->c:Lcom/chartboost/sdk/c;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chartboost/sdk/c;->a:Z

    .line 153
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->f:Lcom/chartboost/sdk/Model/a$b;

    if-eq v0, v1, :cond_0

    .line 154
    iget-object v0, p0, Lcom/chartboost/sdk/c$2$1;->a:Lcom/chartboost/sdk/c$2;

    iget-object v0, v0, Lcom/chartboost/sdk/c$2;->c:Lcom/chartboost/sdk/c;

    invoke-static {v0}, Lcom/chartboost/sdk/c;->b(Lcom/chartboost/sdk/c;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/Chartboost;->b:Landroid/os/Handler;

    new-instance v1, Lcom/chartboost/sdk/c$2$1$1;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/sdk/c$2$1$1;-><init>(Lcom/chartboost/sdk/c$2$1;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 160
    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->j()V

    .line 161
    return-void
.end method
