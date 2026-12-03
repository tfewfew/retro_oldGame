.class public final Lcom/chartboost/sdk/impl/dg;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/dg$1;,
        Lcom/chartboost/sdk/impl/dg$b;,
        Lcom/chartboost/sdk/impl/dg$a;,
        Lcom/chartboost/sdk/impl/dg$c;
    }
.end annotation


# instance fields
.field private final a:Ljava/net/URL;

.field private final b:Ljava/lang/String;

.field private final c:Lcom/chartboost/sdk/impl/cw;

.field private final d:Lcom/chartboost/sdk/impl/dg$a;

.field private final e:Ljava/lang/Object;

.field private volatile f:Lcom/chartboost/sdk/impl/dg$c;

.field private volatile g:Ljava/net/URI;

.field private volatile h:Lcom/chartboost/sdk/impl/cc;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/dg$b;)V
    .locals 1

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dg$b;->a(Lcom/chartboost/sdk/impl/dg$b;)Ljava/net/URL;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->a:Ljava/net/URL;

    .line 51
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dg$b;->b(Lcom/chartboost/sdk/impl/dg$b;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->b:Ljava/lang/String;

    .line 52
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dg$b;->c(Lcom/chartboost/sdk/impl/dg$b;)Lcom/chartboost/sdk/impl/cw$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cw$a;->a()Lcom/chartboost/sdk/impl/cw;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->c:Lcom/chartboost/sdk/impl/cw;

    .line 53
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dg$b;->d(Lcom/chartboost/sdk/impl/dg$b;)Lcom/chartboost/sdk/impl/dg$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->d:Lcom/chartboost/sdk/impl/dg$a;

    .line 54
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dg$b;->e(Lcom/chartboost/sdk/impl/dg$b;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/chartboost/sdk/impl/dg$b;->e(Lcom/chartboost/sdk/impl/dg$b;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->e:Ljava/lang/Object;

    .line 55
    return-void

    :cond_0
    move-object v0, p0

    .line 54
    goto :goto_0
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/dg$b;Lcom/chartboost/sdk/impl/dg$1;)V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/dg;-><init>(Lcom/chartboost/sdk/impl/dg$b;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/dg;)Ljava/net/URL;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->a:Ljava/net/URL;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/dg;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/dg$a;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->d:Lcom/chartboost/sdk/impl/dg$a;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/dg;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->e:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/cw;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->c:Lcom/chartboost/sdk/impl/cw;

    return-object v0
.end method

.method private l()Lcom/chartboost/sdk/impl/dg$c;
    .locals 2

    .prologue
    .line 115
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->f:Lcom/chartboost/sdk/impl/dg$c;

    .line 116
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/impl/dg$c;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dg;->c:Lcom/chartboost/sdk/impl/cw;

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/dg$c;-><init>(Lcom/chartboost/sdk/impl/cw;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->f:Lcom/chartboost/sdk/impl/dg$c;

    goto :goto_0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 83
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->c:Lcom/chartboost/sdk/impl/cw;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/cw;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public a()Ljava/net/URL;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->a:Ljava/net/URL;

    return-object v0
.end method

.method public b()Ljava/net/URI;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 63
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->g:Ljava/net/URI;

    .line 64
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/cr;->a()Lcom/chartboost/sdk/impl/cr;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dg;->a:Ljava/net/URL;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cr;->a(Ljava/net/URL;)Ljava/net/URI;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->g:Ljava/net/URI;
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 65
    :catch_0
    move-exception v0

    .line 66
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/net/URISyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->b:Ljava/lang/String;

    return-object v0
.end method

.method public d()Lcom/chartboost/sdk/impl/cw;
    .locals 1

    .prologue
    .line 79
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->c:Lcom/chartboost/sdk/impl/cw;

    return-object v0
.end method

.method public e()Lcom/chartboost/sdk/impl/dg$a;
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->d:Lcom/chartboost/sdk/impl/dg$a;

    return-object v0
.end method

.method public f()Lcom/chartboost/sdk/impl/dg$b;
    .locals 2

    .prologue
    .line 99
    new-instance v0, Lcom/chartboost/sdk/impl/dg$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/impl/dg$b;-><init>(Lcom/chartboost/sdk/impl/dg;Lcom/chartboost/sdk/impl/dg$1;)V

    return-object v0
.end method

.method public g()Lcom/chartboost/sdk/impl/cw;
    .locals 1

    .prologue
    .line 103
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->c:Lcom/chartboost/sdk/impl/cw;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 1

    .prologue
    .line 107
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dg;->l()Lcom/chartboost/sdk/impl/dg$c;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dg$c;->a(Lcom/chartboost/sdk/impl/dg$c;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .locals 1

    .prologue
    .line 111
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dg;->l()Lcom/chartboost/sdk/impl/dg$c;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dg$c;->b(Lcom/chartboost/sdk/impl/dg$c;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public j()Lcom/chartboost/sdk/impl/cc;
    .locals 1

    .prologue
    .line 124
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->h:Lcom/chartboost/sdk/impl/cc;

    .line 125
    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg;->c:Lcom/chartboost/sdk/impl/cw;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/cc;->a(Lcom/chartboost/sdk/impl/cw;)Lcom/chartboost/sdk/impl/cc;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dg;->h:Lcom/chartboost/sdk/impl/cc;

    goto :goto_0
.end method

.method public k()Z
    .locals 2

    .prologue
    .line 129
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
