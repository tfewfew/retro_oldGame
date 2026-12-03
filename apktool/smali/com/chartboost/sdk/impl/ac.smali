.class public Lcom/chartboost/sdk/impl/ac;
.super Lcom/chartboost/sdk/impl/ab;
.source "SourceFile"


# static fields
.field private static d:Lcom/chartboost/sdk/impl/ac;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ab;-><init>()V

    .line 28
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ac;Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 19
    invoke-super {p0, p1}, Lcom/chartboost/sdk/b;->g(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ac;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    .prologue
    .line 19
    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/ac;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public static f()Lcom/chartboost/sdk/impl/ac;
    .locals 1

    .prologue
    .line 34
    sget-object v0, Lcom/chartboost/sdk/impl/ac;->d:Lcom/chartboost/sdk/impl/ac;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Lcom/chartboost/sdk/impl/ac;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/ac;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/ac;->d:Lcom/chartboost/sdk/impl/ac;

    .line 37
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/ac;->d:Lcom/chartboost/sdk/impl/ac;

    return-object v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;
    .locals 3

    .prologue
    .line 42
    new-instance v0, Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, p1, v2}, Lcom/chartboost/sdk/Model/a;-><init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V

    return-object v0
.end method

.method protected c()Lcom/chartboost/sdk/b$a;
    .locals 1

    .prologue
    .line 118
    new-instance v0, Lcom/chartboost/sdk/impl/ac$3;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ac$3;-><init>(Lcom/chartboost/sdk/impl/ac;)V

    return-object v0
.end method

.method protected d(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/av;
    .locals 6

    .prologue
    .line 47
    new-instance v1, Lcom/chartboost/sdk/impl/av;

    const-string v0, "/reward/get"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v1, v0, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    sget-object v0, Lcom/chartboost/sdk/impl/k$a;->c:Lcom/chartboost/sdk/impl/k$a;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/impl/k$a;)V

    .line 49
    sget-object v0, Lcom/chartboost/sdk/Model/b;->b:Lcom/chartboost/sdk/Libraries/f$a;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/f$a;)V

    .line 51
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->a()Lcom/chartboost/sdk/impl/bd;

    move-result-object v0

    .line 52
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 53
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v3

    .line 54
    if-eqz v3, :cond_0

    .line 55
    array-length v4, v3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v4, :cond_0

    aget-object v5, v3, v0

    .line 56
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 55
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 60
    :cond_0
    return-object v1
.end method

.method public f(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 70
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/ac;->b(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 71
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/ac;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 77
    :goto_0
    return-void

    .line 76
    :cond_0
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/ab;->f(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0
.end method

.method protected g(Lcom/chartboost/sdk/Model/a;)V
    .locals 5

    .prologue
    .line 82
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "ux"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 83
    const-string v1, "pre-popup"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "text"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "confirm"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 89
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ac;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v2}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 92
    const-string v2, "title"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 95
    const-string v2, "text"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "confirm"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/chartboost/sdk/impl/ac$2;

    invoke-direct {v4, p0, p1}, Lcom/chartboost/sdk/impl/ac$2;-><init>(Lcom/chartboost/sdk/impl/ac;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "cancel"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/chartboost/sdk/impl/ac$1;

    invoke-direct {v3, p0, p1}, Lcom/chartboost/sdk/impl/ac$1;-><init>(Lcom/chartboost/sdk/impl/ac;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 109
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 111
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 113
    :cond_0
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/ab;->g(Lcom/chartboost/sdk/Model/a;)V

    .line 114
    return-void
.end method

.method protected h(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 66
    return-void
.end method
