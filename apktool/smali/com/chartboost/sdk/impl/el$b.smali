.class final Lcom/chartboost/sdk/impl/el$b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/el;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "b"
.end annotation


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/dx;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/dx;)V
    .locals 0

    .prologue
    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 402
    iput-object p1, p0, Lcom/chartboost/sdk/impl/el$b;->a:Lcom/chartboost/sdk/impl/dx;

    .line 403
    return-void
.end method


# virtual methods
.method a(III)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 425
    if-ge p1, p2, :cond_0

    .line 426
    iget-object v0, p0, Lcom/chartboost/sdk/impl/el$b;->a:Lcom/chartboost/sdk/impl/dx;

    or-int v1, p3, p1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dx;->c(I)Lcom/chartboost/sdk/impl/dx;

    .line 441
    :goto_0
    return-void

    .line 431
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/el$b;->a:Lcom/chartboost/sdk/impl/dx;

    or-int v1, p3, p2

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dx;->c(I)Lcom/chartboost/sdk/impl/dx;

    .line 432
    sub-int v0, p1, p2

    .line 435
    :goto_1
    const/16 v1, 0x80

    if-lt v0, v1, :cond_1

    .line 436
    and-int/lit8 v1, v0, 0x7f

    .line 437
    iget-object v2, p0, Lcom/chartboost/sdk/impl/el$b;->a:Lcom/chartboost/sdk/impl/dx;

    or-int/lit16 v1, v1, 0x80

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/impl/dx;->c(I)Lcom/chartboost/sdk/impl/dx;

    .line 438
    ushr-int/lit8 v0, v0, 0x7

    .line 439
    goto :goto_1

    .line 440
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/el$b;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/dx;->c(I)Lcom/chartboost/sdk/impl/dx;

    goto :goto_0
.end method

.method a(Lcom/chartboost/sdk/impl/ds;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 444
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ds;->e()I

    move-result v0

    const/16 v1, 0x7f

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/chartboost/sdk/impl/el$b;->a(III)V

    .line 445
    iget-object v0, p0, Lcom/chartboost/sdk/impl/el$b;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/dx;->b(Lcom/chartboost/sdk/impl/ds;)Lcom/chartboost/sdk/impl/dx;

    .line 446
    return-void
.end method

.method a(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/16 v4, 0x40

    .line 407
    const/4 v0, 0x0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_1

    .line 408
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ej;

    iget-object v3, v0, Lcom/chartboost/sdk/impl/ej;->h:Lcom/chartboost/sdk/impl/ds;

    .line 409
    invoke-static {}, Lcom/chartboost/sdk/impl/el;->b()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 410
    if-eqz v0, :cond_0

    .line 412
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v3, 0x3f

    invoke-virtual {p0, v0, v3, v4}, Lcom/chartboost/sdk/impl/el$b;->a(III)V

    .line 413
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ej;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ej;->i:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/el$b;->a(Lcom/chartboost/sdk/impl/ds;)V

    .line 407
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 415
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/el$b;->a:Lcom/chartboost/sdk/impl/dx;

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/impl/dx;->c(I)Lcom/chartboost/sdk/impl/dx;

    .line 416
    invoke-virtual {p0, v3}, Lcom/chartboost/sdk/impl/el$b;->a(Lcom/chartboost/sdk/impl/ds;)V

    .line 417
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ej;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ej;->i:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/el$b;->a(Lcom/chartboost/sdk/impl/ds;)V

    goto :goto_1

    .line 420
    :cond_1
    return-void
.end method
