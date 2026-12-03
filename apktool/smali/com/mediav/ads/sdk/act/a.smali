.class final Lcom/mediav/ads/sdk/act/a;
.super Landroid/webkit/WebChromeClient;


# instance fields
.field private synthetic e:Lcom/mediav/ads/sdk/act/MVLandingPage;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/act/MVLandingPage;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/act/a;->e:Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/act/a;->e:Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-static {v0}, Lcom/mediav/ads/sdk/act/MVLandingPage;->a(Lcom/mediav/ads/sdk/act/MVLandingPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
