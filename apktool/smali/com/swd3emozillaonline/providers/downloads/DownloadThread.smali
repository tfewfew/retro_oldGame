.class public Lcom/swd3emozillaonline/providers/downloads/DownloadThread;
.super Ljava/lang/Thread;
.source "DownloadThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;,
        Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;,
        Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;,
        Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

.field private mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemFacade"    # Lcom/swd3emozillaonline/providers/downloads/SystemFacade;
    .param p3, "info"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    .line 55
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .line 56
    iput-object p3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 57
    return-void
.end method

.method static synthetic access$0(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 928
    invoke-static {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->sanitizeMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private addRequestHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/client/methods/HttpGet;)V
    .locals 4
    .param p1, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .param p2, "request"    # Lorg/apache/http/client/methods/HttpGet;

    .prologue
    .line 867
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getHeaders()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    .line 871
    iget-boolean v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mContinuingDownload:Z

    if-eqz v1, :cond_1

    .line 872
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 873
    const-string v1, "If-Match"

    iget-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    invoke-virtual {p2, v1, v2}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 875
    :cond_0
    const-string v1, "Range"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bytes="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 877
    :cond_1
    return-void

    .line 867
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 868
    .local v0, "header":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p2, v1, v2}, Lorg/apache/http/client/methods/HttpGet;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method private cannotResume(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)Z
    .locals 1
    .param p1, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;

    .prologue
    .line 472
    iget v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-boolean v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNoIntegrity:Z

    if-nez v0, :cond_0

    .line 473
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 472
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private checkConnectivity(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V
    .locals 4
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    .line 246
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->checkCanUseNetwork()I

    move-result v0

    .line 247
    .local v0, "networkUsable":I
    if-eq v0, v3, :cond_2

    .line 248
    const/16 v1, 0xc3

    .line 249
    .local v1, "status":I
    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    .line 250
    const/16 v1, 0xc4

    .line 251
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->notifyPauseDueToSize(Z)V

    .line 256
    :cond_0
    :goto_0
    new-instance v2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    .line 257
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v3, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getLogMessageForNetworkError(I)Ljava/lang/String;

    move-result-object v3

    .line 256
    invoke-direct {v2, p0, v1, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v2

    .line 252
    :cond_1
    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    .line 253
    const/16 v1, 0xc4

    .line 254
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->notifyPauseDueToSize(Z)V

    goto :goto_0

    .line 259
    .end local v1    # "status":I
    :cond_2
    return-void
.end method

.method private checkPausedOrCanceled(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V
    .locals 4
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    const/16 v3, 0x1ea

    .line 374
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    monitor-enter v1

    .line 375
    :try_start_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mControl:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 376
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v2, 0xc1

    .line 377
    const-string v3, "download paused by owner"

    .line 376
    invoke-direct {v0, p0, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v0

    .line 374
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 380
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    if-ne v0, v3, :cond_1

    .line 381
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    .line 382
    const-string v1, "download canceled"

    .line 381
    invoke-direct {v0, p0, v3, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v0

    .line 384
    :cond_1
    return-void
.end method

.method private cleanupDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;I)V
    .locals 2
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "finalStatus"    # I

    .prologue
    .line 309
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->closeDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V

    .line 310
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusError(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 311
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 312
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 314
    :cond_0
    return-void
.end method

.method private closeDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V
    .locals 4
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;

    .prologue
    .line 355
    :try_start_0
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;

    if-eqz v1, :cond_0

    .line 356
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 357
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 367
    :cond_0
    :goto_0
    return-void

    .line 359
    :catch_0
    move-exception v0

    .line 360
    .local v0, "ex":Ljava/io/IOException;
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v1, :cond_0

    .line 361
    const-string v1, "DownloadManager"

    .line 362
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exception when closing the file after download : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 363
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 362
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 361
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private executeDownload(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Landroid/net/http/AndroidHttpClient;Lorg/apache/http/client/methods/HttpGet;)V
    .locals 7
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "client"    # Landroid/net/http/AndroidHttpClient;
    .param p3, "request"    # Lorg/apache/http/client/methods/HttpGet;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;,
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;
        }
    .end annotation

    .prologue
    .line 220
    new-instance v2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V

    .line 221
    .local v2, "innerState":Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    const/16 v4, 0x1000

    new-array v0, v4, [B

    .line 223
    .local v0, "data":[B
    invoke-direct {p0, p1, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->setupDestinationFile(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V

    .line 224
    invoke-direct {p0, v2, p3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->addRequestHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/client/methods/HttpGet;)V

    .line 228
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->checkConnectivity(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V

    .line 230
    invoke-direct {p0, p1, p2, p3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->sendRequest(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Landroid/net/http/AndroidHttpClient;Lorg/apache/http/client/methods/HttpGet;)Lorg/apache/http/HttpResponse;

    move-result-object v3

    .line 231
    .local v3, "response":Lorg/apache/http/HttpResponse;
    invoke-direct {p0, p1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->handleExceptionalStatus(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/HttpResponse;)V

    .line 233
    sget-boolean v4, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v4, :cond_0

    .line 234
    const-string v4, "DownloadManager"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "received response for "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v6, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    :cond_0
    invoke-direct {p0, p1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->processResponseHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/HttpResponse;)V

    .line 238
    invoke-direct {p0, p1, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->openResponseEntity(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lorg/apache/http/HttpResponse;)Ljava/io/InputStream;

    move-result-object v1

    .line 239
    .local v1, "entityStream":Ljava/io/InputStream;
    invoke-direct {p0, p1, v2, v0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->transferData(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;[BLjava/io/InputStream;)V

    .line 240
    return-void
.end method

.method private finalizeDestinationFile(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V
    .locals 3
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    const/4 v2, -0x1

    .line 300
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    const/16 v1, 0x1a4

    invoke-static {v0, v1, v2, v2}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I

    .line 301
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->syncDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V

    .line 302
    return-void
.end method

.method private getFinalStatusForHttpError(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)I
    .locals 4
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;

    .prologue
    .line 797
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-static {v0}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->isNetworkAvailable(Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 798
    const/16 v0, 0xc3

    .line 804
    :goto_0
    return v0

    .line 799
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNumFailed:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 800
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mCountRetry:Z

    .line 801
    const/16 v0, 0xc2

    goto :goto_0

    .line 803
    :cond_1
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "reached max retries for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-wide v2, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    const/16 v0, 0x1ef

    goto :goto_0
.end method

.method private handleEndOfStream(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V
    .locals 5
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 449
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 450
    .local v1, "values":Landroid/content/ContentValues;
    const-string v2, "current_bytes"

    iget v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 451
    iget-object v2, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    if-nez v2, :cond_0

    .line 452
    const-string v2, "total_bytes"

    iget v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 454
    :cond_0
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3, v1, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 457
    iget-object v2, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 458
    iget v2, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    .line 459
    iget-object v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 458
    if-eq v2, v3, :cond_1

    .line 457
    const/4 v0, 0x1

    .line 460
    .local v0, "lengthMismatched":Z
    :goto_0
    if-eqz v0, :cond_3

    .line 461
    invoke-direct {p0, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->cannotResume(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 462
    new-instance v2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v3, 0x1e9

    .line 463
    const-string v4, "mismatched content length"

    .line 462
    invoke-direct {v2, p0, v3, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v2

    .line 457
    .end local v0    # "lengthMismatched":Z
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 465
    .restart local v0    # "lengthMismatched":Z
    :cond_2
    new-instance v2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->getFinalStatusForHttpError(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)I

    move-result v3

    .line 466
    const-string v4, "closed socket before end of file"

    .line 465
    invoke-direct {v2, p0, v3, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v2

    .line 469
    :cond_3
    return-void
.end method

.method private handleExceptionalStatus(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/HttpResponse;)V
    .locals 4
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .param p3, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;,
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;
        }
    .end annotation

    .prologue
    .line 664
    invoke-interface {p3}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v2

    invoke-interface {v2}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v1

    .line 665
    .local v1, "statusCode":I
    const/16 v2, 0x1f7

    if-ne v1, v2, :cond_0

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v2, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNumFailed:I

    const/4 v3, 0x5

    if-ge v2, v3, :cond_0

    .line 666
    invoke-direct {p0, p1, p3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->handleServiceUnavailable(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lorg/apache/http/HttpResponse;)V

    .line 668
    :cond_0
    const/16 v2, 0x12d

    if-eq v1, v2, :cond_1

    const/16 v2, 0x12e

    if-eq v1, v2, :cond_1

    const/16 v2, 0x12f

    if-eq v1, v2, :cond_1

    .line 669
    const/16 v2, 0x133

    if-ne v1, v2, :cond_2

    .line 670
    :cond_1
    invoke-direct {p0, p1, p3, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->handleRedirect(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lorg/apache/http/HttpResponse;I)V

    .line 673
    :cond_2
    iget-boolean v2, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mContinuingDownload:Z

    if-eqz v2, :cond_4

    const/16 v0, 0xce

    .line 675
    .local v0, "expectedStatus":I
    :goto_0
    if-eq v1, v0, :cond_3

    .line 676
    invoke-direct {p0, p1, p2, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->handleOtherStatus(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;I)V

    .line 678
    :cond_3
    return-void

    .line 674
    .end local v0    # "expectedStatus":I
    :cond_4
    const/16 v0, 0xc8

    goto :goto_0
.end method

.method private handleOtherStatus(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;I)V
    .locals 4
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .param p3, "statusCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    .line 686
    invoke-static {p3}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusError(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 687
    move v0, p3

    .line 696
    .local v0, "finalStatus":I
    :goto_0
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "http error "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v0, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v1

    .line 688
    .end local v0    # "finalStatus":I
    :cond_0
    const/16 v1, 0x12c

    if-lt p3, v1, :cond_1

    const/16 v1, 0x190

    if-ge p3, v1, :cond_1

    .line 689
    const/16 v0, 0x1ed

    .line 690
    .restart local v0    # "finalStatus":I
    goto :goto_0

    .end local v0    # "finalStatus":I
    :cond_1
    iget-boolean v1, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mContinuingDownload:Z

    if-eqz v1, :cond_2

    .line 691
    const/16 v1, 0xc8

    if-ne p3, v1, :cond_2

    .line 692
    const/16 v0, 0x1e9

    .line 693
    .restart local v0    # "finalStatus":I
    goto :goto_0

    .line 694
    .end local v0    # "finalStatus":I
    :cond_2
    const/16 v0, 0x1ee

    .restart local v0    # "finalStatus":I
    goto :goto_0
.end method

.method private handleRedirect(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lorg/apache/http/HttpResponse;I)V
    .locals 6
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "response"    # Lorg/apache/http/HttpResponse;
    .param p3, "statusCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;,
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;
        }
    .end annotation

    .prologue
    .line 704
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_0

    .line 705
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "got HTTP redirect "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    :cond_0
    iget v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRedirectCount:I

    const/4 v4, 0x5

    if-lt v3, v4, :cond_1

    .line 708
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v4, 0x1f1

    .line 709
    const-string v5, "too many redirects"

    .line 708
    invoke-direct {v3, p0, v4, v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v3

    .line 711
    :cond_1
    const-string v3, "Location"

    invoke-interface {p2, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v1

    .line 712
    .local v1, "header":Lorg/apache/http/Header;
    if-nez v1, :cond_2

    .line 713
    return-void

    .line 715
    :cond_2
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_3

    .line 716
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Location :"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 721
    :cond_3
    :try_start_0
    new-instance v3, Ljava/net/URI;

    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/net/URI;

    invoke-interface {v1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/net/URI;->resolve(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v3

    .line 722
    invoke-virtual {v3}, Ljava/net/URI;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 732
    .local v2, "newUri":Ljava/lang/String;
    iget v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRedirectCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRedirectCount:I

    .line 733
    iput-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRequestUri:Ljava/lang/String;

    .line 734
    const/16 v3, 0x12d

    if-eq p3, v3, :cond_4

    const/16 v3, 0x12f

    if-ne p3, v3, :cond_5

    .line 737
    :cond_4
    iput-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mNewUri:Ljava/lang/String;

    .line 739
    :cond_5
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;)V

    throw v3

    .line 723
    .end local v2    # "newUri":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 724
    .local v0, "ex":Ljava/net/URISyntaxException;
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v3, :cond_6

    .line 725
    const-string v3, "DownloadManager"

    .line 726
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Couldn\'t resolve redirect URI "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 727
    const-string v5, " for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v5, v5, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 726
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 725
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    :cond_6
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v4, 0x1ef

    .line 730
    const-string v5, "Couldn\'t resolve redirect URI"

    .line 729
    invoke-direct {v3, p0, v4, v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v3
.end method

.method private handleServiceUnavailable(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lorg/apache/http/HttpResponse;)V
    .locals 6
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    const v5, 0x15180

    const/16 v4, 0x1e

    .line 748
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_0

    .line 749
    const-string v1, "DownloadManager"

    const-string v2, "got HTTP response code 503"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mCountRetry:Z

    .line 752
    const-string v1, "Retry-After"

    invoke-interface {p2, v1}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 753
    .local v0, "header":Lorg/apache/http/Header;
    if-eqz v0, :cond_2

    .line 755
    :try_start_0
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_1

    .line 756
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Retry-After :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    :cond_1
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    .line 759
    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    if-gez v1, :cond_3

    .line 760
    const/4 v1, 0x0

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 775
    :cond_2
    :goto_0
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v2, 0xc2

    .line 776
    const-string v3, "got 503 Service Unavailable, will retry later"

    .line 775
    invoke-direct {v1, p0, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v1

    .line 762
    :cond_3
    :try_start_1
    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    if-ge v1, v4, :cond_5

    .line 763
    const/16 v1, 0x1e

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    .line 767
    :cond_4
    :goto_1
    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    sget-object v2, Lcom/swd3emozillaonline/providers/downloads/Helpers;->sRandom:Ljava/util/Random;

    .line 768
    const/16 v3, 0x1f

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    .line 769
    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    mul-int/lit16 v1, v1, 0x3e8

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    goto :goto_0

    .line 771
    :catch_0
    move-exception v1

    goto :goto_0

    .line 764
    :cond_5
    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    if-le v1, v5, :cond_4

    .line 765
    const v1, 0x15180

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method private logNetworkState()V
    .locals 0

    .prologue
    .line 531
    return-void
.end method

.method private notifyDownloadCompleted(IZIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "status"    # I
    .param p2, "countRetry"    # Z
    .param p3, "retryAfter"    # I
    .param p4, "gotData"    # Z
    .param p5, "filename"    # Ljava/lang/String;
    .param p6, "uri"    # Ljava/lang/String;
    .param p7, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 886
    invoke-direct/range {p0 .. p7}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->notifyThroughDatabase(IZIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 888
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusCompleted(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 889
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->sendIntentIfRequested()V

    .line 891
    :cond_0
    return-void
.end method

.method private notifyThroughDatabase(IZIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "status"    # I
    .param p2, "countRetry"    # Z
    .param p3, "retryAfter"    # I
    .param p4, "gotData"    # Z
    .param p5, "filename"    # Ljava/lang/String;
    .param p6, "uri"    # Ljava/lang/String;
    .param p7, "mimeType"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 896
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 897
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "status"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 898
    const-string v1, "_data"

    invoke-virtual {v0, v1, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 899
    if-eqz p6, :cond_0

    .line 900
    const-string v1, "uri"

    invoke-virtual {v0, v1, p6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 902
    :cond_0
    const-string v1, "mimetype"

    invoke-virtual {v0, v1, p7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    const-string v1, "lastmod"

    .line 904
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v2}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 903
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 905
    const-string v1, "method"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 906
    if-nez p2, :cond_1

    .line 907
    const-string v1, "numfailed"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 914
    :goto_0
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v0, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 916
    return-void

    .line 908
    :cond_1
    if-eqz p4, :cond_2

    .line 909
    const-string v1, "numfailed"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 911
    :cond_2
    const-string v1, "numfailed"

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v2, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNumFailed:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0
.end method

.method private openResponseEntity(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lorg/apache/http/HttpResponse;)Ljava/io/InputStream;
    .locals 5
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    .line 516
    :try_start_0
    invoke-interface {p2}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    .line 517
    :catch_0
    move-exception v0

    .line 518
    .local v0, "ex":Ljava/io/IOException;
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->logNetworkState()V

    .line 519
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->getFinalStatusForHttpError(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)I

    move-result v2

    .line 520
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "while getting entity: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 519
    invoke-direct {v1, p0, v2, v3, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private processResponseHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/HttpResponse;)V
    .locals 11
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .param p3, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    .line 539
    iget-boolean v1, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mContinuingDownload:Z

    if-eqz v1, :cond_0

    .line 575
    :goto_0
    return-void

    .line 544
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->readResponseHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/HttpResponse;)V

    .line 548
    :try_start_0
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    .line 549
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v2, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    .line 550
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v3, v3, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHint:Ljava/lang/String;

    .line 551
    iget-object v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentDisposition:Ljava/lang/String;

    .line 552
    iget-object v5, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLocation:Ljava/lang/String;

    .line 553
    iget-object v6, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    .line 554
    iget-object v7, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v7, v7, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDestination:I

    .line 555
    iget-object v8, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    if-eqz v8, :cond_2

    .line 556
    iget-object v8, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 557
    :goto_1
    iget-object v10, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-boolean v10, v10, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mIsPublicApi:Z

    .line 547
    invoke-static/range {v1 .. v10}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->generateSaveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;
    :try_end_0
    .catch Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError; {:try_start_0 .. :try_end_0} :catch_0

    .line 562
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 567
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v1, :cond_1

    .line 568
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "writing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v3, v3, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 569
    iget-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 568
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->updateDatabaseFromHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V

    .line 574
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->checkConnectivity(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V

    goto :goto_0

    .line 556
    :cond_2
    const-wide/16 v8, 0x0

    goto :goto_1

    .line 558
    :catch_0
    move-exception v0

    .line 559
    .local v0, "exc":Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    iget v2, v0, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;->mStatus:I

    iget-object v3, v0, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;->mMessage:Ljava/lang/String;

    invoke-direct {v1, p0, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v1

    .line 563
    .end local v0    # "exc":Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
    :catch_1
    move-exception v0

    .line 564
    .local v0, "exc":Ljava/io/FileNotFoundException;
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v2, 0x1ec

    .line 565
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "while opening destination file: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 564
    invoke-direct {v1, p0, v2, v3, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private readFromResponse(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;[BLjava/io/InputStream;)I
    .locals 7
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .param p3, "data"    # [B
    .param p4, "entityStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    .line 489
    :try_start_0
    invoke-virtual {p4, p3}, Ljava/io/InputStream;->read([B)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    return v3

    .line 490
    :catch_0
    move-exception v0

    .line 491
    .local v0, "ex":Ljava/io/IOException;
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->logNetworkState()V

    .line 492
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 493
    .local v2, "values":Landroid/content/ContentValues;
    const-string v3, "current_bytes"

    iget v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 494
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v2, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 496
    invoke-direct {p0, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->cannotResume(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 497
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "while reading response: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 498
    const-string v4, ", can\'t resume interrupted download with no ETag"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 497
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 499
    .local v1, "message":Ljava/lang/String;
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v4, 0x1e9

    invoke-direct {v3, p0, v4, v1, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 502
    .end local v1    # "message":Ljava/lang/String;
    :cond_0
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->getFinalStatusForHttpError(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)I

    move-result v4

    .line 503
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "while reading response: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 502
    invoke-direct {v3, p0, v4, v5, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private readResponseHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;Lorg/apache/http/HttpResponse;)V
    .locals 6
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .param p3, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    .line 600
    const-string v3, "Content-Disposition"

    invoke-interface {p3, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 601
    .local v0, "header":Lorg/apache/http/Header;
    if-eqz v0, :cond_0

    .line 602
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentDisposition:Ljava/lang/String;

    .line 604
    :cond_0
    const-string v3, "Content-Location"

    invoke-interface {p3, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 605
    if-eqz v0, :cond_1

    .line 606
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLocation:Ljava/lang/String;

    .line 608
    :cond_1
    iget-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    if-nez v3, :cond_2

    .line 609
    const-string v3, "Content-Type"

    invoke-interface {p3, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 610
    if-eqz v0, :cond_2

    .line 611
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->sanitizeMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    .line 614
    :cond_2
    const-string v3, "ETag"

    invoke-interface {p3, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 615
    if-eqz v0, :cond_3

    .line 616
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    .line 618
    :cond_3
    const/4 v1, 0x0

    .line 619
    .local v1, "headerTransferEncoding":Ljava/lang/String;
    const-string v3, "Transfer-Encoding"

    invoke-interface {p3, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 620
    if-eqz v0, :cond_4

    .line 621
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 623
    :cond_4
    if-nez v1, :cond_8

    .line 624
    const-string v3, "Content-Length"

    invoke-interface {p3, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 625
    if-eqz v0, :cond_5

    .line 626
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    .line 627
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 628
    iget-object v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 627
    iput-wide v4, v3, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    .line 637
    :cond_5
    :goto_0
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_6

    .line 638
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Content-Disposition: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 639
    iget-object v5, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentDisposition:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 638
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Content-Length: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 641
    iget-object v5, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 640
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Content-Location: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 643
    iget-object v5, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLocation:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 642
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Content-Type: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 645
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ETag: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Transfer-Encoding: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    :cond_6
    iget-object v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    if-nez v3, :cond_9

    .line 650
    if-eqz v1, :cond_7

    .line 651
    const-string v3, "chunked"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 649
    :cond_7
    const/4 v2, 0x1

    .line 652
    .local v2, "noSizeInfo":Z
    :goto_1
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-boolean v3, v3, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNoIntegrity:Z

    if-nez v3, :cond_a

    if-eqz v2, :cond_a

    .line 653
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v4, 0x1ef

    .line 654
    const-string v5, "can\'t know size of download, giving up"

    .line 653
    invoke-direct {v3, p0, v4, v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v3

    .line 632
    .end local v2    # "noSizeInfo":Z
    :cond_8
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_5

    .line 633
    const-string v3, "DownloadManager"

    .line 634
    const-string v4, "ignoring content-length because of xfer-encoding"

    .line 633
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 649
    :cond_9
    const/4 v2, 0x0

    goto :goto_1

    .line 656
    .restart local v2    # "noSizeInfo":Z
    :cond_a
    return-void
.end method

.method private reportProgress(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V
    .locals 9
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;

    .prologue
    const/4 v8, 0x0

    .line 390
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v3}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->currentTimeMillis()J

    move-result-wide v0

    .line 391
    .local v0, "now":J
    iget v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    iget v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesNotified:I

    sub-int/2addr v3, v4

    const/16 v4, 0x1000

    if-le v3, v4, :cond_0

    .line 392
    iget-wide v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mTimeLastNotification:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x5dc

    cmp-long v3, v4, v6

    if-lez v3, :cond_0

    .line 393
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 394
    .local v2, "values":Landroid/content/ContentValues;
    const-string v3, "current_bytes"

    iget v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 395
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v2, v8, v8}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 397
    iget v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    iput v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesNotified:I

    .line 398
    iput-wide v0, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mTimeLastNotification:J

    .line 400
    .end local v2    # "values":Landroid/content/ContentValues;
    :cond_0
    return-void
.end method

.method private static sanitizeMimeType(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 930
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 932
    const/16 v2, 0x3b

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 933
    .local v1, "semicolonIndex":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 934
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object p0

    .line 938
    .end local v1    # "semicolonIndex":I
    .end local p0    # "mimeType":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object p0

    .line 937
    .restart local p0    # "mimeType":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 938
    .local v0, "npe":Ljava/lang/NullPointerException;
    const/4 p0, 0x0

    goto :goto_0
.end method

.method private sendRequest(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Landroid/net/http/AndroidHttpClient;Lorg/apache/http/client/methods/HttpGet;)Lorg/apache/http/HttpResponse;
    .locals 5
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "client"    # Landroid/net/http/AndroidHttpClient;
    .param p3, "request"    # Lorg/apache/http/client/methods/HttpGet;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    .line 785
    :try_start_0
    invoke-virtual {p2, p3}, Landroid/net/http/AndroidHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v1

    return-object v1

    .line 786
    :catch_0
    move-exception v0

    .line 787
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v2, 0x1ef

    .line 788
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "while trying to execute request: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 787
    invoke-direct {v1, p0, v2, v3, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 789
    .end local v0    # "ex":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v0

    .line 790
    .local v0, "ex":Ljava/io/IOException;
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->logNetworkState()V

    .line 791
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->getFinalStatusForHttpError(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)I

    move-result v2

    .line 792
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "while trying to execute request: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 791
    invoke-direct {v1, p0, v2, v3, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private setupDestinationFile(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V
    .locals 9
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    const/16 v7, 0x1ec

    const/4 v8, 0x1

    .line 814
    iget-object v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 817
    iget-object v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->isFilenameValid(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 819
    new-instance v4, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    .line 820
    const-string v5, "found invalid internal destination filename"

    .line 819
    invoke-direct {v4, p0, v7, v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v4

    .line 823
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 824
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 825
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 826
    .local v2, "fileLength":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_3

    .line 829
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 830
    const/4 v4, 0x0

    iput-object v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 857
    .end local v1    # "f":Ljava/io/File;
    .end local v2    # "fileLength":J
    :cond_1
    :goto_0
    iget-object v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;

    if-eqz v4, :cond_2

    .line 858
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDestination:I

    if-nez v4, :cond_2

    .line 859
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->closeDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V

    .line 861
    :cond_2
    return-void

    .line 831
    .restart local v1    # "f":Ljava/io/File;
    .restart local v2    # "fileLength":J
    :cond_3
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mETag:Ljava/lang/String;

    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-boolean v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNoIntegrity:Z

    if-nez v4, :cond_4

    .line 833
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 834
    new-instance v4, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v5, 0x1e9

    .line 835
    const-string v6, "Trying to resume a download that can\'t be resumed"

    .line 834
    invoke-direct {v4, p0, v5, v6}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v4

    .line 839
    :cond_4
    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    iget-object v5, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 840
    const/4 v6, 0x1

    invoke-direct {v4, v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    .line 839
    iput-object v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 846
    long-to-int v4, v2

    iput v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    .line 847
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-wide v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    if-eqz v4, :cond_5

    .line 849
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-wide v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    .line 848
    iput-object v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderContentLength:Ljava/lang/String;

    .line 851
    :cond_5
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mETag:Ljava/lang/String;

    iput-object v4, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    .line 852
    iput-boolean v8, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mContinuingDownload:Z

    goto :goto_0

    .line 841
    :catch_0
    move-exception v0

    .line 842
    .local v0, "exc":Ljava/io/FileNotFoundException;
    new-instance v4, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    .line 843
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "while opening destination for resuming: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 844
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 843
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 842
    invoke-direct {v4, p0, v7, v5, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method

.method private syncDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V
    .locals 6
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;

    .prologue
    .line 320
    const/4 v0, 0x0

    .line 322
    .local v0, "downloadedFileStream":Ljava/io/FileOutputStream;
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/SyncFailedException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .local v1, "downloadedFileStream":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_13
    .catch Ljava/io/SyncFailedException; {:try_start_1 .. :try_end_1} :catch_12
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_11
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_10
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 336
    if-eqz v1, :cond_2

    .line 338
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_e
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_f

    move-object v0, v1

    .line 347
    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :cond_0
    :goto_0
    return-void

    .line 324
    :catch_0
    move-exception v2

    .line 325
    .local v2, "ex":Ljava/io/FileNotFoundException;
    :goto_1
    :try_start_3
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "file "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " not found: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 326
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 325
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 336
    if-eqz v0, :cond_0

    .line 338
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_0

    .line 339
    :catch_1
    move-exception v2

    .line 340
    .local v2, "ex":Ljava/io/IOException;
    const-string v3, "DownloadManager"

    .line 341
    const-string v4, "IOException while closing synced file: "

    .line 340
    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 342
    .local v2, "ex":Ljava/io/FileNotFoundException;
    :catch_2
    move-exception v2

    .line 343
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v3, "DownloadManager"

    const-string v4, "exception while closing file: "

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 327
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    :catch_3
    move-exception v2

    .line 328
    .local v2, "ex":Ljava/io/SyncFailedException;
    :goto_2
    :try_start_5
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "file "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " sync failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 329
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 328
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 336
    if-eqz v0, :cond_0

    .line 338
    :try_start_6
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_0

    .line 339
    :catch_4
    move-exception v2

    .line 340
    .local v2, "ex":Ljava/io/IOException;
    const-string v3, "DownloadManager"

    .line 341
    const-string v4, "IOException while closing synced file: "

    .line 340
    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 342
    .local v2, "ex":Ljava/io/SyncFailedException;
    :catch_5
    move-exception v2

    .line 343
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v3, "DownloadManager"

    const-string v4, "exception while closing file: "

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 330
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    :catch_6
    move-exception v2

    .line 331
    .local v2, "ex":Ljava/io/IOException;
    :goto_3
    :try_start_7
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IOException trying to sync "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 332
    iget-object v5, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 331
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 336
    if-eqz v0, :cond_0

    .line 338
    :try_start_8
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_8

    goto/16 :goto_0

    .line 339
    :catch_7
    move-exception v2

    .line 340
    const-string v3, "DownloadManager"

    .line 341
    const-string v4, "IOException while closing synced file: "

    .line 340
    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    .line 342
    :catch_8
    move-exception v2

    .line 343
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v3, "DownloadManager"

    const-string v4, "exception while closing file: "

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    .line 333
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    :catch_9
    move-exception v2

    .line 334
    .restart local v2    # "ex":Ljava/lang/RuntimeException;
    :goto_4
    :try_start_9
    const-string v3, "DownloadManager"

    const-string v4, "exception while syncing file: "

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 336
    if-eqz v0, :cond_0

    .line 338
    :try_start_a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_b

    goto/16 :goto_0

    .line 339
    :catch_a
    move-exception v2

    .line 340
    .local v2, "ex":Ljava/io/IOException;
    const-string v3, "DownloadManager"

    .line 341
    const-string v4, "IOException while closing synced file: "

    .line 340
    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    .line 342
    .local v2, "ex":Ljava/lang/RuntimeException;
    :catch_b
    move-exception v2

    .line 343
    const-string v3, "DownloadManager"

    const-string v4, "exception while closing file: "

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    .line 335
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    :catchall_0
    move-exception v3

    .line 336
    :goto_5
    if-eqz v0, :cond_1

    .line 338
    :try_start_b
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_c
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_d

    .line 346
    :cond_1
    :goto_6
    throw v3

    .line 339
    :catch_c
    move-exception v2

    .line 340
    .local v2, "ex":Ljava/io/IOException;
    const-string v4, "DownloadManager"

    .line 341
    const-string v5, "IOException while closing synced file: "

    .line 340
    invoke-static {v4, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6

    .line 342
    .end local v2    # "ex":Ljava/io/IOException;
    :catch_d
    move-exception v2

    .line 343
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v4, "DownloadManager"

    const-string v5, "exception while closing file: "

    invoke-static {v4, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6

    .line 339
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    .restart local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :catch_e
    move-exception v2

    .line 340
    .local v2, "ex":Ljava/io/IOException;
    const-string v3, "DownloadManager"

    .line 341
    const-string v4, "IOException while closing synced file: "

    .line 340
    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v1

    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    goto/16 :goto_0

    .line 342
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .end local v2    # "ex":Ljava/io/IOException;
    .restart local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :catch_f
    move-exception v2

    .line 343
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v3, "DownloadManager"

    const-string v4, "exception while closing file: "

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v2    # "ex":Ljava/lang/RuntimeException;
    :cond_2
    move-object v0, v1

    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    goto/16 :goto_0

    .line 335
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :catchall_1
    move-exception v3

    move-object v0, v1

    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    goto :goto_5

    .line 333
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :catch_10
    move-exception v2

    move-object v0, v1

    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    goto :goto_4

    .line 330
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :catch_11
    move-exception v2

    move-object v0, v1

    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    goto/16 :goto_3

    .line 327
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :catch_12
    move-exception v2

    move-object v0, v1

    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    goto/16 :goto_2

    .line 324
    .end local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    :catch_13
    move-exception v2

    move-object v0, v1

    .end local v1    # "downloadedFileStream":Ljava/io/FileOutputStream;
    .restart local v0    # "downloadedFileStream":Ljava/io/FileOutputStream;
    goto/16 :goto_1
.end method

.method private transferData(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;[BLjava/io/InputStream;)V
    .locals 4
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
    .param p3, "data"    # [B
    .param p4, "entityStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    .line 273
    :goto_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->readFromResponse(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;[BLjava/io/InputStream;)I

    move-result v0

    .line 275
    .local v0, "bytesRead":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 276
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->handleEndOfStream(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V

    .line 277
    return-void

    .line 280
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mGotData:Z

    .line 281
    invoke-direct {p0, p1, p3, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->writeDataToDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;[BI)V

    .line 282
    iget v1, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    add-int/2addr v1, v0

    iput v1, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    .line 283
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->reportProgress(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V

    .line 285
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_1

    .line 286
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "downloaded "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 287
    const-string v3, " for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v3, v3, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 286
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    :cond_1
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->checkPausedOrCanceled(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V

    goto :goto_0
.end method

.method private updateDatabaseFromHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V
    .locals 5
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "innerState"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;

    .prologue
    const/4 v4, 0x0

    .line 582
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 583
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "_data"

    iget-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    iget-object v1, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 585
    const-string v1, "etag"

    iget-object v2, p2, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mHeaderETag:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 587
    :cond_0
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 588
    const-string v1, "mimetype"

    iget-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 590
    :cond_1
    const-string v1, "total_bytes"

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-wide v2, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 591
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    invoke-virtual {v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v0, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 593
    return-void
.end method

.method private userAgent()Ljava/lang/String;
    .locals 2

    .prologue
    .line 64
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v0, v1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUserAgent:Ljava/lang/String;

    .line 67
    .local v0, "userAgent":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 68
    const-string v0, "AndroidDownloadManager"

    .line 70
    :cond_0
    return-object v0
.end method

.method private writeDataToDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;[BI)V
    .locals 7
    .param p1, "state"    # Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    .param p2, "data"    # [B
    .param p3, "bytesRead"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
        }
    .end annotation

    .prologue
    .line 414
    :try_start_0
    iget-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;

    if-nez v3, :cond_0

    .line 415
    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    iput-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;

    .line 417
    :cond_0
    iget-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mStream:Ljava/io/FileOutputStream;

    const/4 v4, 0x0

    invoke-virtual {v3, p2, v4, p3}, Ljava/io/FileOutputStream;->write([BII)V

    .line 418
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget v3, v3, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDestination:I

    if-nez v3, :cond_1

    .line 419
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->closeDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 421
    :cond_1
    return-void

    .line 422
    :catch_0
    move-exception v2

    .line 423
    .local v2, "ex":Ljava/io/IOException;
    invoke-static {}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->isExternalMediaMounted()Z

    move-result v3

    if-nez v3, :cond_2

    .line 424
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    .line 425
    const/16 v4, 0x1f3

    .line 426
    const-string v5, "external media not mounted while writing destination file"

    .line 424
    invoke-direct {v3, p0, v4, v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V

    throw v3

    .line 430
    :cond_2
    iget-object v3, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    invoke-static {v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->getFilesystemRoot(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 429
    invoke-static {v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->getAvailableBytes(Ljava/io/File;)J

    move-result-wide v0

    .line 431
    .local v0, "availableBytes":J
    int-to-long v4, p3

    cmp-long v3, v0, v4

    if-gez v3, :cond_3

    .line 432
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    .line 433
    const/16 v4, 0x1f2

    .line 434
    const-string v5, "insufficient space while writing destination file"

    .line 432
    invoke-direct {v3, p0, v4, v5, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 437
    :cond_3
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;

    const/16 v4, 0x1ec

    .line 438
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "while writing destination file: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 437
    invoke-direct {v3, p0, v4, v5, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method


# virtual methods
.method public run()V
    .locals 19

    .prologue
    .line 145
    const/16 v2, 0xa

    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V

    .line 147
    new-instance v16, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    move-object/from16 v0, v16

    invoke-direct {v0, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V

    .line 148
    .local v16, "state":Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
    const/4 v10, 0x0

    .line 149
    .local v10, "client":Landroid/net/http/AndroidHttpClient;
    const/16 v17, 0x0

    .line 150
    .local v17, "wakeLock":Landroid/os/PowerManager$WakeLock;
    const/16 v3, 0x1eb

    .line 153
    .local v3, "finalStatus":I
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    .line 154
    const-string v4, "power"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 153
    check-cast v14, Landroid/os/PowerManager;

    .line 155
    .local v14, "pm":Landroid/os/PowerManager;
    const/4 v2, 0x1

    .line 156
    const-string v4, "DownloadManager"

    .line 155
    invoke-virtual {v14, v2, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v17

    .line 157
    invoke-virtual/range {v17 .. v17}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 159
    sget-boolean v2, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v2, :cond_0

    .line 160
    const-string v2, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "initiating download for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v5, v5, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->userAgent()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mContext:Landroid/content/Context;

    invoke-static {v2, v4}, Landroid/net/http/AndroidHttpClient;->newInstance(Ljava/lang/String;Landroid/content/Context;)Landroid/net/http/AndroidHttpClient;

    move-result-object v10

    .line 165
    const/4 v13, 0x0

    .line 166
    .local v13, "finished":Z
    :goto_0
    if-eqz v13, :cond_4

    .line 181
    sget-boolean v2, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v2, :cond_1

    .line 182
    const-string v2, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "download completed for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-object v5, v5, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :cond_1
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->finalizeDestinationFile(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;)V
    :try_end_0
    .catch Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 185
    const/16 v3, 0xc8

    .line 198
    if-eqz v17, :cond_2

    .line 199
    invoke-virtual/range {v17 .. v17}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 200
    const/16 v17, 0x0

    .line 202
    :cond_2
    if-eqz v10, :cond_3

    .line 203
    invoke-virtual {v10}, Landroid/net/http/AndroidHttpClient;->close()V

    .line 204
    const/4 v10, 0x0

    .line 206
    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct {v0, v1, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->cleanupDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;I)V

    .line 207
    move-object/from16 v0, v16

    iget-boolean v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mCountRetry:Z

    .line 208
    move-object/from16 v0, v16

    iget v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    move-object/from16 v0, v16

    iget-boolean v6, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mGotData:Z

    move-object/from16 v0, v16

    iget-object v7, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 209
    move-object/from16 v0, v16

    iget-object v8, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mNewUri:Ljava/lang/String;

    move-object/from16 v0, v16

    iget-object v9, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    move-object/from16 v2, p0

    .line 207
    invoke-direct/range {v2 .. v9}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->notifyDownloadCompleted(IZIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    const/4 v4, 0x0

    iput-boolean v4, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHasActiveThread:Z

    .line 212
    .end local v13    # "finished":Z
    .end local v14    # "pm":Landroid/os/PowerManager;
    :goto_1
    return-void

    .line 167
    .restart local v13    # "finished":Z
    .restart local v14    # "pm":Landroid/os/PowerManager;
    :cond_4
    :try_start_1
    const-string v2, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Initiating request for download "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-wide v6, v5, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 167
    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    new-instance v15, Lorg/apache/http/client/methods/HttpGet;

    move-object/from16 v0, v16

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRequestUri:Ljava/lang/String;

    invoke-direct {v15, v2}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 171
    .local v15, "request":Lorg/apache/http/client/methods/HttpGet;
    :try_start_2
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct {v0, v1, v10, v15}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->executeDownload(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;Landroid/net/http/AndroidHttpClient;Lorg/apache/http/client/methods/HttpGet;)V
    :try_end_2
    .catch Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 172
    const/4 v13, 0x1

    .line 176
    :try_start_3
    invoke-virtual {v15}, Lorg/apache/http/client/methods/HttpGet;->abort()V
    :try_end_3
    .catch Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto/16 :goto_0

    .line 186
    .end local v13    # "finished":Z
    .end local v14    # "pm":Landroid/os/PowerManager;
    .end local v15    # "request":Lorg/apache/http/client/methods/HttpGet;
    :catch_0
    move-exception v11

    .line 188
    .local v11, "error":Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
    :try_start_4
    const-string v2, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Aborting request for download "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-wide v6, v5, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 189
    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v11}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 188
    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget v3, v11, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;->mFinalStatus:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 198
    if-eqz v17, :cond_5

    .line 199
    invoke-virtual/range {v17 .. v17}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 200
    const/16 v17, 0x0

    .line 202
    :cond_5
    if-eqz v10, :cond_6

    .line 203
    invoke-virtual {v10}, Landroid/net/http/AndroidHttpClient;->close()V

    .line 204
    const/4 v10, 0x0

    .line 206
    :cond_6
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct {v0, v1, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->cleanupDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;I)V

    .line 207
    move-object/from16 v0, v16

    iget-boolean v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mCountRetry:Z

    .line 208
    move-object/from16 v0, v16

    iget v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    move-object/from16 v0, v16

    iget-boolean v6, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mGotData:Z

    move-object/from16 v0, v16

    iget-object v7, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 209
    move-object/from16 v0, v16

    iget-object v8, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mNewUri:Ljava/lang/String;

    move-object/from16 v0, v16

    iget-object v9, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    move-object/from16 v2, p0

    .line 207
    invoke-direct/range {v2 .. v9}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->notifyDownloadCompleted(IZIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    const/4 v4, 0x0

    iput-boolean v4, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHasActiveThread:Z

    goto/16 :goto_1

    .line 173
    .end local v11    # "error":Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
    .restart local v13    # "finished":Z
    .restart local v14    # "pm":Landroid/os/PowerManager;
    .restart local v15    # "request":Lorg/apache/http/client/methods/HttpGet;
    :catch_1
    move-exception v2

    .line 176
    :try_start_5
    invoke-virtual {v15}, Lorg/apache/http/client/methods/HttpGet;->abort()V

    .line 177
    const/4 v15, 0x0

    goto/16 :goto_0

    .line 175
    :catchall_0
    move-exception v2

    .line 176
    invoke-virtual {v15}, Lorg/apache/http/client/methods/HttpGet;->abort()V

    .line 177
    const/4 v15, 0x0

    .line 178
    throw v2
    :try_end_5
    .catch Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 192
    .end local v13    # "finished":Z
    .end local v14    # "pm":Landroid/os/PowerManager;
    .end local v15    # "request":Lorg/apache/http/client/methods/HttpGet;
    :catch_2
    move-exception v12

    .line 194
    .local v12, "ex":Ljava/lang/Throwable;
    :try_start_6
    const-string v2, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Exception for id "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    iget-wide v6, v5, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 195
    const/16 v3, 0x1eb

    .line 198
    if-eqz v17, :cond_7

    .line 199
    invoke-virtual/range {v17 .. v17}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 200
    const/16 v17, 0x0

    .line 202
    :cond_7
    if-eqz v10, :cond_8

    .line 203
    invoke-virtual {v10}, Landroid/net/http/AndroidHttpClient;->close()V

    .line 204
    const/4 v10, 0x0

    .line 206
    :cond_8
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct {v0, v1, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->cleanupDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;I)V

    .line 207
    move-object/from16 v0, v16

    iget-boolean v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mCountRetry:Z

    .line 208
    move-object/from16 v0, v16

    iget v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    move-object/from16 v0, v16

    iget-boolean v6, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mGotData:Z

    move-object/from16 v0, v16

    iget-object v7, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 209
    move-object/from16 v0, v16

    iget-object v8, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mNewUri:Ljava/lang/String;

    move-object/from16 v0, v16

    iget-object v9, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    move-object/from16 v2, p0

    .line 207
    invoke-direct/range {v2 .. v9}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->notifyDownloadCompleted(IZIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    const/4 v4, 0x0

    iput-boolean v4, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHasActiveThread:Z

    goto/16 :goto_1

    .line 197
    .end local v12    # "ex":Ljava/lang/Throwable;
    :catchall_1
    move-exception v2

    move-object/from16 v18, v2

    .line 198
    if-eqz v17, :cond_9

    .line 199
    invoke-virtual/range {v17 .. v17}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 200
    const/16 v17, 0x0

    .line 202
    :cond_9
    if-eqz v10, :cond_a

    .line 203
    invoke-virtual {v10}, Landroid/net/http/AndroidHttpClient;->close()V

    .line 204
    const/4 v10, 0x0

    .line 206
    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct {v0, v1, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->cleanupDestination(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;I)V

    .line 207
    move-object/from16 v0, v16

    iget-boolean v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mCountRetry:Z

    .line 208
    move-object/from16 v0, v16

    iget v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    move-object/from16 v0, v16

    iget-boolean v6, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mGotData:Z

    move-object/from16 v0, v16

    iget-object v7, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 209
    move-object/from16 v0, v16

    iget-object v8, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mNewUri:Ljava/lang/String;

    move-object/from16 v0, v16

    iget-object v9, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    move-object/from16 v2, p0

    .line 207
    invoke-direct/range {v2 .. v9}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->notifyDownloadCompleted(IZIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->mInfo:Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    const/4 v4, 0x0

    iput-boolean v4, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHasActiveThread:Z

    .line 211
    throw v18
.end method
