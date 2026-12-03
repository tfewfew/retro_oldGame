.class public Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;
.super Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;
.source "DateSortedDownloadAdapter.java"


# instance fields
.field private mDelegate:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "selectionListener"    # Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;

    .prologue
    .line 38
    .line 39
    const-string v0, "last_modified_timestamp"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;I)V

    .line 40
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

    invoke-direct {v0, p1, p2, p3}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;->mDelegate:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

    .line 41
    return-void
.end method


# virtual methods
.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1, "groupPosition"    # I
    .param p2, "childPosition"    # I
    .param p3, "isLastChild"    # Z
    .param p4, "convertView"    # Landroid/view/View;
    .param p5, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 47
    if-eqz p4, :cond_0

    instance-of v0, p4, Landroid/widget/RelativeLayout;

    if-nez v0, :cond_1

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;->mDelegate:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

    invoke-virtual {v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->newView()Landroid/view/View;

    move-result-object p4

    .line 52
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;->moveCursorToChildPosition(II)Z

    move-result v0

    if-nez v0, :cond_2

    .line 57
    :goto_0
    return-object p4

    .line 56
    :cond_2
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;->mDelegate:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

    invoke-virtual {v0, p4}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->bindView(Landroid/view/View;)V

    goto :goto_0
.end method
