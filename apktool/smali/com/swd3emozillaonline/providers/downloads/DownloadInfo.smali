.class public Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
.super Ljava/lang/Object;
.source "DownloadInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;
    }
.end annotation


# static fields
.field public static final EXTRA_IS_WIFI_REQUIRED:Ljava/lang/String; = "isWifiRequired"

.field public static final NETWORK_CANNOT_USE_ROAMING:I = 0x5

.field public static final NETWORK_NO_CONNECTION:I = 0x2

.field public static final NETWORK_OK:I = 0x1

.field public static final NETWORK_RECOMMENDED_UNUSABLE_DUE_TO_SIZE:I = 0x4

.field public static final NETWORK_TYPE_DISALLOWED_BY_REQUESTOR:I = 0x6

.field public static final NETWORK_UNUSABLE_DUE_TO_SIZE:I = 0x3


# instance fields
.field public mAllowRoaming:Z

.field public mAllowedNetworkTypes:I

.field public mBypassRecommendedSizeLimit:I

.field public mClass:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field public mControl:I

.field public mCookies:Ljava/lang/String;

.field public mCurrentBytes:J

.field public mDeleted:Z

.field public mDescription:Ljava/lang/String;

.field public mDestination:I

.field public mETag:Ljava/lang/String;

.field public mExtras:Ljava/lang/String;

.field public mFileName:Ljava/lang/String;

.field public mFuzz:I

.field public volatile mHasActiveThread:Z

.field public mHint:Ljava/lang/String;

.field public mId:J

.field public mIsPublicApi:Z

.field public mLastMod:J

.field public mMimeType:Ljava/lang/String;

.field public mNoIntegrity:Z

.field public mNumFailed:I

.field public mPackage:Ljava/lang/String;

.field public mReferer:Ljava/lang/String;

.field private mRequestHeaders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public mRetryAfter:I

.field public mStatus:I

.field private mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

.field public mTitle:Ljava/lang/String;

.field public mTotalBytes:J

.field public mUri:Ljava/lang/String;

.field public mUserAgent:Ljava/lang/String;

.field public mVisibility:I


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemFacade"    # Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .prologue
    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mRequestHeaders:Ljava/util/List;

    .line 246
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mContext:Landroid/content/Context;

    .line 247
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .line 248
    sget-object v0, Lcom/swd3emozillaonline/providers/downloads/Helpers;->sRandom:Ljava/util/Random;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFuzz:I

    .line 249
    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V
    .locals 0

    .prologue
    .line 245
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;-><init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)V

    return-void
.end method

.method static synthetic access$1(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)Ljava/util/List;
    .locals 1

    .prologue
    .line 241
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mRequestHeaders:Ljava/util/List;

    return-object v0
.end method

.method private checkIsNetworkTypeAllowed(I)I
    .locals 2
    .param p1, "networkType"    # I

    .prologue
    .line 397
    iget-boolean v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mIsPublicApi:Z

    if-eqz v1, :cond_0

    .line 398
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->translateNetworkTypeToApiFlag(I)I

    move-result v0

    .line 399
    .local v0, "flag":I
    iget v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mAllowedNetworkTypes:I

    and-int/2addr v1, v0

    if-nez v1, :cond_0

    .line 400
    const/4 v1, 0x6

    .line 403
    .end local v0    # "flag":I
    :goto_0
    return v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->checkSizeAllowedForNetwork(I)I

    move-result v1

    goto :goto_0
.end method

.method private checkSizeAllowedForNetwork(I)I
    .locals 8
    .param p1, "networkType"    # I

    .prologue
    const/4 v2, 0x1

    .line 428
    iget-wide v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-gtz v3, :cond_1

    .line 445
    :cond_0
    :goto_0
    return v2

    .line 431
    :cond_1
    if-eq p1, v2, :cond_0

    .line 434
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v3}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->getMaxBytesOverMobile()Ljava/lang/Long;

    move-result-object v0

    .line 435
    .local v0, "maxBytesOverMobile":Ljava/lang/Long;
    if-eqz v0, :cond_2

    iget-wide v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-lez v3, :cond_2

    .line 436
    const/4 v2, 0x3

    goto :goto_0

    .line 438
    :cond_2
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mBypassRecommendedSizeLimit:I

    if-nez v3, :cond_0

    .line 439
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v3}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->getRecommendedMaxBytesOverMobile()Ljava/lang/Long;

    move-result-object v1

    .line 440
    .local v1, "recommendedMaxBytesOverMobile":Ljava/lang/Long;
    if-eqz v1, :cond_0

    .line 441
    iget-wide v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-lez v3, :cond_0

    .line 442
    const/4 v2, 0x4

    goto :goto_0
.end method

.method private isReadyToStart(J)Z
    .locals 5
    .param p1, "now"    # J

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 302
    iget-boolean v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHasActiveThread:Z

    if-eqz v2, :cond_1

    .line 325
    :cond_0
    :goto_0
    return v0

    .line 306
    :cond_1
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mControl:I

    if-eq v2, v1, :cond_0

    .line 310
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    move v0, v1

    .line 315
    goto :goto_0

    .line 319
    :sswitch_1
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->checkCanUseNetwork()I

    move-result v2

    if-ne v2, v1, :cond_0

    move v0, v1

    goto :goto_0

    .line 323
    :sswitch_2
    invoke-virtual {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->restartTime(J)J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-gtz v2, :cond_0

    move v0, v1

    goto :goto_0

    .line 310
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0xbe -> :sswitch_0
        0xc0 -> :sswitch_0
        0xc2 -> :sswitch_2
        0xc3 -> :sswitch_1
        0xc4 -> :sswitch_1
    .end sparse-switch
.end method

.method private isRoamingAllowed()Z
    .locals 1

    .prologue
    .line 358
    iget-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mIsPublicApi:Z

    if-eqz v0, :cond_0

    .line 359
    iget-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mAllowRoaming:Z

    .line 361
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private translateNetworkTypeToApiFlag(I)I
    .locals 1
    .param p1, "networkType"    # I

    .prologue
    .line 411
    packed-switch p1, :pswitch_data_0

    .line 419
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 413
    :pswitch_0
    const/4 v0, 0x1

    goto :goto_0

    .line 416
    :pswitch_1
    const/4 v0, 0x2

    goto :goto_0

    .line 411
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public checkCanUseNetwork()I
    .locals 2

    .prologue
    .line 347
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v1}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->getActiveNetworkType()Ljava/lang/Integer;

    move-result-object v0

    .line 348
    .local v0, "networkType":Ljava/lang/Integer;
    if-nez v0, :cond_0

    .line 349
    const/4 v1, 0x2

    .line 354
    :goto_0
    return v1

    .line 351
    :cond_0
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->isRoamingAllowed()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v1}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->isNetworkRoaming()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 352
    const/4 v1, 0x5

    goto :goto_0

    .line 354
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->checkIsNetworkTypeAllowed(I)I

    move-result v1

    goto :goto_0
.end method

.method public getAllDownloadsUri()Landroid/net/Uri;
    .locals 4

    .prologue
    .line 476
    sget-object v0, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getHeaders()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection",
            "<",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 252
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mRequestHeaders:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getLogMessageForNetworkError(I)Ljava/lang/String;
    .locals 1
    .param p1, "networkError"    # I

    .prologue
    .line 370
    packed-switch p1, :pswitch_data_0

    .line 387
    const-string v0, "unknown error with network connectivity"

    :goto_0
    return-object v0

    .line 372
    :pswitch_0
    const-string v0, "download size exceeds recommended limit for mobile network"

    goto :goto_0

    .line 375
    :pswitch_1
    const-string v0, "download size exceeds limit for mobile network"

    goto :goto_0

    .line 378
    :pswitch_2
    const-string v0, "no network connection available"

    goto :goto_0

    .line 381
    :pswitch_3
    const-string v0, "download cannot use the current network connection because it is roaming"

    goto :goto_0

    .line 384
    :pswitch_4
    const-string v0, "download was requested to not use the current network type"

    goto :goto_0

    .line 370
    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public getMyDownloadsUri()Landroid/net/Uri;
    .locals 4

    .prologue
    .line 472
    sget-object v0, Lcom/swd3emozillaonline/providers/downloads/Downloads;->CONTENT_URI:Landroid/net/Uri;

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public hasCompletionNotification()Z
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 333
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    invoke-static {v2}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusCompleted(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 339
    :cond_0
    :goto_0
    return v0

    .line 336
    :cond_1
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mVisibility:I

    if-ne v2, v1, :cond_0

    move v0, v1

    .line 337
    goto :goto_0
.end method

.method public logVerboseInfo()V
    .locals 4

    .prologue
    .line 481
    const-string v0, "DownloadManager"

    const-string v1, "Service adding new entry"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ID      : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "URI     : "

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v0, "yes"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NO_INTEG: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNoIntegrity:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HINT    : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHint:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FILENAME: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MIMETYPE: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mMimeType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DESTINAT: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDestination:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VISIBILI: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mVisibility:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CONTROL : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mControl:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "STATUS  : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FAILED_C: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNumFailed:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RETRY_AF: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mRetryAfter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "LAST_MOD: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mLastMod:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PACKAGE : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CLASS   : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mClass:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "COOKIES : "

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCookies:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v0, "yes"

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AGENT   : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUserAgent:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "REFERER : "

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mReferer:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v0, "yes"

    :goto_2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TOTAL   : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CURRENT : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCurrentBytes:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ETAG    : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mETag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DELETED : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDeleted:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    return-void

    .line 483
    :cond_0
    const-string v0, "no"

    goto/16 :goto_0

    .line 497
    :cond_1
    const-string v0, "no"

    goto/16 :goto_1

    .line 499
    :cond_2
    const-string v0, "no"

    goto :goto_2
.end method

.method nextAction(J)J
    .locals 7
    .param p1, "now"    # J

    .prologue
    const-wide/16 v2, 0x0

    .line 514
    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusCompleted(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 515
    const-wide/16 v2, -0x1

    .line 524
    :cond_0
    :goto_0
    return-wide v2

    .line 517
    :cond_1
    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    const/16 v5, 0xc2

    if-ne v4, v5, :cond_0

    .line 520
    invoke-virtual {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->restartTime(J)J

    move-result-wide v0

    .line 521
    .local v0, "when":J
    cmp-long v4, v0, p1

    if-lez v4, :cond_0

    .line 524
    sub-long v2, v0, p1

    goto :goto_0
.end method

.method notifyPauseDueToSize(Z)V
    .locals 3
    .param p1, "isWifiRequired"    # Z

    .prologue
    .line 528
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 529
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 530
    const-class v1, Lcom/swd3emozillaonline/providers/downloads/SizeLimitActivity;

    invoke-virtual {v1}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v1

    .line 531
    const-class v2, Lcom/swd3emozillaonline/providers/downloads/SizeLimitActivity;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 530
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 532
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 533
    const-string v1, "isWifiRequired"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 534
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 535
    return-void
.end method

.method public restartTime(J)J
    .locals 5
    .param p1, "now"    # J

    .prologue
    .line 286
    iget v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNumFailed:I

    if-nez v0, :cond_0

    .line 292
    .end local p1    # "now":J
    :goto_0
    return-wide p1

    .line 289
    .restart local p1    # "now":J
    :cond_0
    iget v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mRetryAfter:I

    if-lez v0, :cond_1

    .line 290
    iget-wide v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mLastMod:J

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mRetryAfter:I

    int-to-long v2, v2

    add-long p1, v0, v2

    goto :goto_0

    .line 292
    :cond_1
    iget-wide v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mLastMod:J

    .line 294
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFuzz:I

    add-int/lit16 v2, v2, 0x3e8

    .line 293
    mul-int/lit8 v2, v2, 0x1e

    .line 294
    const/4 v3, 0x1

    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNumFailed:I

    add-int/lit8 v4, v4, -0x1

    shl-int/2addr v3, v4

    .line 293
    mul-int/2addr v2, v3

    int-to-long v2, v2

    .line 292
    add-long p1, v0, v2

    goto :goto_0
.end method

.method public sendIntentIfRequested()V
    .locals 4

    .prologue
    .line 256
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mPackage:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 280
    :cond_0
    :goto_0
    return-void

    .line 261
    :cond_1
    iget-boolean v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mIsPublicApi:Z

    if-eqz v1, :cond_2

    .line 262
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 263
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 264
    const-string v1, "extra_download_id"

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 279
    :goto_1
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v1, v0}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 266
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_2
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mClass:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 269
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DOWNLOAD_COMPLETED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 270
    .restart local v0    # "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mPackage:Ljava/lang/String;

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mClass:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 271
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mExtras:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 272
    const-string v1, "notificationextras"

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mExtras:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 277
    :cond_3
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getMyDownloadsUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    goto :goto_1
.end method

.method startIfReady(J)V
    .locals 9
    .param p1, "now"    # J

    .prologue
    const/4 v7, 0x0

    const/16 v6, 0xc0

    .line 449
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->isReadyToStart(J)Z

    move-result v2

    if-nez v2, :cond_0

    .line 469
    :goto_0
    return-void

    .line 453
    :cond_0
    sget-boolean v2, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v2, :cond_1

    .line 454
    const-string v2, "DownloadManager"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Service spawning thread to handle download "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    :cond_1
    iget-boolean v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHasActiveThread:Z

    if-eqz v2, :cond_2

    .line 457
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Multiple threads on same download"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 459
    :cond_2
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    if-eq v2, v6, :cond_3

    .line 460
    iput v6, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    .line 461
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 462
    .local v1, "values":Landroid/content/ContentValues;
    const-string v2, "status"

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 463
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3, v1, v7, v7}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 466
    .end local v1    # "values":Landroid/content/ContentValues;
    :cond_3
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-direct {v0, v2, v3, p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;-><init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V

    .line 467
    .local v0, "downloader":Lcom/swd3emozillaonline/providers/downloads/DownloadThread;
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHasActiveThread:Z

    .line 468
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v2, v0}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->startThread(Ljava/lang/Thread;)V

    goto :goto_0
.end method
