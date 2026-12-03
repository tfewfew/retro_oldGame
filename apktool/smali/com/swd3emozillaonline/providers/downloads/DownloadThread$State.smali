.class Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;
.super Ljava/lang/Object;
.source "DownloadThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "State"
.end annotation


# instance fields
.field public mCountRetry:Z

.field public mFilename:Ljava/lang/String;

.field public mGotData:Z

.field public mMimeType:Ljava/lang/String;

.field public mNewUri:Ljava/lang/String;

.field public mRedirectCount:I

.field public mRequestUri:Ljava/lang/String;

.field public mRetryAfter:I

.field public mStream:Ljava/io/FileOutputStream;


# direct methods
.method public constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)V
    .locals 1
    .param p1, "info"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .prologue
    const/4 v0, 0x0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mCountRetry:Z

    .line 81
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRetryAfter:I

    .line 82
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRedirectCount:I

    .line 84
    iput-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mGotData:Z

    .line 88
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mMimeType:Ljava/lang/String;

    invoke-static {v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread;->access$0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mMimeType:Ljava/lang/String;

    .line 89
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mUri:Ljava/lang/String;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mRequestUri:Ljava/lang/String;

    .line 90
    iget-object v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFileName:Ljava/lang/String;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$State;->mFilename:Ljava/lang/String;

    .line 91
    return-void
.end method
