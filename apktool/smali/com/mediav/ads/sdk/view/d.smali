.class final Lcom/mediav/ads/sdk/view/d;
.super Landroid/webkit/WebViewClient;


# instance fields
.field private synthetic cd:Lcom/mediav/ads/sdk/view/b;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/view/b;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/d;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/d;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->e(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/view/b;

    move-result-object v0

    const-string v1, "javascript:window.mraid.mraid.bridgeInit()"

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/view/b;->loadUrl(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/d;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->e(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/view/b;

    move-result-object v0

    const-string v1, "javascript:window.mraid.deviceInit(\"android\")"

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/view/b;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public final onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method
