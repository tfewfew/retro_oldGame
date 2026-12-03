.class Lcom/softstar/swd3e/swd3eDownloaderActivity$1$3;
.super Ljava/lang/Object;
.source "swd3eDownloaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->onPostExecute(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$3;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    .line 507
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 511
    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$3;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v1

    .line 512
    .local v1, "obb":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 513
    .local v0, "apkx":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 514
    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$3;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V

    .line 515
    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$3;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V

    .line 516
    return-void
.end method
