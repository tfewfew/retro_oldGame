.class Lcom/chartboost/sdk/impl/az$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/az;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/az$b$b;,
        Lcom/chartboost/sdk/impl/az$b$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/az;

.field private b:Lcom/chartboost/sdk/impl/ay;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/ay;)V
    .locals 0

    .prologue
    .line 245
    iput-object p1, p0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput-object p2, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    .line 247
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/az$b;)Lcom/chartboost/sdk/impl/ay;
    .locals 1

    .prologue
    .line 242
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/az$b;ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V
    .locals 0

    .prologue
    .line 242
    invoke-direct/range {p0 .. p5}, Lcom/chartboost/sdk/impl/az$b;->a(ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V

    return-void
.end method

.method private a(ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V
    .locals 7

    .prologue
    .line 268
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->f(Lcom/chartboost/sdk/impl/az;)Landroid/os/Handler;

    move-result-object v6

    new-instance v0, Lcom/chartboost/sdk/impl/az$b$1;

    move-object v1, p0

    move v2, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/az$b$1;-><init>(Lcom/chartboost/sdk/impl/az$b;ZLorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 299
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 251
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ay;->a(Landroid/content/Context;)V

    .line 252
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay;->c()V

    .line 253
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ay;->o:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "https://live.chartboost.com"

    .line 255
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ay;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 256
    new-instance v4, Lcom/chartboost/sdk/impl/az$b$b;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/chartboost/sdk/impl/az$b$b;-><init>(Lcom/chartboost/sdk/impl/az$b;Lcom/chartboost/sdk/impl/az$1;)V

    .line 257
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay;->d()V

    .line 258
    new-instance v0, Lcom/chartboost/sdk/impl/az$b$a;

    const/4 v2, 0x1

    iget-object v5, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/az$b$a;-><init>(Lcom/chartboost/sdk/impl/az$b;ILjava/lang/String;Lcom/chartboost/sdk/impl/m$a;Lcom/chartboost/sdk/impl/ay;)V

    .line 259
    iget-object v1, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-static {v4, v1}, Lcom/chartboost/sdk/impl/az$b$b;->a(Lcom/chartboost/sdk/impl/az$b$b;Lcom/chartboost/sdk/impl/ay;)Lcom/chartboost/sdk/impl/ay;

    .line 260
    iget-object v1, p0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/impl/l;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/k;)Lcom/chartboost/sdk/impl/k;

    .line 261
    return-void

    .line 253
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b;->b:Lcom/chartboost/sdk/impl/ay;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ay;->o:Ljava/lang/String;

    goto :goto_0
.end method
