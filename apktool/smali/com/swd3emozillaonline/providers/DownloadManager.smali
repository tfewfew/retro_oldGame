.class public Lcom/swd3emozillaonline/providers/DownloadManager;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/DownloadManager$CursorTranslator;,
        Lcom/swd3emozillaonline/providers/DownloadManager$Query;,
        Lcom/swd3emozillaonline/providers/DownloadManager$Request;
    }
.end annotation


# static fields
.field public static final ACTION_DOWNLOAD_COMPLETE:Ljava/lang/String; = "android.intent.action.DOWNLOAD_COMPLETE"

.field public static final ACTION_NOTIFICATION_CLICKED:Ljava/lang/String; = "android.intent.action.DOWNLOAD_NOTIFICATION_CLICKED"

.field public static final ACTION_VIEW_DOWNLOADS:Ljava/lang/String; = "android.intent.action.VIEW_DOWNLOADS"

.field private static final COLUMNS:[Ljava/lang/String;

.field public static final COLUMN_BYTES_DOWNLOADED_SO_FAR:Ljava/lang/String; = "bytes_so_far"

.field public static final COLUMN_DESCRIPTION:Ljava/lang/String; = "description"

.field public static final COLUMN_ID:Ljava/lang/String; = "_id"

.field public static final COLUMN_LAST_MODIFIED_TIMESTAMP:Ljava/lang/String; = "last_modified_timestamp"

.field public static final COLUMN_LOCAL_URI:Ljava/lang/String; = "local_uri"

.field public static final COLUMN_MEDIA_TYPE:Ljava/lang/String; = "media_type"

.field public static final COLUMN_REASON:Ljava/lang/String; = "reason"

.field public static final COLUMN_STATUS:Ljava/lang/String; = "status"

.field public static final COLUMN_TITLE:Ljava/lang/String; = "title"

.field public static final COLUMN_TOTAL_SIZE_BYTES:Ljava/lang/String; = "total_size"

.field public static final COLUMN_URI:Ljava/lang/String; = "uri"

.field public static final ERROR_CANNOT_RESUME:I = 0x3f0

.field public static final ERROR_DEVICE_NOT_FOUND:I = 0x3ef

.field public static final ERROR_FILE_ALREADY_EXISTS:I = 0x3f1

.field public static final ERROR_FILE_ERROR:I = 0x3e9

.field public static final ERROR_HTTP_DATA_ERROR:I = 0x3ec

.field public static final ERROR_INSUFFICIENT_SPACE:I = 0x3ee

.field public static final ERROR_TOO_MANY_REDIRECTS:I = 0x3ed

.field public static final ERROR_UNHANDLED_HTTP_CODE:I = 0x3ea

.field public static final ERROR_UNKNOWN:I = 0x3e8

.field public static final EXTRA_DOWNLOAD_ID:Ljava/lang/String; = "extra_download_id"

.field private static final LONG_COLUMNS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final PAUSED_QUEUED_FOR_WIFI:I = 0x3

.field public static final PAUSED_UNKNOWN:I = 0x4

.field public static final PAUSED_WAITING_FOR_NETWORK:I = 0x2

.field public static final PAUSED_WAITING_TO_RETRY:I = 0x1

.field public static final STATUS_FAILED:I = 0x10

.field public static final STATUS_PAUSED:I = 0x4

.field public static final STATUS_PENDING:I = 0x1

.field public static final STATUS_RUNNING:I = 0x2

.field public static final STATUS_SUCCESSFUL:I = 0x8

.field private static final TAG:Ljava/lang/String; = "DownloadManager"

.field private static final UNDERLYING_COLUMNS:[Ljava/lang/String;


# instance fields
.field private mBaseUri:Landroid/net/Uri;

.field private mPackageName:Ljava/lang/String;

.field private mResolver:Landroid/content/ContentResolver;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 282
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    .line 283
    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "description"

    aput-object v1, v0, v5

    const-string v1, "uri"

    aput-object v1, v0, v6

    const-string v1, "media_type"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    .line 284
    const-string v2, "total_size"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "local_uri"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "status"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 285
    const-string v2, "reason"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "bytes_so_far"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 286
    const-string v2, "last_modified_timestamp"

    aput-object v2, v0, v1

    .line 282
    sput-object v0, Lcom/swd3emozillaonline/providers/DownloadManager;->COLUMNS:[Ljava/lang/String;

    .line 289
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    .line 290
    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    .line 291
    const-string v1, "description"

    aput-object v1, v0, v5

    const-string v1, "uri"

    aput-object v1, v0, v6

    .line 292
    const-string v1, "mimetype"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "total_bytes"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 293
    const-string v2, "status"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "current_bytes"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 294
    const-string v2, "lastmod"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "destination"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 295
    const-string v2, "hint"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "_data"

    aput-object v2, v0, v1

    .line 289
    sput-object v0, Lcom/swd3emozillaonline/providers/DownloadManager;->UNDERLYING_COLUMNS:[Ljava/lang/String;

    .line 297
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    .line 298
    const-string v2, "_id"

    aput-object v2, v1, v3

    const-string v2, "total_size"

    aput-object v2, v1, v4

    const-string v2, "status"

    aput-object v2, v1, v5

    .line 299
    const-string v2, "reason"

    aput-object v2, v1, v6

    const-string v2, "bytes_so_far"

    aput-object v2, v1, v7

    const/4 v2, 0x5

    .line 300
    const-string v3, "last_modified_timestamp"

    aput-object v3, v1, v2

    .line 298
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 297
    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/swd3emozillaonline/providers/DownloadManager;->LONG_COLUMNS:Ljava/util/Set;

    .line 300
    return-void
.end method

.method public constructor <init>(Landroid/content/ContentResolver;Ljava/lang/String;)V
    .locals 1
    .param p1, "resolver"    # Landroid/content/ContentResolver;
    .param p2, "packageName"    # Ljava/lang/String;

    .prologue
    .line 785
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 780
    sget-object v0, Lcom/swd3emozillaonline/providers/downloads/Downloads;->CONTENT_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    .line 786
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    .line 787
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mPackageName:Ljava/lang/String;

    .line 788
    return-void
.end method

.method static synthetic access$0()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 282
    sget-object v0, Lcom/swd3emozillaonline/providers/DownloadManager;->COLUMNS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1()Ljava/util/Set;
    .locals 1

    .prologue
    .line 297
    sget-object v0, Lcom/swd3emozillaonline/providers/DownloadManager;->LONG_COLUMNS:Ljava/util/Set;

    return-object v0
.end method

.method static getWhereArgsForIds([J)[Ljava/lang/String;
    .locals 4
    .param p0, "ids"    # [J

    .prologue
    .line 1026
    array-length v2, p0

    new-array v1, v2, [Ljava/lang/String;

    .line 1027
    .local v1, "whereArgs":[Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, p0

    if-lt v0, v2, :cond_0

    .line 1030
    return-object v1

    .line 1028
    :cond_0
    aget-wide v2, p0, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1027
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static getWhereClauseForIds([J)Ljava/lang/String;
    .locals 3
    .param p0, "ids"    # [J

    .prologue
    .line 1008
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1009
    .local v1, "whereClause":Ljava/lang/StringBuilder;
    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1010
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, p0

    if-lt v0, v2, :cond_0

    .line 1017
    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1018
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1011
    :cond_0
    if-lez v0, :cond_1

    .line 1012
    const-string v2, "OR "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1014
    :cond_1
    const-string v2, "_id"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1015
    const-string v2, " = ? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1010
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public enqueue(Lcom/swd3emozillaonline/providers/DownloadManager$Request;)J
    .locals 6
    .param p1, "request"    # Lcom/swd3emozillaonline/providers/DownloadManager$Request;

    .prologue
    .line 815
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v4}, Lcom/swd3emozillaonline/providers/DownloadManager$Request;->toContentValues(Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v1

    .line 816
    .local v1, "values":Landroid/content/ContentValues;
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    sget-object v5, Lcom/swd3emozillaonline/providers/downloads/Downloads;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    .line 817
    .local v0, "downloadUri":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 818
    .local v2, "id":J
    return-wide v2
.end method

.method getDownloadUri(J)Landroid/net/Uri;
    .locals 1
    .param p1, "id"    # J

    .prologue
    .line 1001
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    invoke-static {v0, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public varargs markRowDeleted([J)I
    .locals 5
    .param p1, "ids"    # [J

    .prologue
    .line 833
    if-eqz p1, :cond_0

    array-length v1, p1

    if-nez v1, :cond_1

    .line 835
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 836
    const-string v2, "input param \'ids\' can\'t be null"

    .line 835
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 838
    :cond_1
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 839
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "deleted"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 840
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereClauseForIds([J)Ljava/lang/String;

    move-result-object v3

    .line 841
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereArgsForIds([J)[Ljava/lang/String;

    move-result-object v4

    .line 840
    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method public openDownloadedFile(J)Landroid/os/ParcelFileDescriptor;
    .locals 3
    .param p1, "id"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .prologue
    .line 892
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {p0, p1, p2}, Lcom/swd3emozillaonline/providers/DownloadManager;->getDownloadUri(J)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "r"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    return-object v0
.end method

.method public varargs pauseDownload([J)V
    .locals 8
    .param p1, "ids"    # [J

    .prologue
    const/4 v5, 0x1

    .line 904
    new-instance v3, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    invoke-virtual {v3, p1}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setFilterById([J)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    .line 906
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v3

    if-eqz v3, :cond_0

    .line 918
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 921
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 922
    .local v2, "values":Landroid/content/ContentValues;
    const-string v3, "control"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 923
    const-string v3, "no_integrity"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 924
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    iget-object v4, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereClauseForIds([J)Ljava/lang/String;

    move-result-object v5

    .line 925
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereArgsForIds([J)[Ljava/lang/String;

    move-result-object v6

    .line 924
    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 926
    return-void

    .line 909
    .end local v2    # "values":Landroid/content/ContentValues;
    :cond_0
    :try_start_1
    const-string v3, "status"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 910
    .local v1, "status":I
    const/4 v3, 0x2

    if-eq v1, v3, :cond_1

    if-eq v1, v5, :cond_1

    .line 911
    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 912
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Can only pause a running download: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 914
    const-string v5, "_id"

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 913
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 912
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 911
    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 917
    .end local v1    # "status":I
    :catchall_0
    move-exception v3

    .line 918
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 919
    throw v3

    .line 907
    .restart local v1    # "status":I
    :cond_1
    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;
    .locals 4
    .param p1, "query"    # Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    .prologue
    .line 873
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/swd3emozillaonline/providers/DownloadManager;->UNDERLYING_COLUMNS:[Ljava/lang/String;

    .line 874
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    .line 873
    invoke-virtual {p1, v1, v2, v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->runQuery(Landroid/content/ContentResolver;[Ljava/lang/String;Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    .line 875
    .local v0, "underlyingCursor":Landroid/database/Cursor;
    if-nez v0, :cond_0

    .line 876
    const/4 v1, 0x0

    .line 878
    :goto_0
    return-object v1

    :cond_0
    new-instance v1, Lcom/swd3emozillaonline/providers/DownloadManager$CursorTranslator;

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    invoke-direct {v1, v0, v2}, Lcom/swd3emozillaonline/providers/DownloadManager$CursorTranslator;-><init>(Landroid/database/Cursor;Landroid/net/Uri;)V

    goto :goto_0
.end method

.method public varargs remove([J)I
    .locals 4
    .param p1, "ids"    # [J

    .prologue
    .line 855
    if-eqz p1, :cond_0

    array-length v0, p1

    if-nez v0, :cond_1

    .line 857
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 858
    const-string v1, "input param \'ids\' can\'t be null"

    .line 857
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 860
    :cond_1
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereClauseForIds([J)Ljava/lang/String;

    move-result-object v2

    .line 861
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereArgsForIds([J)[Ljava/lang/String;

    move-result-object v3

    .line 860
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public varargs restartDownload([J)V
    .locals 8
    .param p1, "ids"    # [J

    .prologue
    .line 971
    new-instance v3, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    invoke-virtual {v3, p1}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setFilterById([J)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    .line 973
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v3

    if-eqz v3, :cond_0

    .line 985
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 988
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 989
    .local v2, "values":Landroid/content/ContentValues;
    const-string v3, "current_bytes"

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 990
    const-string v3, "total_bytes"

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 991
    const-string v3, "_data"

    invoke-virtual {v2, v3}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 992
    const-string v3, "status"

    const/16 v4, 0xbe

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 993
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    iget-object v4, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereClauseForIds([J)Ljava/lang/String;

    move-result-object v5

    .line 994
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereArgsForIds([J)[Ljava/lang/String;

    move-result-object v6

    .line 993
    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 995
    return-void

    .line 976
    .end local v2    # "values":Landroid/content/ContentValues;
    :cond_0
    :try_start_1
    const-string v3, "status"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 977
    .local v1, "status":I
    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10

    if-eq v1, v3, :cond_1

    .line 978
    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 979
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Cannot restart incomplete download: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 981
    const-string v5, "_id"

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 980
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 979
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 978
    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 984
    .end local v1    # "status":I
    :catchall_0
    move-exception v3

    .line 985
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 986
    throw v3

    .line 974
    .restart local v1    # "status":I
    :cond_1
    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public varargs resumeDownload([J)V
    .locals 8
    .param p1, "ids"    # [J

    .prologue
    .line 937
    new-instance v3, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    invoke-virtual {v3, p1}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setFilterById([J)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    .line 939
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v3

    if-eqz v3, :cond_0

    .line 951
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 954
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 955
    .local v2, "values":Landroid/content/ContentValues;
    const-string v3, "status"

    const/16 v4, 0xbe

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 956
    const-string v3, "control"

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 957
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mResolver:Landroid/content/ContentResolver;

    iget-object v4, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereClauseForIds([J)Ljava/lang/String;

    move-result-object v5

    .line 958
    invoke-static {p1}, Lcom/swd3emozillaonline/providers/DownloadManager;->getWhereArgsForIds([J)[Ljava/lang/String;

    move-result-object v6

    .line 957
    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 959
    return-void

    .line 942
    .end local v2    # "values":Landroid/content/ContentValues;
    :cond_0
    :try_start_1
    const-string v3, "status"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 943
    .local v1, "status":I
    const/4 v3, 0x4

    if-eq v1, v3, :cond_1

    .line 944
    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 945
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Cann only resume a paused download: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 947
    const-string v5, "_id"

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 946
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 945
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 944
    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 950
    .end local v1    # "status":I
    :catchall_0
    move-exception v3

    .line 951
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 952
    throw v3

    .line 940
    .restart local v1    # "status":I
    :cond_1
    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public setAccessAllDownloads(Z)V
    .locals 1
    .param p1, "accessAllDownloads"    # Z

    .prologue
    .line 798
    if-eqz p1, :cond_0

    .line 799
    sget-object v0, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    .line 803
    :goto_0
    return-void

    .line 801
    :cond_0
    sget-object v0, Lcom/swd3emozillaonline/providers/downloads/Downloads;->CONTENT_URI:Landroid/net/Uri;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/DownloadManager;->mBaseUri:Landroid/net/Uri;

    goto :goto_0
.end method
