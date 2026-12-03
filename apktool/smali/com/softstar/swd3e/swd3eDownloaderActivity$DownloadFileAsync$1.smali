.class Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync$1;
.super Landroid/content/BroadcastReceiver;
.source "swd3eDownloaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->startdownload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync$1;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    .line 1392
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 1395
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync$1;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V

    .line 1396
    return-void
.end method
