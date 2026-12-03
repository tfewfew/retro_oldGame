.class Lcom/chartboost/sdk/CBPreferences$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ay$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/CBPreferences;->a(Lcom/chartboost/sdk/Chartboost$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Chartboost$a;

.field final synthetic b:Lcom/chartboost/sdk/CBPreferences;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/CBPreferences;Lcom/chartboost/sdk/Chartboost$a;)V
    .locals 0

    .prologue
    .line 384
    iput-object p1, p0, Lcom/chartboost/sdk/CBPreferences$1;->b:Lcom/chartboost/sdk/CBPreferences;

    iput-object p2, p0, Lcom/chartboost/sdk/CBPreferences$1;->a:Lcom/chartboost/sdk/Chartboost$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;)V
    .locals 2

    .prologue
    .line 389
    if-eqz p1, :cond_0

    .line 390
    const-string v0, "response"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 391
    iget-object v1, p0, Lcom/chartboost/sdk/CBPreferences$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/CBPreferences;->a(Lcom/chartboost/sdk/Libraries/e$a;)V

    .line 393
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences$1;->a:Lcom/chartboost/sdk/Chartboost$a;

    if-eqz v0, :cond_1

    .line 394
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences$1;->a:Lcom/chartboost/sdk/Chartboost$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/Chartboost$a;->a()V

    .line 395
    :cond_1
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V
    .locals 1

    .prologue
    .line 400
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences$1;->a:Lcom/chartboost/sdk/Chartboost$a;

    if-eqz v0, :cond_0

    .line 401
    iget-object v0, p0, Lcom/chartboost/sdk/CBPreferences$1;->a:Lcom/chartboost/sdk/Chartboost$a;

    invoke-interface {v0}, Lcom/chartboost/sdk/Chartboost$a;->a()V

    .line 402
    :cond_0
    return-void
.end method
