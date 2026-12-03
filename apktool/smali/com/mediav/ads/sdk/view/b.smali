.class public final Lcom/mediav/ads/sdk/view/b;
.super Landroid/webkit/WebView;


# instance fields
.field private bY:Lcom/mediav/ads/sdk/adcore/f;

.field private final bZ:Ljava/lang/String;

.field private bj:Lcom/mediav/ads/sdk/d/j;

.field private bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

.field private ca:Lcom/mediav/ads/sdk/b/b;

.field private cb:Landroid/webkit/WebViewClient;

.field private cc:Landroid/webkit/WebChromeClient;

.field private h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

.field private j:Landroid/content/Context;

.field private k:Lcom/mediav/ads/sdk/f/a;

.field private n:Lcom/mediav/ads/sdk/view/b;

.field private s:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v2, 0x0

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->n:Lcom/mediav/ads/sdk/view/b;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->bY:Lcom/mediav/ads/sdk/adcore/f;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->bj:Lcom/mediav/ads/sdk/d/j;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    new-instance v0, Lcom/mediav/ads/sdk/view/c;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/view/c;-><init>(Lcom/mediav/ads/sdk/view/b;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->ca:Lcom/mediav/ads/sdk/b/b;

    new-instance v0, Lcom/mediav/ads/sdk/view/d;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/view/d;-><init>(Lcom/mediav/ads/sdk/view/b;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->cb:Landroid/webkit/WebViewClient;

    new-instance v0, Lcom/mediav/ads/sdk/view/e;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/view/e;-><init>(Lcom/mediav/ads/sdk/view/b;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->cc:Landroid/webkit/WebChromeClient;

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/b;->j:Landroid/content/Context;

    iput-object p0, p0, Lcom/mediav/ads/sdk/view/b;->n:Lcom/mediav/ads/sdk/view/b;

    new-instance v0, Lcom/mediav/ads/sdk/adcore/f;

    iget-object v1, p0, Lcom/mediav/ads/sdk/view/b;->ca:Lcom/mediav/ads/sdk/b/b;

    invoke-direct {v0, v1}, Lcom/mediav/ads/sdk/adcore/f;-><init>(Lcom/mediav/ads/sdk/b/b;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/b;->bY:Lcom/mediav/ads/sdk/adcore/f;

    invoke-virtual {p0, v2}, Lcom/mediav/ads/sdk/view/b;->setBackgroundColor(I)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/b;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/view/b;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {p0, v2}, Lcom/mediav/ads/sdk/view/b;->setHorizontalScrollBarEnabled(Z)V

    invoke-virtual {p0, v2}, Lcom/mediav/ads/sdk/view/b;->setVerticalScrollBarEnabled(Z)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->cb:Landroid/webkit/WebViewClient;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/b;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->cc:Landroid/webkit/WebChromeClient;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/b;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->bY:Lcom/mediav/ads/sdk/adcore/f;

    const-string v1, "mvmraid"

    invoke-virtual {p0, v0, v1}, Lcom/mediav/ads/sdk/view/b;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/view/b;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->j:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/view/b;Lcom/mediav/ads/sdk/d/j;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/b;->bj:Lcom/mediav/ads/sdk/d/j;

    return-void
.end method

.method static synthetic b(Lcom/mediav/ads/sdk/view/b;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->s:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic c(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    return-object v0
.end method

.method static synthetic d(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-object v0
.end method

.method static synthetic e(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/view/b;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->n:Lcom/mediav/ads/sdk/view/b;

    return-object v0
.end method

.method static synthetic f(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/d/j;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->bj:Lcom/mediav/ads/sdk/d/j;

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V
    .locals 3

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/b;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object p2, p0, Lcom/mediav/ads/sdk/view/b;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object p3, p0, Lcom/mediav/ads/sdk/view/b;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object p4, p0, Lcom/mediav/ads/sdk/view/b;->s:Ljava/lang/String;

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/b;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cD:Ljava/lang/String;

    const-string v1, "text/html"

    const-string v2, "UTF-8"

    invoke-virtual {p0, v0, v1, v2}, Lcom/mediav/ads/sdk/view/b;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/view/b;->reload()V

    const/4 v0, 0x1

    return v0
.end method
