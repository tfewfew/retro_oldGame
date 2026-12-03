.class final Lcom/mediav/ads/sdk/view/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mediav/ads/sdk/b/b;


# instance fields
.field private synthetic cd:Lcom/mediav/ads/sdk/view/b;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/view/b;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v1}, Lcom/mediav/ads/sdk/view/b;->a(Lcom/mediav/ads/sdk/view/b;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "click"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "hash"

    iget-object v2, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v2}, Lcom/mediav/ads/sdk/view/b;->b(Lcom/mediav/ads/sdk/view/b;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v1}, Lcom/mediav/ads/sdk/view/b;->a(Lcom/mediav/ads/sdk/view/b;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->c(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->c(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v1}, Lcom/mediav/ads/sdk/view/b;->d(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewIntoLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public final e(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->f(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/d/j;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    new-instance v1, Lcom/mediav/ads/sdk/d/j;

    invoke-direct {v1}, Lcom/mediav/ads/sdk/d/j;-><init>()V

    invoke-static {v0, v1}, Lcom/mediav/ads/sdk/view/b;->a(Lcom/mediav/ads/sdk/view/b;Lcom/mediav/ads/sdk/d/j;)V

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->f(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/d/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/d/j;->U()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/mediav/ads/sdk/f/a;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/f/a;-><init>()V

    iput-object p1, v0, Lcom/mediav/ads/sdk/f/a;->cx:Ljava/lang/String;

    iget-object v1, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v1}, Lcom/mediav/ads/sdk/view/b;->f(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/d/j;

    move-result-object v1

    iget-object v2, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v2}, Lcom/mediav/ads/sdk/view/b;->a(Lcom/mediav/ads/sdk/view/b;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/f/a;Landroid/content/Context;)Ljava/lang/Boolean;

    :goto_0
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_1
    const-string v0, "\u4e0b\u8f7d\u5e94\u7528:\u5df2\u7ecf\u5728\u4e0b\u8f7d"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public final y()Ljava/lang/Boolean;
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/view/c;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->e(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/view/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/view/b;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 v0, 0x0

    return-object v0

    :catch_0
    move-exception v0

    const-string v0, "MRAID:\u5173\u95ed\u5e7f\u544a\u5931\u8d25"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_0
.end method
