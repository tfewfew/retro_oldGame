.class Lcom/softstar/swd3e/swd3eDownloaderActivity$6;
.super Ljava/lang/Object;
.source "swd3eDownloaderActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity;->getMutiItemDialog(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/AlertDialog;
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
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    .line 608
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    const v8, 0x7f05007c

    const v5, 0x44bb8000    # 1500.0f

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 613
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 614
    if-nez p2, :cond_1

    .line 617
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/softstar/swd3e/jnihelp;->megabytesAvailable(Ljava/io/File;)F

    move-result v0

    .line 618
    .local v0, "avaM":F
    cmpl-float v3, v0, v5

    if-ltz v3, :cond_0

    .line 620
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    .line 621
    sput v6, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    .line 622
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v3, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    sput-object v3, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    .line 623
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    .line 662
    :goto_0
    new-instance v3, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;)V

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v5, v5, Lcom/softstar/swd3e/swd3eDownloaderActivity;->zipFile:Ljava/lang/String;

    aput-object v5, v4, v6

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v5, v5, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    aput-object v5, v4, v7

    invoke-virtual {v3, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 663
    :goto_1
    return-void

    .line 627
    :cond_0
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->showAleartDialog(Ljava/lang/String;)V

    goto :goto_1

    .line 633
    .end local v0    # "avaM":F
    :cond_1
    const/4 v3, 0x0

    invoke-static {v3, v6, v7}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v2

    .line 634
    .local v2, "sdpaths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    add-int/lit8 v3, p2, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, v4, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    .line 635
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v4, v4, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/softstar/swd3e/jnihelp;->megabytesAvailable(Ljava/io/File;)F

    move-result v0

    .line 636
    .restart local v0    # "avaM":F
    cmpl-float v3, v0, v5

    if-ltz v3, :cond_3

    .line 640
    sput v7, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    .line 641
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v3, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 642
    .local v1, "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 644
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_2

    .line 646
    const-string v3, "tag"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "could not create dir "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v5, v5, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    .line 648
    sput v6, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    .line 652
    :cond_2
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v3, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    sput-object v3, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    .line 653
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    goto/16 :goto_0

    .line 657
    .end local v1    # "dir":Ljava/io/File;
    :cond_3
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->showAleartDialog(Ljava/lang/String;)V

    .line 658
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v3, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mutiItemDialog:Landroid/app/AlertDialog;

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_1
.end method
