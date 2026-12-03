.class public Lcom/chartboost/sdk/impl/di$b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/di;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Lcom/chartboost/sdk/impl/dg;

.field private b:Lcom/chartboost/sdk/impl/dn;

.field private c:Lcom/chartboost/sdk/impl/cf;

.field private d:Lcom/chartboost/sdk/impl/cw$a;

.field private e:Lcom/chartboost/sdk/impl/di$a;

.field private f:Lcom/chartboost/sdk/impl/di;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 368
    new-instance v0, Lcom/chartboost/sdk/impl/cw$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cw$a;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->d:Lcom/chartboost/sdk/impl/cw$a;

    .line 369
    return-void
.end method

.method private constructor <init>(Lcom/chartboost/sdk/impl/di;)V
    .locals 1

    .prologue
    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 372
    invoke-static {p1}, Lcom/chartboost/sdk/impl/di;->b(Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/dg;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->a:Lcom/chartboost/sdk/impl/dg;

    .line 373
    invoke-static {p1}, Lcom/chartboost/sdk/impl/di;->c(Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/dn;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->b:Lcom/chartboost/sdk/impl/dn;

    .line 374
    invoke-static {p1}, Lcom/chartboost/sdk/impl/di;->d(Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/cf;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->c:Lcom/chartboost/sdk/impl/cf;

    .line 375
    invoke-static {p1}, Lcom/chartboost/sdk/impl/di;->e(Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/cw;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cw;->b()Lcom/chartboost/sdk/impl/cw$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->d:Lcom/chartboost/sdk/impl/cw$a;

    .line 376
    invoke-static {p1}, Lcom/chartboost/sdk/impl/di;->f(Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/di$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->e:Lcom/chartboost/sdk/impl/di$a;

    .line 377
    invoke-static {p1}, Lcom/chartboost/sdk/impl/di;->g(Lcom/chartboost/sdk/impl/di;)Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->f:Lcom/chartboost/sdk/impl/di;

    .line 378
    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/di;Lcom/chartboost/sdk/impl/di$1;)V
    .locals 0

    .prologue
    .line 359
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/di$b;-><init>(Lcom/chartboost/sdk/impl/di;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/di$b;)Lcom/chartboost/sdk/impl/dg;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->a:Lcom/chartboost/sdk/impl/dg;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/di$b;)Lcom/chartboost/sdk/impl/dn;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->b:Lcom/chartboost/sdk/impl/dn;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/di$b;)Lcom/chartboost/sdk/impl/cf;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->c:Lcom/chartboost/sdk/impl/cf;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/di$b;)Lcom/chartboost/sdk/impl/cw$a;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->d:Lcom/chartboost/sdk/impl/cw$a;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/di$b;)Lcom/chartboost/sdk/impl/di$a;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->e:Lcom/chartboost/sdk/impl/di$a;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/di$b;)Lcom/chartboost/sdk/impl/di;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->f:Lcom/chartboost/sdk/impl/di;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/cf;)Lcom/chartboost/sdk/impl/di$b;
    .locals 0

    .prologue
    .line 400
    iput-object p1, p0, Lcom/chartboost/sdk/impl/di$b;->c:Lcom/chartboost/sdk/impl/cf;

    .line 401
    return-object p0
.end method

.method public a(Lcom/chartboost/sdk/impl/ck;)Lcom/chartboost/sdk/impl/di$b;
    .locals 3

    .prologue
    .line 440
    sget-object v0, Lcom/chartboost/sdk/impl/df;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/di$b;->b:Lcom/chartboost/sdk/impl/dn;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/dn;->c()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    return-object v0
.end method

.method public a(Lcom/chartboost/sdk/impl/cw;)Lcom/chartboost/sdk/impl/di$b;
    .locals 1

    .prologue
    .line 429
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cw;->b()Lcom/chartboost/sdk/impl/cw$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->d:Lcom/chartboost/sdk/impl/cw$a;

    .line 430
    return-object p0
.end method

.method public a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/di$b;
    .locals 0

    .prologue
    .line 381
    iput-object p1, p0, Lcom/chartboost/sdk/impl/di$b;->a:Lcom/chartboost/sdk/impl/dg;

    .line 382
    return-object p0
.end method

.method public a(Lcom/chartboost/sdk/impl/di$a;)Lcom/chartboost/sdk/impl/di$b;
    .locals 0

    .prologue
    .line 434
    iput-object p1, p0, Lcom/chartboost/sdk/impl/di$b;->e:Lcom/chartboost/sdk/impl/di$a;

    .line 435
    return-object p0
.end method

.method public a(Lcom/chartboost/sdk/impl/dn;)Lcom/chartboost/sdk/impl/di$b;
    .locals 2

    .prologue
    .line 386
    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "statusLine == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 387
    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/di$b;->b:Lcom/chartboost/sdk/impl/dn;

    .line 388
    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;
    .locals 2

    .prologue
    .line 393
    :try_start_0
    new-instance v0, Lcom/chartboost/sdk/impl/dn;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/dn;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/dn;)Lcom/chartboost/sdk/impl/di$b;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    return-object v0

    .line 394
    :catch_0
    move-exception v0

    .line 395
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;
    .locals 1

    .prologue
    .line 409
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->d:Lcom/chartboost/sdk/impl/cw$a;

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/impl/cw$a;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    .line 410
    return-object p0
.end method

.method public a()Lcom/chartboost/sdk/impl/di;
    .locals 2

    .prologue
    .line 449
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->a:Lcom/chartboost/sdk/impl/dg;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "request == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 450
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->b:Lcom/chartboost/sdk/impl/dn;

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "statusLine == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 451
    :cond_1
    new-instance v0, Lcom/chartboost/sdk/impl/di;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/impl/di;-><init>(Lcom/chartboost/sdk/impl/di$b;Lcom/chartboost/sdk/impl/di$1;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;
    .locals 1

    .prologue
    .line 423
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->d:Lcom/chartboost/sdk/impl/cw$a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/cw$a;->b(Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    .line 424
    return-object p0
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/di$b;
    .locals 1

    .prologue
    .line 418
    iget-object v0, p0, Lcom/chartboost/sdk/impl/di$b;->d:Lcom/chartboost/sdk/impl/cw$a;

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/impl/cw$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    .line 419
    return-object p0
.end method
