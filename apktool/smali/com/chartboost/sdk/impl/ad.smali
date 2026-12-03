.class public Lcom/chartboost/sdk/impl/ad;
.super Lcom/chartboost/sdk/impl/af;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ad$a;
    }
.end annotation


# instance fields
.field private j:Lcom/chartboost/sdk/Libraries/i;

.field private k:Lcom/chartboost/sdk/Libraries/i;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 70
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/af;-><init>(Lcom/chartboost/sdk/Model/a;)V

    .line 72
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ad;->j:Lcom/chartboost/sdk/Libraries/i;

    .line 73
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ad;->k:Lcom/chartboost/sdk/Libraries/i;

    .line 74
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ad;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad;->j:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ad;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad;->k:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method


# virtual methods
.method protected a(Landroid/content/Context;)Lcom/chartboost/sdk/d$a;
    .locals 1

    .prologue
    .line 78
    new-instance v0, Lcom/chartboost/sdk/impl/ad$a;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/ad$a;-><init>(Lcom/chartboost/sdk/impl/ad;Landroid/content/Context;)V

    return-object v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 83
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/af;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 93
    :goto_0
    return v0

    .line 86
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ad;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "ad-portrait"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 87
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ad;->h:Z

    .line 88
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ad;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "ad-landscape"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 89
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ad;->i:Z

    .line 91
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad;->k:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "ad-landscape"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad;->j:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "ad-portrait"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 93
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public d()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 98
    invoke-super {p0}, Lcom/chartboost/sdk/impl/af;->d()V

    .line 99
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad;->k:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ad;->j:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 101
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ad;->k:Lcom/chartboost/sdk/Libraries/i;

    .line 102
    iput-object v1, p0, Lcom/chartboost/sdk/impl/ad;->j:Lcom/chartboost/sdk/Libraries/i;

    .line 103
    return-void
.end method
