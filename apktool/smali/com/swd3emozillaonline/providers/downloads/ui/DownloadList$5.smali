.class Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$5;
.super Ljava/lang/Object;
.source "DownloadList.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getRestartClickHandler(J)Landroid/content/DialogInterface$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

.field private final synthetic val$downloadId:J


# direct methods
.method constructor <init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;J)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$5;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

    iput-wide p2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$5;->val$downloadId:J

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 361
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$5;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

    invoke-static {v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->access$5(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)Lcom/swd3emozillaonline/providers/DownloadManager;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [J

    const/4 v2, 0x0

    iget-wide v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$5;->val$downloadId:J

    aput-wide v4, v1, v2

    invoke-virtual {v0, v1}, Lcom/swd3emozillaonline/providers/DownloadManager;->restartDownload([J)V

    .line 362
    return-void
.end method
