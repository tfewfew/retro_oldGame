.class Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;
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
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    .line 489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 492
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$11(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 494
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->APKX:Ljava/lang/String;

    .line 495
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    .line 497
    :cond_0
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V

    .line 498
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V

    .line 499
    return-void
.end method
