.class Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;
.super Landroid/database/ContentObserver;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DownloadManagerContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;


# direct methods
.method public constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V
    .locals 1

    .prologue
    .line 80
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    .line 81
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 82
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2
    .param p1, "selfChange"    # Z

    .prologue
    .line 89
    sget-boolean v0, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v0, :cond_0

    .line 90
    const-string v0, "DownloadManager"

    .line 91
    const-string v1, "Service ContentObserver received notification"

    .line 90
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$DownloadManagerContentObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v0}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$0(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V

    .line 94
    return-void
.end method
