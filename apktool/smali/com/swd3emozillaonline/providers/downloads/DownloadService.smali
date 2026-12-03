.class public Lcom/swd3emozillaonline/providers/downloads/DownloadService;
.super Landroid/app/Service;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;,
        Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;
    }
.end annotation


# instance fields
.field private mDownloads:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Long;",
            "Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mNotifier:Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;

.field private mObserver:Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;

.field private mPendingUpdate:Z

.field mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

.field mUpdateThread:Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 45
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mDownloads:Ljava/util/Map;

    .line 45
    return-void
.end method

.method static synthetic access$0(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V
    .locals 0

    .prologue
    .line 156
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->updateFromProvider()V

    return-void
.end method

.method static synthetic access$1(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V
    .locals 0

    .prologue
    .line 336
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->trimDatabase()V

    return-void
.end method

.method static synthetic access$2(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V
    .locals 0

    .prologue
    .line 293
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->removeSpuriousFiles()V

    return-void
.end method

.method static synthetic access$3(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Z
    .locals 1

    .prologue
    .line 71
    iget-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mPendingUpdate:Z

    return v0
.end method

.method static synthetic access$4(Lcom/swd3emozillaonline/providers/downloads/DownloadService;Z)V
    .locals 0

    .prologue
    .line 71
    iput-boolean p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mPendingUpdate:Z

    return-void
.end method

.method static synthetic access$5(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Ljava/util/Map;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mDownloads:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$6(Lcom/swd3emozillaonline/providers/downloads/DownloadService;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;J)V
    .locals 1

    .prologue
    .line 384
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->updateDownload(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;J)V

    return-void
.end method

.method static synthetic access$7(Lcom/swd3emozillaonline/providers/downloads/DownloadService;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;J)Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .locals 2

    .prologue
    .line 369
    invoke-direct {p0, p1, p2, p3}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->insertDownload(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;J)Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$8(Lcom/swd3emozillaonline/providers/downloads/DownloadService;J)V
    .locals 1

    .prologue
    .line 406
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->deleteDownload(J)V

    return-void
.end method

.method static synthetic access$9(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mNotifier:Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;

    return-object v0
.end method

.method private deleteDownload(J)V
    .locals 5
    .param p1, "id"    # J

    .prologue
    .line 407
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mDownloads:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 408
    .local v0, "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    iget v1, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    const/16 v2, 0xc0

    if-ne v1, v2, :cond_0

    .line 409
    const/16 v1, 0x1ea

    iput v1, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    .line 411
    :cond_0
    iget v1, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDestination:I

    if-eqz v1, :cond_1

    .line 412
    iget-object v1, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFileName:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 413
    new-instance v1, Ljava/io/File;

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFileName:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 415
    :cond_1
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    iget-wide v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-interface {v1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->cancelNotification(J)V

    .line 416
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mDownloads:Ljava/util/Map;

    iget-wide v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    return-void
.end method

.method private insertDownload(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;J)Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .locals 4
    .param p1, "reader"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;
    .param p2, "now"    # J

    .prologue
    .line 370
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-virtual {p1, p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->newDownloadInfo(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    move-result-object v0

    .line 371
    .local v0, "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mDownloads:Ljava/util/Map;

    iget-wide v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_0

    .line 374
    invoke-virtual {v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->logVerboseInfo()V

    .line 377
    :cond_0
    invoke-virtual {v0, p2, p3}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->startIfReady(J)V

    .line 378
    return-object v0
.end method

.method private removeSpuriousFiles()V
    .locals 13

    .prologue
    const/4 v12, 0x0

    const/4 v3, 0x0

    .line 294
    invoke-static {}, Landroid/os/Environment;->getDownloadCacheDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    .line 295
    .local v9, "files":[Ljava/io/File;
    if-nez v9, :cond_1

    .line 331
    :cond_0
    return-void

    .line 300
    :cond_1
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 301
    .local v7, "fileSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_0
    array-length v0, v9

    if-lt v10, v0, :cond_6

    .line 312
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 313
    sget-object v1, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    .line 314
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "_data"

    aput-object v4, v2, v12

    move-object v4, v3

    move-object v5, v3

    .line 312
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 315
    .local v6, "cursor":Landroid/database/Cursor;
    if-eqz v6, :cond_4

    .line 316
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 318
    :cond_2
    invoke-interface {v6, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 319
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 321
    :cond_3
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 323
    :cond_4
    invoke-virtual {v7}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .line 324
    .local v11, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 325
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 326
    .local v8, "filename":Ljava/lang/String;
    sget-boolean v0, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v0, :cond_5

    .line 327
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "deleting spurious file "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    :cond_5
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_1

    .line 302
    .end local v6    # "cursor":Landroid/database/Cursor;
    .end local v8    # "filename":Ljava/lang/String;
    .end local v11    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_6
    aget-object v0, v9, v10

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lost+found"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 301
    :cond_7
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 305
    :cond_8
    aget-object v0, v9, v10

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 306
    const-string v1, "recovery"

    .line 305
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    .line 306
    if-nez v0, :cond_7

    .line 309
    aget-object v0, v9, v10

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2
.end method

.method private trimDatabase()V
    .locals 10

    .prologue
    const/4 v4, 0x0

    .line 337
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 338
    sget-object v1, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    .line 339
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v5, "_id"

    aput-object v5, v2, v3

    .line 340
    const-string v3, "status >= \'200\'"

    .line 341
    const-string v5, "lastmod"

    .line 337
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 342
    .local v7, "cursor":Landroid/database/Cursor;
    if-nez v7, :cond_0

    .line 345
    const-string v0, "DownloadManager"

    const-string v1, "null cursor in trimDatabase"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    :goto_0
    return-void

    .line 348
    :cond_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 349
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v0

    add-int/lit16 v9, v0, -0x3e8

    .line 350
    .local v9, "numDelete":I
    const-string v0, "_id"

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 351
    .local v6, "columnId":I
    :goto_1
    if-gtz v9, :cond_2

    .line 362
    .end local v6    # "columnId":I
    .end local v9    # "numDelete":I
    :cond_1
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    goto :goto_0

    .line 353
    .restart local v6    # "columnId":I
    .restart local v9    # "numDelete":I
    :cond_2
    sget-object v0, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    .line 354
    invoke-interface {v7, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 352
    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v8

    .line 355
    .local v8, "downloadUri":Landroid/net/Uri;
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v8, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 356
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 359
    add-int/lit8 v9, v9, -0x1

    goto :goto_1
.end method

.method private updateDownload(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;J)V
    .locals 9
    .param p1, "reader"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;
    .param p2, "info"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .param p3, "now"    # J

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 386
    iget v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mVisibility:I

    .line 387
    .local v3, "oldVisibility":I
    iget v2, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    .line 389
    .local v2, "oldStatus":I
    invoke-virtual {p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->updateFromDatabase(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V

    .line 391
    if-ne v3, v4, :cond_2

    .line 392
    iget v6, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mVisibility:I

    if-eq v6, v4, :cond_2

    .line 393
    iget v6, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    invoke-static {v6}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusCompleted(I)Z

    move-result v6

    if-eqz v6, :cond_2

    move v1, v4

    .line 394
    .local v1, "lostVisibility":Z
    :goto_0
    invoke-static {v2}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusCompleted(I)Z

    move-result v6

    if-nez v6, :cond_3

    .line 395
    iget v6, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    invoke-static {v6}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusCompleted(I)Z

    move-result v6

    if-eqz v6, :cond_3

    move v0, v4

    .line 396
    .local v0, "justCompleted":Z
    :goto_1
    if-nez v1, :cond_0

    if-eqz v0, :cond_1

    .line 397
    :cond_0
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    iget-wide v6, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-interface {v4, v6, v7}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->cancelNotification(J)V

    .line 400
    :cond_1
    invoke-virtual {p2, p3, p4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->startIfReady(J)V

    .line 401
    return-void

    .end local v0    # "justCompleted":Z
    .end local v1    # "lostVisibility":Z
    :cond_2
    move v1, v5

    .line 391
    goto :goto_0

    .restart local v1    # "lostVisibility":Z
    :cond_3
    move v0, v5

    .line 394
    goto :goto_1
.end method

.method private updateFromProvider()V
    .locals 2

    .prologue
    .line 157
    monitor-enter p0

    .line 158
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mPendingUpdate:Z

    .line 159
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mUpdateThread:Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;

    if-nez v0, :cond_0

    .line 160
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;

    invoke-direct {v0, p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mUpdateThread:Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;

    .line 161
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mUpdateThread:Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;

    invoke-interface {v0, v1}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->startThread(Ljava/lang/Thread;)V

    .line 157
    :cond_0
    monitor-exit p0

    .line 164
    return-void

    .line 157
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2
    .param p1, "i"    # Landroid/content/Intent;

    .prologue
    .line 105
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 106
    const-string v1, "Cannot bind to Download Manager Service"

    .line 105
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreate()V
    .locals 4

    .prologue
    .line 113
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 114
    sget-boolean v0, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v0, :cond_0

    .line 115
    const-string v0, "DownloadManager"

    const-string v1, "Service onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    if-nez v0, :cond_1

    .line 119
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;

    invoke-direct {v0, p0}, Lcom/swd3emozillaonline/providers/downloads/RealSystemFacade;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .line 122
    :cond_1
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;

    invoke-direct {v0, p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mObserver:Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;

    .line 123
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 124
    sget-object v1, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mObserver:Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;

    .line 123
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 126
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-direct {v0, p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;-><init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mNotifier:Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;

    .line 127
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v0}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->cancelAllNotifications()V

    .line 129
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->updateFromProvider()V

    .line 130
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 146
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mObserver:Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 147
    sget-boolean v0, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v0, :cond_0

    .line 148
    const-string v0, "DownloadManager"

    const-string v1, "Service onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 151
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .prologue
    .line 134
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    .line 135
    .local v0, "returnValue":I
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_0

    .line 136
    const-string v1, "DownloadManager"

    const-string v2, "Service onStart"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    :cond_0
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->updateFromProvider()V

    .line 139
    return v0
.end method
