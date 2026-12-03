.class Lcom/chartboost/sdk/impl/ae$a$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ae$a;->a(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ae$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ae$a;)V
    .locals 0

    .prologue
    .line 279
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ae$a$2;->a:Lcom/chartboost/sdk/impl/ae$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 281
    const-string v3, "InterstitialVideoViewProtocol"

    const-string v4, "controls %s automatically from timer"

    new-array v5, v1, [Ljava/lang/Object;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$2;->a:Lcom/chartboost/sdk/impl/ae$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->l:Z

    if-eqz v0, :cond_0

    const-string v0, "hidden"

    :goto_0
    aput-object v0, v5, v2

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 282
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$2;->a:Lcom/chartboost/sdk/impl/ae$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->b(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/am;

    move-result-object v3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$2;->a:Lcom/chartboost/sdk/impl/ae$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ae;->l:Z

    if-nez v0, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0, v1}, Lcom/chartboost/sdk/impl/am;->a(ZZ)V

    .line 283
    return-void

    .line 281
    :cond_0
    const-string v0, "shown"

    goto :goto_0

    :cond_1
    move v0, v2

    .line 282
    goto :goto_1
.end method
