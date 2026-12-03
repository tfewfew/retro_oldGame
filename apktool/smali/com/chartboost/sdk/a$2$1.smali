.class Lcom/chartboost/sdk/a$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/a$2;->execute(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/chartboost/sdk/a$2;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/a$2;Z)V
    .locals 0

    .prologue
    .line 93
    iput-object p1, p0, Lcom/chartboost/sdk/a$2$1;->b:Lcom/chartboost/sdk/a$2;

    iput-boolean p2, p0, Lcom/chartboost/sdk/a$2$1;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 96
    iget-boolean v0, p0, Lcom/chartboost/sdk/a$2$1;->a:Z

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/chartboost/sdk/a$2$1;->b:Lcom/chartboost/sdk/a$2;

    iget-object v0, v0, Lcom/chartboost/sdk/a$2;->c:Lcom/chartboost/sdk/a;

    iget-object v1, p0, Lcom/chartboost/sdk/a$2$1;->b:Lcom/chartboost/sdk/a$2;

    iget-object v1, v1, Lcom/chartboost/sdk/a$2;->a:Lcom/chartboost/sdk/Model/a;

    iget-object v2, p0, Lcom/chartboost/sdk/a$2$1;->b:Lcom/chartboost/sdk/a$2;

    iget-object v2, v2, Lcom/chartboost/sdk/a$2;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V

    .line 99
    :goto_0
    return-void

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/a$2$1;->b:Lcom/chartboost/sdk/a$2;

    iget-object v0, v0, Lcom/chartboost/sdk/a$2;->c:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->c(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/impl/ba$a;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/a$2$1;->b:Lcom/chartboost/sdk/a$2;

    iget-object v1, v1, Lcom/chartboost/sdk/a$2;->a:Lcom/chartboost/sdk/Model/a;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/chartboost/sdk/a$2$1;->b:Lcom/chartboost/sdk/a$2;

    iget-object v3, v3, Lcom/chartboost/sdk/a$2;->b:Ljava/lang/String;

    sget-object v4, Lcom/chartboost/sdk/Model/CBError$CBClickError;->AGE_GATE_FAILURE:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    goto :goto_0
.end method
