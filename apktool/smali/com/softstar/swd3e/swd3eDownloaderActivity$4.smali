.class Lcom/softstar/swd3e/swd3eDownloaderActivity$4;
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
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$4;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    .line 579
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 582
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$4;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$13(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/google/android/vending/expansion/downloader/IDownloaderService;->setDownloadFlags(I)V

    .line 583
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$4;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$13(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/vending/expansion/downloader/IDownloaderService;->requestContinueDownload()V

    .line 584
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$4;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$7(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 585
    return-void
.end method
