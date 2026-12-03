.class public Lcom/swd3emozillaonline/providers/DownloadManager$Request;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/DownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Request"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field public static final NETWORK_MOBILE:I = 0x1

.field public static final NETWORK_WIFI:I = 0x2


# instance fields
.field private mAllowedNetworkTypes:I

.field private mDescription:Ljava/lang/CharSequence;

.field private mDestinationUri:Landroid/net/Uri;

.field private mIsVisibleInDownloadsUi:Z

.field private mMimeType:Ljava/lang/String;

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

.field private mRoamingAllowed:Z

.field private mShowNotification:Z

.field private mTitle:Ljava/lang/CharSequence;

.field private mUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 311
    const-class v0, Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->$assertionsDisabled:Z

    .line 322
    return-void

    .line 311
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Landroid/net/Uri;)V
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    const/4 v2, 0x1

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 326
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mRequestHeaders:Ljava/util/List;

    .line 329
    iput-boolean v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mShowNotification:Z

    .line 331
    iput-boolean v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mRoamingAllowed:Z

    .line 332
    const/4 v1, -0x1

    iput v1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mAllowedNetworkTypes:I

    .line 334
    iput-boolean v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mIsVisibleInDownloadsUi:Z

    .line 341
    if-nez p1, :cond_0

    .line 342
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 344
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 345
    .local v0, "scheme":Ljava/lang/String;
    if-eqz v0, :cond_1

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 346
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 347
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Can only download HTTP URIs: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 346
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 349
    :cond_2
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mUri:Landroid/net/Uri;

    .line 350
    return-void
.end method

.method private encodeHttpHeaders(Landroid/content/ContentValues;)V
    .locals 6
    .param p1, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 587
    const/4 v2, 0x0

    .line 588
    .local v2, "index":I
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mRequestHeaders:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 594
    return-void

    .line 588
    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 589
    .local v0, "header":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v5, Ljava/lang/StringBuilder;

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ": "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 590
    .local v1, "headerString":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "http_header_"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private putIfNonNull(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .param p1, "contentValues"    # Landroid/content/ContentValues;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/Object;

    .prologue
    .line 598
    if-eqz p3, :cond_0

    .line 599
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    :cond_0
    return-void
.end method

.method private setDestinationFromBase(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .param p1, "base"    # Ljava/io/File;
    .param p2, "subPath"    # Ljava/lang/String;

    .prologue
    .line 414
    if-nez p2, :cond_0

    .line 415
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "subPath cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 417
    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mDestinationUri:Landroid/net/Uri;

    .line 418
    return-void
.end method


# virtual methods
.method public addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 2
    .param p1, "header"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 434
    if-nez p1, :cond_0

    .line 435
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "header cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 437
    :cond_0
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 438
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "header may not contain \':\'"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 440
    :cond_1
    if-nez p2, :cond_2

    .line 441
    const-string p2, ""

    .line 443
    :cond_2
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mRequestHeaders:Ljava/util/List;

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 444
    return-object p0
.end method

.method public setAllowedNetworkTypes(I)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "flags"    # I

    .prologue
    .line 513
    iput p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mAllowedNetworkTypes:I

    .line 514
    return-object p0
.end method

.method public setAllowedOverRoaming(Z)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "allowed"    # Z

    .prologue
    .line 526
    iput-boolean p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mRoamingAllowed:Z

    .line 527
    return-object p0
.end method

.method public setDescription(Ljava/lang/CharSequence;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "description"    # Ljava/lang/CharSequence;

    .prologue
    .line 466
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mDescription:Ljava/lang/CharSequence;

    .line 467
    return-object p0
.end method

.method public setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "dirType"    # Ljava/lang/String;
    .param p3, "subPath"    # Ljava/lang/String;

    .prologue
    .line 386
    invoke-virtual {p1, p2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->setDestinationFromBase(Ljava/io/File;Ljava/lang/String;)V

    .line 388
    return-object p0
.end method

.method public setDestinationInExternalPublicDir(Ljava/lang/String;Ljava/lang/String;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 1
    .param p1, "dirType"    # Ljava/lang/String;
    .param p2, "subPath"    # Ljava/lang/String;

    .prologue
    .line 407
    .line 408
    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 407
    invoke-direct {p0, v0, p2}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->setDestinationFromBase(Ljava/io/File;Ljava/lang/String;)V

    .line 410
    return-object p0
.end method

.method public setDestinationUri(Landroid/net/Uri;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 363
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mDestinationUri:Landroid/net/Uri;

    .line 364
    return-object p0
.end method

.method public setMimeType(Ljava/lang/String;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 480
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mMimeType:Ljava/lang/String;

    .line 481
    return-object p0
.end method

.method public setShowRunningNotification(Z)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "show"    # Z

    .prologue
    .line 500
    iput-boolean p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mShowNotification:Z

    .line 501
    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 455
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mTitle:Ljava/lang/CharSequence;

    .line 456
    return-object p0
.end method

.method public setVisibleInDownloadsUi(Z)Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    .locals 0
    .param p1, "isVisible"    # Z

    .prologue
    .line 539
    iput-boolean p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mIsVisibleInDownloadsUi:Z

    .line 540
    return-object p0
.end method

.method toContentValues(Ljava/lang/String;)Landroid/content/ContentValues;
    .locals 5
    .param p1, "packageName"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 547
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 548
    .local v0, "values":Landroid/content/ContentValues;
    sget-boolean v2, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mUri:Landroid/net/Uri;

    if-nez v2, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 549
    :cond_0
    const-string v2, "uri"

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mUri:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    const-string v2, "is_public_api"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 551
    const-string v2, "notificationpackage"

    invoke-virtual {v0, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mDestinationUri:Landroid/net/Uri;

    if-eqz v2, :cond_2

    .line 554
    const-string v2, "destination"

    .line 555
    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 554
    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 556
    const-string v2, "hint"

    .line 557
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mDestinationUri:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 556
    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    :goto_0
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mRequestHeaders:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 564
    invoke-direct {p0, v0}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->encodeHttpHeaders(Landroid/content/ContentValues;)V

    .line 567
    :cond_1
    const-string v2, "title"

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mTitle:Ljava/lang/CharSequence;

    invoke-direct {p0, v0, v2, v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->putIfNonNull(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Object;)V

    .line 568
    const-string v2, "description"

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mDescription:Ljava/lang/CharSequence;

    invoke-direct {p0, v0, v2, v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->putIfNonNull(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Object;)V

    .line 569
    const-string v2, "mimetype"

    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mMimeType:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->putIfNonNull(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Object;)V

    .line 571
    const-string v2, "visibility"

    .line 572
    iget-boolean v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mShowNotification:Z

    if-eqz v3, :cond_3

    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 571
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 575
    const-string v1, "allowed_network_types"

    .line 576
    iget v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mAllowedNetworkTypes:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 575
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 577
    const-string v1, "allow_roaming"

    iget-boolean v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mRoamingAllowed:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 578
    const-string v1, "is_visible_in_downloads_ui"

    .line 579
    iget-boolean v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->mIsVisibleInDownloadsUi:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 578
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 581
    const-string v1, "no_integrity"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 583
    return-object v0

    .line 559
    :cond_2
    const-string v2, "destination"

    .line 560
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 559
    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 573
    :cond_3
    const/4 v1, 0x2

    goto :goto_1
.end method
