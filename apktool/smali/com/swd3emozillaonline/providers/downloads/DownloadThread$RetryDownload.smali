.class Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;
.super Ljava/lang/Throwable;
.source "DownloadThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RetryDownload"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadThread;


# direct methods
.method private constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;)V
    .locals 0

    .prologue
    .line 137
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadThread;

    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;)V
    .locals 0

    .prologue
    .line 137
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$RetryDownload;-><init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;)V

    return-void
.end method
