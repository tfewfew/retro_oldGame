.class Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;
.super Landroid/os/AsyncTask;
.source "swd3eDownloaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DownloadFileAsync"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private ErrString:Ljava/lang/String;

.field private PE:Landroid/content/SharedPreferences$Editor;

.field public TargetDir:Ljava/lang/String;

.field public TargetName:Ljava/lang/String;

.field public TargetPath:Ljava/lang/String;

.field public dailog:Landroid/app/ProgressDialog;

.field private downloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

.field private download_bytes:I

.field private downloadid:J

.field private isError:Z

.field protected isInProgress:Z

.field private myDownloadReference:J

.field receiver:Landroid/content/BroadcastReceiver;

.field private settings:Landroid/content/SharedPreferences;

.field final synthetic this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;


# direct methods
.method private constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V
    .locals 4

    .prologue
    const-wide/16 v2, -0x1

    const/4 v1, 0x0

    .line 1305
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 1306
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    .line 1310
    const-string v0, ""

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->ErrString:Ljava/lang/String;

    .line 1311
    iput-boolean v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isInProgress:Z

    .line 1312
    iput-boolean v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isError:Z

    .line 1314
    iput-wide v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->myDownloadReference:J

    .line 1316
    iput-wide v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    .line 1319
    iput v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->download_bytes:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V
    .locals 0

    .prologue
    .line 1305
    invoke-direct {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    return-void
.end method

.method static synthetic access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V
    .locals 0

    .prologue
    .line 1323
    invoke-direct {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->queryDownloadStatus()V

    return-void
.end method

.method private queryDownloadStatus()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 1324
    new-instance v1, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v1}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    .line 1325
    .local v1, "query":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    new-array v3, v7, [J

    iget-wide v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    aput-wide v4, v3, v6

    invoke-virtual {v1, v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setFilterById([J)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    .line 1326
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {v3, v1}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    .line 1327
    .local v0, "c":Landroid/database/Cursor;
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1328
    const-string v3, "status"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 1329
    .local v2, "status":I
    const-string v3, "total_size"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iput v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->download_bytes:I

    .line 1330
    const-string v3, "swd3edownload"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "bytes = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->download_bytes:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1331
    sparse-switch v2, :sswitch_data_0

    .line 1367
    .end local v2    # "status":I
    :cond_0
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1368
    return-void

    .line 1333
    .restart local v2    # "status":I
    :sswitch_0
    const-string v3, "swd3edownload"

    const-string v4, "STATUS_PAUSED"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1335
    :sswitch_1
    const-string v3, "swd3edownload"

    const-string v4, "STATUS_PENDING"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1338
    :sswitch_2
    const-string v3, "swd3edownload"

    const-string v4, "STATUS_RUNNING"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1342
    :sswitch_3
    const-string v3, "swd3edownload"

    const-string v4, "\u4e0b\u8f7d\u5b8c\u6210"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    .line 1344
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$2(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/content/Context;

    move-result-object v3

    sget-object v4, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v3, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->settings:Landroid/content/SharedPreferences;

    .line 1345
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->settings:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iput-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->PE:Landroid/content/SharedPreferences$Editor;

    .line 1346
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->PE:Landroid/content/SharedPreferences$Editor;

    const-string v4, "downloadid"

    iget-wide v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    invoke-interface {v3, v4, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 1350
    :sswitch_4
    const-string v3, "swd3edownload"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "STATUS_FAILED "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetPath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1358
    iput-boolean v7, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isError:Z

    .line 1359
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    const v4, 0x7f05008b

    invoke-virtual {v3, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->ErrString:Ljava/lang/String;

    goto :goto_0

    .line 1331
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x2 -> :sswitch_2
        0x4 -> :sswitch_0
        0x8 -> :sswitch_3
        0x10 -> :sswitch_4
    .end sparse-switch
.end method


# virtual methods
.method protected closeDialog()V
    .locals 1

    .prologue
    .line 1457
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 1458
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 1459
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    .line 1460
    return-void
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "aurl"    # [Ljava/lang/String;

    .prologue
    const/4 v9, 0x0

    const/4 v6, 0x1

    const/4 v8, 0x0

    .line 1472
    const/4 v4, 0x2

    aget-object v4, p1, v4

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetDir:Ljava/lang/String;

    .line 1473
    aget-object v4, p1, v6

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetName:Ljava/lang/String;

    .line 1474
    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetDir:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "cache"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetPath:Ljava/lang/String;

    .line 1476
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1532
    :cond_0
    :goto_0
    return-object v9

    .line 1478
    :cond_1
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v4, v6}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$4(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V

    .line 1480
    const-string v4, "swd3eDownload"

    const-string v5, "doInBackground"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-wide v6, v5, Lcom/softstar/swd3e/swd3eDownloaderActivity;->apkxSize:J

    long-to-int v5, v6

    invoke-virtual {v4, v5}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 1483
    :goto_1
    iget v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->download_bytes:I

    int-to-long v4, v4

    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-wide v6, v6, Lcom/softstar/swd3e/swd3eDownloaderActivity;->apkxSize:J

    cmp-long v4, v4, v6

    if-ltz v4, :cond_4

    .line 1519
    :cond_2
    iget-boolean v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isError:Z

    if-nez v4, :cond_3

    .line 1522
    const-wide/16 v4, 0x3e8

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2

    .line 1529
    :cond_3
    :goto_2
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v4, v8}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$5(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V

    .line 1531
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v4, v8}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$4(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V

    goto :goto_0

    .line 1485
    :cond_4
    iget-boolean v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isError:Z

    if-nez v4, :cond_2

    iget-wide v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    if-eqz v4, :cond_2

    .line 1488
    :try_start_1
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->settings:Landroid/content/SharedPreferences;

    const-string v5, "downloadid"

    const-wide/16 v6, 0x0

    invoke-interface {v4, v5, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    .line 1489
    iget-wide v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    const-wide/16 v6, 0x1

    cmp-long v4, v4, v6

    if-ltz v4, :cond_0

    .line 1491
    new-instance v2, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v2}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    .line 1492
    .local v2, "query":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    const/4 v4, 0x1

    new-array v4, v4, [J

    const/4 v5, 0x0

    iget-wide v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    aput-wide v6, v4, v5

    invoke-virtual {v2, v4}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setFilterById([J)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    .line 1493
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {v4, v2}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    .line 1494
    .local v0, "c":Landroid/database/Cursor;
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1495
    const-string v4, "status"

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 1496
    .local v3, "status":I
    const-string v4, "bytes_so_far"

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    iput v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->download_bytes:I

    .line 1497
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->download_bytes:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {p0, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->publishProgress([Ljava/lang/Object;)V

    .line 1501
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1510
    .end local v0    # "c":Landroid/database/Cursor;
    .end local v2    # "query":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    .end local v3    # "status":I
    :goto_3
    const-wide/16 v4, 0x3e8

    :try_start_2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_1

    .line 1511
    :catch_0
    move-exception v1

    .line 1513
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_1

    .line 1505
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catch_1
    move-exception v1

    .line 1507
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3

    .line 1523
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_2
    move-exception v1

    .line 1525
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_2
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 8
    .param p1, "unused"    # Ljava/lang/String;

    .prologue
    .line 1543
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isInProgress:Z

    .line 1549
    iget-boolean v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isError:Z

    if-eqz v3, :cond_0

    .line 1551
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->closeDialog()V

    .line 1552
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->ErrString:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->showAleartDialog(Ljava/lang/String;)V

    .line 1593
    :goto_0
    return-void

    .line 1555
    :cond_0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1556
    .local v2, "targetfile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1558
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-wide v6, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->apkxSize:J

    cmp-long v3, v4, v6

    if-ltz v3, :cond_3

    .line 1560
    const/4 v0, 0x0

    .line 1563
    .local v0, "count":I
    :goto_1
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetDir:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1578
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->closeDialog()V

    .line 1579
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->validateXAPKZipFiles()V

    goto :goto_0

    .line 1565
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 1566
    const/4 v3, 0x5

    if-le v0, v3, :cond_2

    .line 1568
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    const-string v4, "Other error 1."

    invoke-virtual {v3, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->showAleartDialog(Ljava/lang/String;)V

    goto :goto_0

    .line 1572
    :cond_2
    const-wide/16 v4, 0x3e8

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 1573
    :catch_0
    move-exception v1

    .line 1575
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 1583
    .end local v0    # "count":I
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_3
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$0(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    .line 1585
    :cond_4
    new-instance v2, Ljava/io/File;

    .end local v2    # "targetfile":Ljava/io/File;
    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetDir:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->TargetName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1586
    .restart local v2    # "targetfile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1588
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->closeDialog()V

    .line 1589
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->validateXAPKZipFiles()V

    goto/16 :goto_0

    .line 1592
    :cond_5
    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$0(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    goto/16 :goto_0
.end method

.method protected onPreExecute()V
    .locals 1

    .prologue
    .line 1463
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 1465
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isInProgress:Z

    .line 1466
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->showDialog()V

    .line 1467
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->startdownload()V

    .line 1468
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->onProgressUpdate([Ljava/lang/String;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/String;)V
    .locals 2
    .param p1, "progress"    # [Ljava/lang/String;

    .prologue
    .line 1537
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 1538
    return-void
.end method

.method protected showDialog()V
    .locals 4

    .prologue
    .line 1440
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    if-nez v1, :cond_0

    .line 1442
    new-instance v1, Landroid/app/ProgressDialog;

    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-direct {v1, v2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    .line 1443
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 1444
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05006b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 1446
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050076

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05007a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1448
    .local v0, "msg":Ljava/lang/String;
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1449
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 1451
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1452
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->dailog:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->show()V

    .line 1454
    .end local v0    # "msg":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method protected startdownload()V
    .locals 14

    .prologue
    .line 1371
    const-string v10, "swd3edownload"

    const-string v11, "startdownload"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1373
    new-instance v7, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    iget-object v11, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v11, v11, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTarget:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "cache"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1375
    .local v7, "targetfile":Ljava/io/File;
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v10}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$2(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/content/Context;

    move-result-object v10

    sget-object v11, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    const/4 v12, 0x0

    invoke-virtual {v10, v11, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v10

    iput-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->settings:Landroid/content/SharedPreferences;

    .line 1376
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->settings:Landroid/content/SharedPreferences;

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    iput-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->PE:Landroid/content/SharedPreferences$Editor;

    .line 1377
    const-string v5, "download"

    .line 1378
    .local v5, "serviceString":Ljava/lang/String;
    new-instance v10, Lcom/swd3emozillaonline/providers/DownloadManager;

    iget-object v11, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v11}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    .line 1379
    iget-object v12, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v12}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Lcom/swd3emozillaonline/providers/DownloadManager;-><init>(Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 1378
    iput-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    .line 1380
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->settings:Landroid/content/SharedPreferences;

    const-string v11, "downloadid"

    const-wide/16 v12, 0x0

    invoke-interface {v10, v11, v12, v13}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    iput-wide v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    .line 1381
    iget-wide v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-lez v10, :cond_1

    .line 1383
    const-string v10, "swd3edownload"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "downloadid "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v12, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1384
    new-instance v2, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v2}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    .line 1385
    .local v2, "query":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    const/4 v10, 0x1

    new-array v10, v10, [J

    const/4 v11, 0x0

    iget-wide v12, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    aput-wide v12, v10, v11

    invoke-virtual {v2, v10}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setFilterById([J)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    .line 1386
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {v10, v2}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    .line 1387
    .local v0, "c":Landroid/database/Cursor;
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10

    if-eqz v10, :cond_0

    .line 1389
    const-string v10, "status"

    invoke-interface {v0, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v0, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 1390
    .local v6, "status":I
    const/16 v10, 0x10

    if-eq v6, v10, :cond_0

    .line 1392
    new-instance v3, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync$1;

    invoke-direct {v3, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync$1;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V

    .line 1398
    .local v3, "receiver":Landroid/content/BroadcastReceiver;
    new-instance v1, Landroid/content/IntentFilter;

    const-string v10, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v1, v10}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1399
    .local v1, "filter":Landroid/content/IntentFilter;
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v10, v3, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1400
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1437
    .end local v0    # "c":Landroid/database/Cursor;
    .end local v2    # "query":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    .end local v3    # "receiver":Landroid/content/BroadcastReceiver;
    .end local v6    # "status":I
    :goto_0
    return-void

    .line 1407
    .end local v1    # "filter":Landroid/content/IntentFilter;
    .restart local v0    # "c":Landroid/database/Cursor;
    .restart local v2    # "query":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1409
    .end local v0    # "c":Landroid/database/Cursor;
    .end local v2    # "query":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    :cond_1
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 1410
    invoke-virtual {v7}, Ljava/io/File;->deleteOnExit()V

    .line 1412
    :cond_2
    new-instance v10, Ljava/lang/StringBuilder;

    sget-object v11, Lcom/softstar/swd3e/swd3eDownloaderActivity;->url360:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v11, v11, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetname:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    .line 1413
    .local v9, "uri":Landroid/net/Uri;
    new-instance v4, Lcom/swd3emozillaonline/providers/DownloadManager$Request;

    invoke-direct {v4, v9}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 1415
    .local v4, "request":Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v10}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$2(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f05006b

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 1416
    .local v8, "title":Ljava/lang/CharSequence;
    invoke-virtual {v4, v8}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;

    .line 1417
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " obb file."

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;

    .line 1419
    const/4 v10, 0x1

    invoke-virtual {v4, v10}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->setVisibleInDownloadsUi(Z)Lcom/swd3emozillaonline/providers/DownloadManager$Request;

    .line 1420
    const-string v10, "swd3edownload"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "start new download"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1421
    invoke-static {v7}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v10

    invoke-virtual {v4, v10}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->setDestinationUri(Landroid/net/Uri;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;

    .line 1422
    new-instance v1, Landroid/content/IntentFilter;

    const-string v10, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v1, v10}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1423
    .restart local v1    # "filter":Landroid/content/IntentFilter;
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {v10, v4}, Lcom/swd3emozillaonline/providers/DownloadManager;->enqueue(Lcom/swd3emozillaonline/providers/DownloadManager$Request;)J

    move-result-wide v10

    iput-wide v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    .line 1424
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->PE:Landroid/content/SharedPreferences$Editor;

    const-string v11, "downloadid"

    iget-wide v12, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    invoke-interface {v10, v11, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1425
    const-string v10, "swd3edownload"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "new downloadid "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v12, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->downloadid:J

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1426
    new-instance v10, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync$2;

    invoke-direct {v10, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync$2;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V

    iput-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->receiver:Landroid/content/BroadcastReceiver;

    .line 1432
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v11, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v10, v11, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto/16 :goto_0
.end method
