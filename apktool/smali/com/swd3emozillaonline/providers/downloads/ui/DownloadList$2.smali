.class Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$2;
.super Ljava/lang/Object;
.source "DownloadList.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getDeleteClickHandler(J)Landroid/content/DialogInterface$OnClickListener;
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
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$2;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

    iput-wide p2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$2;->val$downloadId:J

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 319
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$2;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

    iget-wide v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$2;->val$downloadId:J

    invoke-static {v0, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->access$4(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;J)V

    .line 320
    return-void
.end method
