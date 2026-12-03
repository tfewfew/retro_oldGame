.class Lcom/chartboost/sdk/impl/az$b$a;
.super Lcom/chartboost/sdk/impl/k;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/az$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/chartboost/sdk/impl/k",
        "<TT;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/az$b;

.field private b:Lcom/chartboost/sdk/impl/ay;

.field private c:Lorg/apache/http/HttpEntity;

.field private d:Lcom/chartboost/sdk/impl/k$a;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/az$b;ILjava/lang/String;Lcom/chartboost/sdk/impl/m$a;Lcom/chartboost/sdk/impl/ay;)V
    .locals 3

    .prologue
    .line 317
    iput-object p1, p0, Lcom/chartboost/sdk/impl/az$b$a;->a:Lcom/chartboost/sdk/impl/az$b;

    .line 318
    invoke-direct {p0, p2, p3, p4}, Lcom/chartboost/sdk/impl/k;-><init>(ILjava/lang/String;Lcom/chartboost/sdk/impl/m$a;)V

    .line 319
    iput-object p5, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    .line 321
    :try_start_0
    iget-object v0, p5, Lcom/chartboost/sdk/impl/ay;->f:Ljava/lang/Object;

    check-cast v0, Lorg/apache/http/HttpEntity;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->c:Lorg/apache/http/HttpEntity;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    :goto_0
    iget-object v0, p5, Lcom/chartboost/sdk/impl/ay;->u:Lcom/chartboost/sdk/impl/k$a;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->d:Lcom/chartboost/sdk/impl/k$a;

    .line 327
    return-void

    .line 322
    :catch_0
    move-exception v0

    .line 323
    const-string v1, "CBRequestManager"

    const-string v2, "Entity not found"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method


# virtual methods
.method protected a(Lcom/chartboost/sdk/impl/i;)Lcom/chartboost/sdk/impl/m;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/i;",
            ")",
            "Lcom/chartboost/sdk/impl/m",
            "<TT;>;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x0

    .line 356
    .line 359
    iget v0, p1, Lcom/chartboost/sdk/impl/i;->a:I

    .line 360
    const/16 v2, 0x12c

    if-le v0, v2, :cond_1

    const/16 v2, 0xc8

    if-ge v0, v2, :cond_1

    .line 364
    new-instance v2, Lcom/chartboost/sdk/Model/CBError;

    sget-object v3, Lcom/chartboost/sdk/Model/CBError$a;->e:Lcom/chartboost/sdk/Model/CBError$a;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Request failed. Response code: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " is not valid "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    move-object v3, v6

    .line 402
    :goto_0
    if-eqz v3, :cond_4

    if-nez v2, :cond_4

    .line 403
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->a:Lcom/chartboost/sdk/impl/az$b;

    if-eqz v3, :cond_0

    const/4 v1, 0x1

    :cond_0
    iget-object v5, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lcom/chartboost/sdk/impl/az$b;->a(Lcom/chartboost/sdk/impl/az$b;ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V

    .line 404
    invoke-static {v6, v6}, Lcom/chartboost/sdk/impl/m;->a(Ljava/lang/Object;Lcom/chartboost/sdk/impl/b$a;)Lcom/chartboost/sdk/impl/m;

    move-result-object v0

    .line 407
    :goto_1
    return-object v0

    .line 369
    :cond_1
    :try_start_0
    iget-object v2, p1, Lcom/chartboost/sdk/impl/i;->b:[B

    .line 370
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    instance-of v0, v0, Lcom/chartboost/sdk/impl/bc;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/chartboost/sdk/impl/i;->c:Ljava/util/Map;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/chartboost/sdk/impl/i;->c:Ljava/util/Map;

    const-string v3, "Content-Type"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "application/x-chartboost-encrypted"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 373
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    check-cast v0, Lcom/chartboost/sdk/impl/bc;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bc;->k()[B

    move-result-object v3

    invoke-static {}, Lcom/chartboost/sdk/impl/bc;->l()[B

    move-result-object v4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    check-cast v0, Lcom/chartboost/sdk/impl/bc;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bc;->m()Lcom/chartboost/sdk/Libraries/j;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/Libraries/j;->b:[B

    invoke-static {v2, v3, v4, v0}, Lcom/chartboost/sdk/Libraries/NaCl;->decrypt([B[B[B[B)[B

    move-result-object v2

    .line 376
    if-eqz v2, :cond_6

    .line 377
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V

    .line 381
    :goto_2
    if-eqz v0, :cond_3

    .line 382
    new-instance v3, Lorg/json/JSONTokener;

    invoke-direct {v3, v0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    .line 383
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONTokener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 384
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay;->i()Lcom/chartboost/sdk/Libraries/f$a;

    move-result-object v0

    .line 388
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 389
    if-eqz v0, :cond_5

    invoke-virtual {v0, v2, v3}, Lcom/chartboost/sdk/Libraries/f$a;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 390
    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v3, Lcom/chartboost/sdk/Model/CBError$a;->d:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v4, "Json response failed validation"

    invoke-direct {v0, v3, v4}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :goto_3
    move-object v7, v2

    move-object v2, v0

    move-object v0, v7

    :goto_4
    move-object v3, v0

    .line 400
    goto :goto_0

    .line 379
    :cond_2
    :try_start_2
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 398
    :catch_0
    move-exception v0

    move-object v2, v6

    .line 399
    :goto_5
    new-instance v3, Lcom/chartboost/sdk/Model/CBError;

    sget-object v4, Lcom/chartboost/sdk/Model/CBError$a;->a:Lcom/chartboost/sdk/Model/CBError$a;

    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    move-object v7, v2

    move-object v2, v3

    move-object v3, v7

    goto/16 :goto_0

    .line 396
    :cond_3
    :try_start_3
    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$a;->c:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v3, "Response is not a valid json object"

    invoke-direct {v0, v2, v3}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object v2, v0

    move-object v0, v6

    goto :goto_4

    .line 406
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->a:Lcom/chartboost/sdk/impl/az$b;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lcom/chartboost/sdk/impl/az$b;->a(Lcom/chartboost/sdk/impl/az$b;ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V

    .line 407
    invoke-static {v6}, Lcom/chartboost/sdk/impl/m;->a(Lcom/chartboost/sdk/impl/r;)Lcom/chartboost/sdk/impl/m;

    move-result-object v0

    goto/16 :goto_1

    .line 398
    :catch_1
    move-exception v0

    goto :goto_5

    :cond_5
    move-object v0, v6

    goto :goto_3

    :cond_6
    move-object v0, v6

    goto :goto_2
.end method

.method protected b(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 412
    return-void
.end method

.method public i()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chartboost/sdk/impl/a;
        }
    .end annotation

    .prologue
    .line 348
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 349
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay;->h()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 350
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    .line 351
    :cond_1
    return-object v1
.end method

.method public p()Ljava/lang/String;
    .locals 1

    .prologue
    .line 330
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->c:Lorg/apache/http/HttpEntity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->c:Lorg/apache/http/HttpEntity;

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContentType()Lorg/apache/http/Header;

    move-result-object v0

    if-nez v0, :cond_1

    .line 331
    :cond_0
    const-string v0, "application/json; charset=utf-8"

    .line 332
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->c:Lorg/apache/http/HttpEntity;

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContentType()Lorg/apache/http/Header;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public q()[B
    .locals 1

    .prologue
    .line 337
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    .line 338
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    return-object v0

    .line 337
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->b:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public s()Lcom/chartboost/sdk/impl/k$a;
    .locals 1

    .prologue
    .line 343
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$a;->d:Lcom/chartboost/sdk/impl/k$a;

    return-object v0
.end method
