.class Lcom/chartboost/sdk/Chartboost$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/Chartboost$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/Chartboost;->g()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/chartboost/sdk/Chartboost;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/Chartboost;Z)V
    .locals 0

    .prologue
    .line 392
    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost$1;->b:Lcom/chartboost/sdk/Chartboost;

    iput-boolean p2, p0, Lcom/chartboost/sdk/Chartboost$1;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 400
    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost$1;->a:Z

    if-eqz v0, :cond_0

    .line 401
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "api/install"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->e()Lcom/chartboost/sdk/Chartboost;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->getValidContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->b(Landroid/content/Context;)V

    .line 403
    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 404
    new-array v1, v4, [Lcom/chartboost/sdk/Libraries/f$k;

    const/4 v2, 0x0

    const-string v3, "status"

    sget-object v4, Lcom/chartboost/sdk/Libraries/a;->a:Lcom/chartboost/sdk/Libraries/f$a;

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/f;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)Lcom/chartboost/sdk/Libraries/f$k;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a([Lcom/chartboost/sdk/Libraries/f$k;)V

    .line 408
    new-instance v1, Lcom/chartboost/sdk/Chartboost$1$1;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/Chartboost$1$1;-><init>(Lcom/chartboost/sdk/Chartboost$1;)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/ay$c;)V

    .line 423
    :cond_0
    return-void
.end method
