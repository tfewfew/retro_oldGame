.class Lcom/softstar/swd3e/swd3eDownloaderActivity$1;
.super Landroid/os/AsyncTask;
.source "swd3eDownloaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity;->validateXAPKZipFiles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Object;",
        "Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    .line 360
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method static synthetic access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)Lcom/softstar/swd3e/swd3eDownloaderActivity;
    .locals 1

    .prologue
    .line 360
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    return-object v0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 41
    .param p1, "params"    # [Ljava/lang/Object;

    .prologue
    .line 381
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v28

    .line 383
    .local v28, "fileName":Ljava/lang/String;
    const/high16 v3, 0x40000

    new-array v2, v3, [B

    .line 385
    .local v2, "buf":[B
    :try_start_0
    new-instance v38, Lcom/android/vending/expansion/zipfile/ZipResourceFile;

    move-object/from16 v0, v38

    move-object/from16 v1, v28

    invoke-direct {v0, v1}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;-><init>(Ljava/lang/String;)V

    .line 386
    .local v38, "zrf":Lcom/android/vending/expansion/zipfile/ZipResourceFile;
    invoke-virtual/range {v38 .. v38}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getAllEntries()[Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;

    move-result-object v26

    .line 390
    .local v26, "entries":[Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    const-wide/16 v4, 0x0

    .line 391
    .local v4, "totalCompressedLength":J
    move-object/from16 v0, v26

    array-length v6, v0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v6, :cond_1

    .line 394
    const/4 v10, 0x0

    .line 395
    .local v10, "averageVerifySpeed":F
    move-wide/from16 v36, v4

    .line 403
    .local v36, "totalBytesRemaining":J
    move-object/from16 v0, v26

    array-length v0, v0

    move/from16 v40, v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    move/from16 v39, v3

    :goto_1
    move/from16 v0, v39

    move/from16 v1, v40

    if-lt v0, v1, :cond_2

    .line 474
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .end local v4    # "totalCompressedLength":J
    .end local v10    # "averageVerifySpeed":F
    .end local v26    # "entries":[Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    .end local v36    # "totalBytesRemaining":J
    .end local v38    # "zrf":Lcom/android/vending/expansion/zipfile/ZipResourceFile;
    :cond_0
    :goto_2
    return-object v3

    .line 391
    .restart local v4    # "totalCompressedLength":J
    .restart local v26    # "entries":[Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    .restart local v38    # "zrf":Lcom/android/vending/expansion/zipfile/ZipResourceFile;
    :cond_1
    :try_start_1
    aget-object v27, v26, v3

    .line 392
    .local v27, "entry":Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    move-object/from16 v0, v27

    iget-wide v12, v0, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->mCompressedLength:J

    add-long/2addr v4, v12

    .line 391
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 403
    .end local v27    # "entry":Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    .restart local v10    # "averageVerifySpeed":F
    .restart local v36    # "totalBytesRemaining":J
    :cond_2
    aget-object v27, v26, v39

    .line 404
    .restart local v27    # "entry":Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    const-wide/16 v6, -0x1

    move-object/from16 v0, v27

    iget-wide v12, v0, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->mCRC32:J

    cmp-long v3, v6, v12

    if-eqz v3, :cond_a

    .line 405
    move-object/from16 v0, v27

    iget-wide v0, v0, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->mUncompressedLength:J

    move-wide/from16 v30, v0

    .line 406
    .local v30, "length":J
    new-instance v19, Ljava/util/zip/CRC32;

    invoke-direct/range {v19 .. v19}, Ljava/util/zip/CRC32;-><init>()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 407
    .local v19, "crc":Ljava/util/zip/CRC32;
    const/16 v21, 0x0

    .line 409
    .local v21, "dis":Ljava/io/DataInputStream;
    :try_start_2
    new-instance v24, Ljava/io/DataInputStream;

    .line 410
    move-object/from16 v0, v27

    iget-object v3, v0, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->mFileName:Ljava/lang/String;

    move-object/from16 v0, v38

    invoke-virtual {v0, v3}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getInputStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 409
    move-object/from16 v0, v24

    invoke-direct {v0, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 412
    .end local v21    # "dis":Ljava/io/DataInputStream;
    .local v24, "dis":Ljava/io/DataInputStream;
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v32

    .line 413
    .local v32, "startTime":J
    :cond_3
    const-wide/16 v6, 0x0

    cmp-long v3, v30, v6

    if-gtz v3, :cond_4

    .line 447
    invoke-virtual/range {v19 .. v19}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v6

    move-object/from16 v0, v27

    iget-wide v12, v0, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->mCRC32:J

    cmp-long v3, v6, v12

    if-eqz v3, :cond_9

    .line 448
    const-string v3, "LVLDL"

    .line 449
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "CRC does not match for entry: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 450
    move-object/from16 v0, v27

    iget-object v7, v0, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->mFileName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 449
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 448
    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    const-string v3, "LVLDL"

    .line 452
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "In file: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v27 .. v27}, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->getZipFileName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 451
    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-result-object v3

    .line 456
    const/4 v6, 0x1

    :try_start_4
    new-array v6, v6, [Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    const/4 v7, 0x0

    .line 457
    new-instance v11, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    .line 460
    const-wide/16 v16, 0x0

    .line 461
    const/16 v18, 0x0

    move-wide v12, v4

    move-wide v14, v4

    .line 457
    invoke-direct/range {v11 .. v18}, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;-><init>(JJJF)V

    aput-object v11, v6, v7

    .line 456
    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->publishProgress([Ljava/lang/Object;)V

    .line 463
    if-eqz v24, :cond_0

    .line 464
    invoke-virtual/range {v24 .. v24}, Ljava/io/DataInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto/16 :goto_2

    .line 469
    .end local v4    # "totalCompressedLength":J
    .end local v10    # "averageVerifySpeed":F
    .end local v19    # "crc":Ljava/util/zip/CRC32;
    .end local v24    # "dis":Ljava/io/DataInputStream;
    .end local v26    # "entries":[Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    .end local v27    # "entry":Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    .end local v30    # "length":J
    .end local v32    # "startTime":J
    .end local v36    # "totalBytesRemaining":J
    .end local v38    # "zrf":Lcom/android/vending/expansion/zipfile/ZipResourceFile;
    :catch_0
    move-exception v25

    .line 470
    .local v25, "e":Ljava/io/IOException;
    invoke-virtual/range {v25 .. v25}, Ljava/io/IOException;->printStackTrace()V

    .line 471
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto/16 :goto_2

    .line 414
    .end local v25    # "e":Ljava/io/IOException;
    .restart local v4    # "totalCompressedLength":J
    .restart local v10    # "averageVerifySpeed":F
    .restart local v19    # "crc":Ljava/util/zip/CRC32;
    .restart local v24    # "dis":Ljava/io/DataInputStream;
    .restart local v26    # "entries":[Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    .restart local v27    # "entry":Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;
    .restart local v30    # "length":J
    .restart local v32    # "startTime":J
    .restart local v36    # "totalBytesRemaining":J
    .restart local v38    # "zrf":Lcom/android/vending/expansion/zipfile/ZipResourceFile;
    :cond_4
    :try_start_5
    array-length v3, v2

    int-to-long v6, v3

    cmp-long v3, v30, v6

    if-lez v3, :cond_6

    array-length v3, v2

    int-to-long v6, v3

    :goto_3
    long-to-int v0, v6

    move/from16 v29, v0

    .line 416
    .local v29, "seek":I
    const/4 v3, 0x0

    move-object/from16 v0, v24

    move/from16 v1, v29

    invoke-virtual {v0, v2, v3, v1}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 417
    const/4 v3, 0x0

    move-object/from16 v0, v19

    move/from16 v1, v29

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 418
    move/from16 v0, v29

    int-to-long v6, v0

    sub-long v30, v30, v6

    .line 419
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 420
    .local v22, "currentTime":J
    sub-long v34, v22, v32

    .line 421
    .local v34, "timePassed":J
    const-wide/16 v6, 0x0

    cmp-long v3, v34, v6

    if-lez v3, :cond_5

    .line 422
    move/from16 v0, v29

    int-to-float v3, v0

    .line 423
    move-wide/from16 v0, v34

    long-to-float v6, v0

    .line 422
    div-float v20, v3, v6

    .line 424
    .local v20, "currentSpeedSample":F
    const/4 v3, 0x0

    cmpl-float v3, v3, v10

    if-eqz v3, :cond_7

    .line 425
    const v3, 0x3ba3d70a    # 0.005f

    mul-float v3, v3, v20

    .line 427
    const v6, 0x3f7eb852    # 0.995f

    mul-float/2addr v6, v10

    .line 425
    add-float v10, v3, v6

    .line 432
    :goto_4
    move/from16 v0, v29

    int-to-long v6, v0

    sub-long v36, v36, v6

    .line 433
    move-wide/from16 v0, v36

    long-to-float v3, v0

    div-float/2addr v3, v10

    float-to-long v8, v3

    .line 434
    .local v8, "timeRemaining":J
    const/4 v3, 0x1

    new-array v11, v3, [Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    const/4 v12, 0x0

    .line 435
    new-instance v3, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    .line 437
    sub-long v6, v4, v36

    .line 435
    invoke-direct/range {v3 .. v10}, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;-><init>(JJJF)V

    aput-object v3, v11, v12

    .line 434
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->publishProgress([Ljava/lang/Object;)V

    .line 443
    .end local v8    # "timeRemaining":J
    .end local v20    # "currentSpeedSample":F
    :cond_5
    move-wide/from16 v32, v22

    .line 444
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$11(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 445
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-result-object v3

    .line 456
    const/4 v6, 0x1

    :try_start_6
    new-array v6, v6, [Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    const/4 v7, 0x0

    .line 457
    new-instance v11, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    .line 460
    const-wide/16 v16, 0x0

    .line 461
    const/16 v18, 0x0

    move-wide v12, v4

    move-wide v14, v4

    .line 457
    invoke-direct/range {v11 .. v18}, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;-><init>(JJJF)V

    aput-object v11, v6, v7

    .line 456
    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->publishProgress([Ljava/lang/Object;)V

    .line 463
    if-eqz v24, :cond_0

    .line 464
    invoke-virtual/range {v24 .. v24}, Ljava/io/DataInputStream;->close()V

    goto/16 :goto_2

    .end local v22    # "currentTime":J
    .end local v29    # "seek":I
    .end local v34    # "timePassed":J
    :cond_6
    move-wide/from16 v6, v30

    .line 415
    goto/16 :goto_3

    .line 430
    .restart local v20    # "currentSpeedSample":F
    .restart local v22    # "currentTime":J
    .restart local v29    # "seek":I
    .restart local v34    # "timePassed":J
    :cond_7
    move/from16 v10, v20

    goto :goto_4

    .line 455
    .end local v20    # "currentSpeedSample":F
    .end local v22    # "currentTime":J
    .end local v29    # "seek":I
    .end local v32    # "startTime":J
    .end local v34    # "timePassed":J
    :catchall_0
    move-exception v3

    move-object/from16 v21, v24

    .line 456
    .end local v24    # "dis":Ljava/io/DataInputStream;
    .restart local v21    # "dis":Ljava/io/DataInputStream;
    :goto_5
    const/4 v6, 0x1

    new-array v6, v6, [Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    const/4 v7, 0x0

    .line 457
    new-instance v11, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    .line 460
    const-wide/16 v16, 0x0

    .line 461
    const/16 v18, 0x0

    move-wide v12, v4

    move-wide v14, v4

    .line 457
    invoke-direct/range {v11 .. v18}, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;-><init>(JJJF)V

    aput-object v11, v6, v7

    .line 456
    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->publishProgress([Ljava/lang/Object;)V

    .line 463
    if-eqz v21, :cond_8

    .line 464
    invoke-virtual/range {v21 .. v21}, Ljava/io/DataInputStream;->close()V

    .line 466
    :cond_8
    throw v3

    .line 456
    .end local v21    # "dis":Ljava/io/DataInputStream;
    .restart local v24    # "dis":Ljava/io/DataInputStream;
    .restart local v32    # "startTime":J
    :cond_9
    const/4 v3, 0x1

    new-array v3, v3, [Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    const/4 v6, 0x0

    .line 457
    new-instance v11, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    .line 460
    const-wide/16 v16, 0x0

    .line 461
    const/16 v18, 0x0

    move-wide v12, v4

    move-wide v14, v4

    .line 457
    invoke-direct/range {v11 .. v18}, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;-><init>(JJJF)V

    aput-object v11, v3, v6

    .line 456
    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->publishProgress([Ljava/lang/Object;)V

    .line 463
    if-eqz v24, :cond_a

    .line 464
    invoke-virtual/range {v24 .. v24}, Ljava/io/DataInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 403
    .end local v19    # "crc":Ljava/util/zip/CRC32;
    .end local v24    # "dis":Ljava/io/DataInputStream;
    .end local v30    # "length":J
    .end local v32    # "startTime":J
    :cond_a
    add-int/lit8 v3, v39, 0x1

    move/from16 v39, v3

    goto/16 :goto_1

    .line 455
    .restart local v19    # "crc":Ljava/util/zip/CRC32;
    .restart local v21    # "dis":Ljava/io/DataInputStream;
    .restart local v30    # "length":J
    :catchall_1
    move-exception v3

    goto :goto_5
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/Boolean;

    .prologue
    const/16 v1, 0x8

    const/4 v2, 0x0

    .line 485
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 486
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$6(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 487
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$7(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 488
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$8(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f050071

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 489
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;

    invoke-direct {v1, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$2;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 501
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    const v1, 0x104000a

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 502
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 521
    :goto_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 522
    return-void

    .line 504
    :cond_0
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$6(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 505
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$7(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 506
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$8(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f050072

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 507
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$3;

    invoke-direct {v1, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$3;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 518
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 519
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 364
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$6(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 365
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$7(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 366
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$8(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f050070

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 367
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$1;

    invoke-direct {v1, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1$1;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 373
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    const v1, 0x7f050078

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 374
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 375
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 376
    return-void
.end method

.method protected varargs onProgressUpdate([Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;)V
    .locals 2
    .param p1, "values"    # [Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    .prologue
    .line 479
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->onDownloadProgress(Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;)V

    .line 480
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 481
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;->onProgressUpdate([Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;)V

    return-void
.end method
