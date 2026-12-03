.class Lcom/softstar/swd3e/swd3eDownloaderActivity$8;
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
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$8;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    .line 866
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 869
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$8;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$0(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    .line 870
    return-void
.end method
