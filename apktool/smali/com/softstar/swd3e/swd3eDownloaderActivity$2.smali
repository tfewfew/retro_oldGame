.class Lcom/softstar/swd3e/swd3eDownloaderActivity$2;
.super Ljava/lang/Object;
.source "swd3eDownloaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity;->initializeDownloadUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    .line 557
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 561
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$12(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 562
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$13(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/vending/expansion/downloader/IDownloaderService;->requestContinueDownload()V

    .line 566
    :goto_0
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$12(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_1
    invoke-static {v1, v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$14(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V

    .line 567
    return-void

    .line 564
    :cond_0
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$13(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/vending/expansion/downloader/IDownloaderService;->requestPauseDownload()V

    goto :goto_0

    .line 566
    :cond_1
    const/4 v0, 0x1

    goto :goto_1
.end method
