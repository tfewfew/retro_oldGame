.class Lcom/chartboost/sdk/impl/ae$a$1;
.super Lcom/chartboost/sdk/impl/bh;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ae$a;-><init>(Lcom/chartboost/sdk/impl/ae;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ae;

.field final synthetic b:Lcom/chartboost/sdk/impl/ae$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ae$a;Landroid/content/Context;Lcom/chartboost/sdk/impl/ae;)V
    .locals 0

    .prologue
    .line 98
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ae$a$1;->b:Lcom/chartboost/sdk/impl/ae$a;

    iput-object p3, p0, Lcom/chartboost/sdk/impl/ae$a$1;->a:Lcom/chartboost/sdk/impl/ae;

    invoke-direct {p0, p2}, Lcom/chartboost/sdk/impl/bh;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/MotionEvent;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 101
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$1;->b:Lcom/chartboost/sdk/impl/ae$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/aj;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/aj;->a(Z)V

    .line 102
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$1;->b:Lcom/chartboost/sdk/impl/ae$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->j:Lcom/chartboost/sdk/impl/ae$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ae$b;->b:Lcom/chartboost/sdk/impl/ae$b;

    if-ne v0, v1, :cond_0

    .line 103
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$1;->b:Lcom/chartboost/sdk/impl/ae$a;

    invoke-static {v0, v2}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$a;Z)V

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$1;->b:Lcom/chartboost/sdk/impl/ae$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae;->A:Ljava/lang/String;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ae$a$1;->b:Lcom/chartboost/sdk/impl/ae$a;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/impl/ae;)Lcom/chartboost/sdk/Model/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Tracking/a;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$1;->b:Lcom/chartboost/sdk/impl/ae$a;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;Z)V

    .line 106
    return-void
.end method
