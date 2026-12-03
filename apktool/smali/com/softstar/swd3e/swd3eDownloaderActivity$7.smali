.class Lcom/softstar/swd3e/swd3eDownloaderActivity$7;
.super Ljava/lang/Object;
.source "swd3eDownloaderActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    .line 858
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    const/4 v5, 0x1

    .line 861
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0, v5}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$5(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V

    .line 862
    new-instance v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Lcom/softstar/swd3e/swd3eDownloaderActivity;->url360:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v4, v4, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetname:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v2, v2, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetname:Ljava/lang/String;

    aput-object v2, v1, v5

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v3, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTarget:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 864
    return-void
.end method
