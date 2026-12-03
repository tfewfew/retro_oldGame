.class Lcom/chartboost/sdk/b$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ay$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/impl/av;Lcom/chartboost/sdk/Model/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Model/a;

.field final synthetic b:Lcom/chartboost/sdk/b;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/b;Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 331
    iput-object p1, p0, Lcom/chartboost/sdk/b$2;->b:Lcom/chartboost/sdk/b;

    iput-object p2, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;)V
    .locals 3

    .prologue
    .line 334
    iget-object v0, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    iget-object v0, v0, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    const-string v1, "###Sucessful response received"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 336
    iget-object v0, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    iget-object v0, v0, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_0

    .line 337
    iget-object v0, p0, Lcom/chartboost/sdk/b$2;->b:Lcom/chartboost/sdk/b;

    iget-object v1, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0, p1, v1}, Lcom/chartboost/sdk/b;->b(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a;)Z

    move-result v0

    .line 338
    if-nez v0, :cond_0

    .line 339
    iget-object v0, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    iget-object v0, v0, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    const-string v1, "###Video not available in the cache, so returning empty"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 340
    iget-object v0, p0, Lcom/chartboost/sdk/b$2;->b:Lcom/chartboost/sdk/b;

    iget-object v1, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 345
    :goto_0
    return-void

    .line 344
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/b$2;->b:Lcom/chartboost/sdk/b;

    iget-object v1, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0, p1, v1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0
.end method

.method public a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V
    .locals 2

    .prologue
    .line 350
    iget-object v0, p0, Lcom/chartboost/sdk/b$2;->b:Lcom/chartboost/sdk/b;

    iget-object v1, p0, Lcom/chartboost/sdk/b$2;->a:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0, v1, p2}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError;)V

    .line 352
    return-void
.end method
