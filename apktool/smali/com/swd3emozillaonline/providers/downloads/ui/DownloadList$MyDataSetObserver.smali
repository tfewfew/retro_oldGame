.class Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "DownloadList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyDataSetObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;


# direct methods
.method private constructor <init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V
    .locals 0

    .prologue
    .line 108
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;)V
    .locals 0

    .prologue
    .line 108
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

    invoke-static {v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->access$0(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V

    .line 113
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;

    invoke-static {v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->access$1(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V

    .line 114
    return-void
.end method
