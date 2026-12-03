.class Lcom/chartboost/sdk/impl/az$b$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/m$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/az$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/az$b;

.field private b:Lcom/chartboost/sdk/impl/ay;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/az$b;)V
    .locals 0

    .prologue
    .line 415
    iput-object p1, p0, Lcom/chartboost/sdk/impl/az$b$b;->a:Lcom/chartboost/sdk/impl/az$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/az$b;Lcom/chartboost/sdk/impl/az$1;)V
    .locals 0

    .prologue
    .line 415
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/az$b$b;-><init>(Lcom/chartboost/sdk/impl/az$b;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/az$b$b;Lcom/chartboost/sdk/impl/ay;)Lcom/chartboost/sdk/impl/ay;
    .locals 0

    .prologue
    .line 415
    iput-object p1, p0, Lcom/chartboost/sdk/impl/az$b$b;->b:Lcom/chartboost/sdk/impl/ay;

    return-object p1
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/r;)V
    .locals 9

    .prologue
    const/4 v2, 0x0

    .line 420
    new-instance v5, Lcom/chartboost/sdk/Model/CBError;

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$a;->a:Lcom/chartboost/sdk/Model/CBError$a;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/r;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v0, v1}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    .line 421
    if-eqz p1, :cond_1

    iget-object v0, p1, Lcom/chartboost/sdk/impl/r;->a:Lcom/chartboost/sdk/impl/i;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/chartboost/sdk/impl/r;->a:Lcom/chartboost/sdk/impl/i;

    iget v0, v0, Lcom/chartboost/sdk/impl/i;->a:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_1

    .line 422
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$b;->a:Lcom/chartboost/sdk/impl/az$b;

    const/4 v1, 0x1

    iget-object v4, p1, Lcom/chartboost/sdk/impl/r;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/az$b$b;->b:Lcom/chartboost/sdk/impl/ay;

    move-object v3, v2

    invoke-static/range {v0 .. v5}, Lcom/chartboost/sdk/impl/az$b;->a(Lcom/chartboost/sdk/impl/az$b;ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V

    .line 426
    :cond_0
    :goto_0
    return-void

    .line 423
    :cond_1
    if-eqz p1, :cond_0

    instance-of v0, p1, Lcom/chartboost/sdk/impl/h;

    if-nez v0, :cond_2

    instance-of v0, p1, Lcom/chartboost/sdk/impl/q;

    if-nez v0, :cond_2

    instance-of v0, p1, Lcom/chartboost/sdk/impl/a;

    if-nez v0, :cond_2

    iget-object v0, p1, Lcom/chartboost/sdk/impl/r;->a:Lcom/chartboost/sdk/impl/i;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chartboost/sdk/impl/r;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/i;->b:[B

    if-eqz v0, :cond_0

    .line 425
    :cond_2
    iget-object v3, p0, Lcom/chartboost/sdk/impl/az$b$b;->a:Lcom/chartboost/sdk/impl/az$b;

    const/4 v4, 0x0

    iget-object v7, p1, Lcom/chartboost/sdk/impl/r;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v8, p0, Lcom/chartboost/sdk/impl/az$b$b;->b:Lcom/chartboost/sdk/impl/ay;

    move-object v6, v2

    invoke-static/range {v3 .. v8}, Lcom/chartboost/sdk/impl/az$b;->a(Lcom/chartboost/sdk/impl/az$b;ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V

    goto :goto_0
.end method
