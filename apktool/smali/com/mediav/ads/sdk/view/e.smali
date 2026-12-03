.class final Lcom/mediav/ads/sdk/view/e;
.super Landroid/webkit/WebChromeClient;


# instance fields
.field private synthetic cd:Lcom/mediav/ads/sdk/view/b;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/view/b;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/e;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/e;->cd:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v0}, Lcom/mediav/ads/sdk/view/b;->e(Lcom/mediav/ads/sdk/view/b;)Lcom/mediav/ads/sdk/view/b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/view/b;->setVisibility(I)V

    return-void
.end method
