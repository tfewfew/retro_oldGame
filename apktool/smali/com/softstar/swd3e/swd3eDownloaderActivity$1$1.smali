.class Lcom/softstar/swd3e/swd3eDownloaderActivity$1$1;
.super Ljava/lang/Object;
.source "swd3eDownloaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->onPreExecute()V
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
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$1;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 370
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$1;->this$1:Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$10(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V

    .line 371
    return-void
.end method
