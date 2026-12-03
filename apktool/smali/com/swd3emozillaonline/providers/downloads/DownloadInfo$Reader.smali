.class public Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;
.super Ljava/lang/Object;
.source "DownloadInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Reader"
.end annotation


# instance fields
.field private mCursor:Landroid/database/Cursor;

.field private mNewChars:Landroid/database/CharArrayBuffer;

.field private mOldChars:Landroid/database/CharArrayBuffer;

.field private mResolver:Landroid/content/ContentResolver;


# direct methods
.method public constructor <init>(Landroid/content/ContentResolver;Landroid/database/Cursor;)V
    .locals 0
    .param p1, "resolver"    # Landroid/content/ContentResolver;
    .param p2, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mResolver:Landroid/content/ContentResolver;

    .line 50
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    .line 51
    return-void
.end method

.method private addHeader(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "info"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .param p2, "header"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;

    .prologue
    .line 123
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->access$1(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)Ljava/util/List;

    move-result-object v0

    invoke-static {p2, p3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    return-void
.end method

.method private getInt(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 2
    .param p1, "column"    # Ljava/lang/String;

    .prologue
    .line 158
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private getLong(Ljava/lang/String;)Ljava/lang/Long;
    .locals 2
    .param p1, "column"    # Ljava/lang/String;

    .prologue
    .line 162
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method private getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "old"    # Ljava/lang/String;
    .param p2, "column"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 131
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    invoke-interface {v5, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 132
    .local v1, "index":I
    if-nez p1, :cond_1

    .line 133
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    invoke-interface {v5, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 154
    .end local p1    # "old":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object p1

    .line 135
    .restart local p1    # "old":Ljava/lang/String;
    :cond_1
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mNewChars:Landroid/database/CharArrayBuffer;

    if-nez v5, :cond_2

    .line 136
    new-instance v5, Landroid/database/CharArrayBuffer;

    const/16 v6, 0x80

    invoke-direct {v5, v6}, Landroid/database/CharArrayBuffer;-><init>(I)V

    iput-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mNewChars:Landroid/database/CharArrayBuffer;

    .line 138
    :cond_2
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mCursor:Landroid/database/Cursor;

    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mNewChars:Landroid/database/CharArrayBuffer;

    invoke-interface {v5, v1, v6}, Landroid/database/Cursor;->copyStringToBuffer(ILandroid/database/CharArrayBuffer;)V

    .line 139
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mNewChars:Landroid/database/CharArrayBuffer;

    iget v2, v5, Landroid/database/CharArrayBuffer;->sizeCopied:I

    .line 140
    .local v2, "length":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-eq v2, v5, :cond_3

    .line 141
    new-instance p1, Ljava/lang/String;

    .end local p1    # "old":Ljava/lang/String;
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mNewChars:Landroid/database/CharArrayBuffer;

    iget-object v5, v5, Landroid/database/CharArrayBuffer;->data:[C

    invoke-direct {p1, v5, v7, v2}, Ljava/lang/String;-><init>([CII)V

    goto :goto_0

    .line 143
    .restart local p1    # "old":Ljava/lang/String;
    :cond_3
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mOldChars:Landroid/database/CharArrayBuffer;

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mOldChars:Landroid/database/CharArrayBuffer;

    iget v5, v5, Landroid/database/CharArrayBuffer;->sizeCopied:I

    if-ge v5, v2, :cond_5

    .line 144
    :cond_4
    new-instance v5, Landroid/database/CharArrayBuffer;

    invoke-direct {v5, v2}, Landroid/database/CharArrayBuffer;-><init>(I)V

    iput-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mOldChars:Landroid/database/CharArrayBuffer;

    .line 146
    :cond_5
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mOldChars:Landroid/database/CharArrayBuffer;

    iget-object v4, v5, Landroid/database/CharArrayBuffer;->data:[C

    .line 147
    .local v4, "oldArray":[C
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mNewChars:Landroid/database/CharArrayBuffer;

    iget-object v3, v5, Landroid/database/CharArrayBuffer;->data:[C

    .line 148
    .local v3, "newArray":[C
    invoke-virtual {p1, v7, v2, v4, v7}, Ljava/lang/String;->getChars(II[CI)V

    .line 149
    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_1
    if-ltz v0, :cond_0

    .line 150
    aget-char v5, v4, v0

    aget-char v6, v3, v0

    if-eq v5, v6, :cond_6

    .line 151
    new-instance p1, Ljava/lang/String;

    .end local p1    # "old":Ljava/lang/String;
    invoke-direct {p1, v3, v7, v2}, Ljava/lang/String;-><init>([CII)V

    goto :goto_0

    .line 149
    .restart local p1    # "old":Ljava/lang/String;
    :cond_6
    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method

.method private readRequestHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V
    .locals 9
    .param p1, "info"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .prologue
    const/4 v2, 0x0

    .line 98
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->access$1(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 100
    invoke-virtual {p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->getAllDownloadsUri()Landroid/net/Uri;

    move-result-object v0

    const-string v3, "headers"

    .line 99
    invoke-static {v0, v3}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 101
    .local v1, "headerUri":Landroid/net/Uri;
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->mResolver:Landroid/content/ContentResolver;

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 104
    .local v6, "cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "header"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 106
    .local v7, "headerIndex":I
    const-string v0, "value"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 107
    .local v8, "valueIndex":I
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-eqz v0, :cond_2

    .line 111
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 114
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCookies:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 115
    const-string v0, "Cookie"

    iget-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCookies:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->addHeader(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    :cond_0
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mReferer:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 118
    const-string v0, "Referer"

    iget-object v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mReferer:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->addHeader(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    :cond_1
    return-void

    .line 108
    :cond_2
    :try_start_1
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v0, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->addHeader(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 110
    .end local v7    # "headerIndex":I
    .end local v8    # "valueIndex":I
    :catchall_0
    move-exception v0

    .line 111
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 112
    throw v0
.end method


# virtual methods
.method public newDownloadInfo(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemFacade"    # Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .prologue
    .line 54
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;-><init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V

    .line 55
    .local v0, "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->updateFromDatabase(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V

    .line 56
    invoke-direct {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->readRequestHeaders(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V

    .line 57
    return-object v0
.end method

.method public updateFromDatabase(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V
    .locals 6
    .param p1, "info"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 61
    const-string v1, "_id"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    .line 62
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    const-string v4, "uri"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    .line 63
    const-string v1, "no_integrity"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_0

    move v1, v2

    :goto_0
    iput-boolean v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNoIntegrity:Z

    .line 64
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHint:Ljava/lang/String;

    const-string v4, "hint"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mHint:Ljava/lang/String;

    .line 65
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFileName:Ljava/lang/String;

    const-string v4, "_data"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFileName:Ljava/lang/String;

    .line 66
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mMimeType:Ljava/lang/String;

    const-string v4, "mimetype"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mMimeType:Ljava/lang/String;

    .line 67
    const-string v1, "destination"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDestination:I

    .line 68
    const-string v1, "visibility"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mVisibility:I

    .line 69
    const-string v1, "status"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    .line 70
    const-string v1, "numfailed"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mNumFailed:I

    .line 71
    const-string v1, "method"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 72
    .local v0, "retryRedirect":I
    const v1, 0xfffffff

    and-int/2addr v1, v0

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mRetryAfter:I

    .line 73
    const-string v1, "lastmod"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mLastMod:J

    .line 74
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mPackage:Ljava/lang/String;

    const-string v4, "notificationpackage"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mPackage:Ljava/lang/String;

    .line 75
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mClass:Ljava/lang/String;

    const-string v4, "notificationclass"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mClass:Ljava/lang/String;

    .line 76
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mExtras:Ljava/lang/String;

    const-string v4, "notificationextras"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mExtras:Ljava/lang/String;

    .line 77
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCookies:Ljava/lang/String;

    const-string v4, "cookiedata"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCookies:Ljava/lang/String;

    .line 78
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUserAgent:Ljava/lang/String;

    const-string v4, "useragent"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUserAgent:Ljava/lang/String;

    .line 79
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mReferer:Ljava/lang/String;

    const-string v4, "referer"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mReferer:Ljava/lang/String;

    .line 80
    const-string v1, "total_bytes"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    .line 81
    const-string v1, "current_bytes"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCurrentBytes:J

    .line 82
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mETag:Ljava/lang/String;

    const-string v4, "etag"

    invoke-direct {p0, v1, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mETag:Ljava/lang/String;

    .line 83
    const-string v1, "deleted"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_1

    move v1, v2

    :goto_1
    iput-boolean v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDeleted:Z

    .line 84
    const-string v1, "is_public_api"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    :goto_2
    iput-boolean v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mIsPublicApi:Z

    .line 85
    const-string v1, "allowed_network_types"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mAllowedNetworkTypes:I

    .line 86
    const-string v1, "allow_roaming"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_3

    :goto_3
    iput-boolean v2, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mAllowRoaming:Z

    .line 87
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTitle:Ljava/lang/String;

    const-string v2, "title"

    invoke-direct {p0, v1, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTitle:Ljava/lang/String;

    .line 88
    iget-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDescription:Ljava/lang/String;

    const-string v2, "description"

    invoke-direct {p0, v1, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDescription:Ljava/lang/String;

    .line 90
    const-string v1, "bypass_recommended_size_limit"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 89
    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mBypassRecommendedSizeLimit:I

    .line 92
    monitor-enter p0

    .line 93
    :try_start_0
    const-string v1, "control"

    invoke-direct {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mControl:I

    .line 92
    monitor-exit p0

    .line 95
    return-void

    .end local v0    # "retryRedirect":I
    :cond_0
    move v1, v3

    .line 63
    goto/16 :goto_0

    .restart local v0    # "retryRedirect":I
    :cond_1
    move v1, v3

    .line 83
    goto :goto_1

    :cond_2
    move v1, v3

    .line 84
    goto :goto_2

    :cond_3
    move v2, v3

    .line 86
    goto :goto_3

    .line 92
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
