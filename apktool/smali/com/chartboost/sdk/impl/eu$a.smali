.class public Lcom/chartboost/sdk/impl/eu$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/eu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/chartboost/sdk/impl/dr;

.field private c:Lcom/chartboost/sdk/impl/dq;

.field private d:Lcom/chartboost/sdk/impl/eo;

.field private e:Lcom/chartboost/sdk/impl/cj;

.field private f:Lcom/chartboost/sdk/impl/er;

.field private g:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLcom/chartboost/sdk/impl/dr;Lcom/chartboost/sdk/impl/dq;)V
    .locals 1

    .prologue
    .line 510
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 496
    sget-object v0, Lcom/chartboost/sdk/impl/eo;->a:Lcom/chartboost/sdk/impl/eo;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->d:Lcom/chartboost/sdk/impl/eo;

    .line 497
    sget-object v0, Lcom/chartboost/sdk/impl/cj;->b:Lcom/chartboost/sdk/impl/cj;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->e:Lcom/chartboost/sdk/impl/cj;

    .line 498
    sget-object v0, Lcom/chartboost/sdk/impl/er;->a:Lcom/chartboost/sdk/impl/er;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->f:Lcom/chartboost/sdk/impl/er;

    .line 511
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$a;->a:Ljava/lang/String;

    .line 512
    iput-boolean p2, p0, Lcom/chartboost/sdk/impl/eu$a;->g:Z

    .line 513
    iput-object p3, p0, Lcom/chartboost/sdk/impl/eu$a;->b:Lcom/chartboost/sdk/impl/dr;

    .line 514
    iput-object p4, p0, Lcom/chartboost/sdk/impl/eu$a;->c:Lcom/chartboost/sdk/impl/dq;

    .line 515
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/eu$a;)Lcom/chartboost/sdk/impl/cj;
    .locals 1

    .prologue
    .line 492
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->e:Lcom/chartboost/sdk/impl/cj;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/eu$a;)Lcom/chartboost/sdk/impl/er;
    .locals 1

    .prologue
    .line 492
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->f:Lcom/chartboost/sdk/impl/er;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/eu$a;)Z
    .locals 1

    .prologue
    .line 492
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/eu$a;->g:Z

    return v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/eu$a;)Lcom/chartboost/sdk/impl/eo;
    .locals 1

    .prologue
    .line 492
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->d:Lcom/chartboost/sdk/impl/eo;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/eu$a;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 492
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/eu$a;)Lcom/chartboost/sdk/impl/dr;
    .locals 1

    .prologue
    .line 492
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->b:Lcom/chartboost/sdk/impl/dr;

    return-object v0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/eu$a;)Lcom/chartboost/sdk/impl/dq;
    .locals 1

    .prologue
    .line 492
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$a;->c:Lcom/chartboost/sdk/impl/dq;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/cj;)Lcom/chartboost/sdk/impl/eu$a;
    .locals 0

    .prologue
    .line 523
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$a;->e:Lcom/chartboost/sdk/impl/cj;

    .line 524
    return-object p0
.end method

.method public a()Lcom/chartboost/sdk/impl/eu;
    .locals 2

    .prologue
    .line 533
    new-instance v0, Lcom/chartboost/sdk/impl/eu;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/impl/eu;-><init>(Lcom/chartboost/sdk/impl/eu$a;Lcom/chartboost/sdk/impl/eu$1;)V

    return-object v0
.end method
