.class Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;
.super Ljava/lang/Object;
.source "DownloadThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InnerState"
.end annotation


# instance fields
.field public mBytesNotified:I

.field public mBytesSoFar:I

.field public mContinuingDownload:Z

.field public mHeaderContentDisposition:Ljava/lang/String;

.field public mHeaderContentLength:Ljava/lang/String;

.field public mHeaderContentLocation:Ljava/lang/String;

.field public mHeaderETag:Ljava/lang/String;

.field public mTimeLastNotification:J


# direct methods
.method private constructor <init>()V
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesSoFar:I

    .line 100
    iput-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mContinuingDownload:Z

    .line 104
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mBytesNotified:I

    .line 105
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;->mTimeLastNotification:J

    .line 97
    return-void
.end method

.method synthetic constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;)V
    .locals 0

    .prologue
    .line 97
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$InnerState;-><init>()V

    return-void
.end method
