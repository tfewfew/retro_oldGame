.class public Lcom/chartboost/sdk/impl/ao;
.super Lcom/chartboost/sdk/impl/an;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/at$b;


# instance fields
.field private b:Lcom/chartboost/sdk/impl/ar;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 20
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/an;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance v0, Lcom/chartboost/sdk/impl/ar;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/ar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->b:Lcom/chartboost/sdk/impl/ar;

    .line 23
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->b:Lcom/chartboost/sdk/impl/ar;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/ao;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    return-void
.end method


# virtual methods
.method public a()I
    .locals 2

    .prologue
    .line 42
    const/16 v0, 0x6e

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ao;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;I)V
    .locals 6

    .prologue
    .line 29
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getOrientation()Lcom/chartboost/sdk/Libraries/CBOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation;->isPortrait()Z

    move-result v0

    .line 31
    const-string v1, "assets"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    if-eqz v0, :cond_1

    const-string v0, "portrait"

    :goto_0
    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    .line 32
    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 34
    const-string v0, "index"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 35
    invoke-static {}, Lcom/chartboost/sdk/impl/bb;->a()Lcom/chartboost/sdk/impl/bb;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "checksum"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->b:Lcom/chartboost/sdk/impl/ar;

    invoke-virtual/range {v0 .. v5}, Lcom/chartboost/sdk/impl/bb;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/impl/bb$b;Landroid/widget/ImageView;Landroid/os/Bundle;)V

    .line 38
    :cond_0
    return-void

    .line 31
    :cond_1
    const-string v0, "landscape"

    goto :goto_0
.end method
