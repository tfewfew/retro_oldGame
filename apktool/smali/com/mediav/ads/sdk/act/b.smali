.class final Lcom/mediav/ads/sdk/act/b;
.super Landroid/webkit/WebViewClient;


# instance fields
.field private synthetic e:Lcom/mediav/ads/sdk/act/MVLandingPage;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/act/MVLandingPage;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/act/b;->e:Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/act/b;->e:Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-static {v0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->a(Lcom/mediav/ads/sdk/act/MVLandingPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public final onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-static {p2}, Lcom/mediav/ads/sdk/e/c;->n(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/act/b;->e:Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-static {v0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->a(Lcom/mediav/ads/sdk/act/MVLandingPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method
