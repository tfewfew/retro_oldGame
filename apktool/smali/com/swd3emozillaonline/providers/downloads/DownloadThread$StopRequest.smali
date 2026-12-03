.class Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;
.super Ljava/lang/Throwable;
.source "DownloadThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StopRequest"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public mFinalStatus:I

.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadThread;


# direct methods
.method public constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;)V
    .locals 0
    .param p2, "finalStatus"    # I
    .param p3, "message"    # Ljava/lang/String;

    .prologue
    .line 122
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadThread;

    .line 123
    invoke-direct {p0, p3}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 124
    iput p2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;->mFinalStatus:I

    .line 125
    return-void
.end method

.method public constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadThread;ILjava/lang/String;Ljava/lang/Throwable;)V
    .locals 0
    .param p2, "finalStatus"    # I
    .param p3, "message"    # Ljava/lang/String;
    .param p4, "throwable"    # Ljava/lang/Throwable;

    .prologue
    .line 127
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadThread;

    .line 128
    invoke-direct {p0, p3, p4}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 129
    iput p2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadThread$StopRequest;->mFinalStatus:I

    .line 130
    return-void
.end method
