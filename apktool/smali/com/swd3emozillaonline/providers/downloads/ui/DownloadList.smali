.class public Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;
.super Landroid/app/Activity;
.source "DownloadList.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyContentObserver;,
        Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/app/Activity;",
        "Landroid/widget/ExpandableListView$OnChildClickListener;",
        "Landroid/widget/AdapterView$OnItemClickListener;",
        "Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;",
        "Landroid/view/View$OnClickListener;",
        "Landroid/content/DialogInterface$OnCancelListener;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DownloadList"


# instance fields
.field private mContentObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyContentObserver;

.field private mDataSetObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;

.field private mDateOrderedListView:Landroid/widget/ExpandableListView;

.field private mDateSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;

.field private mDateSortedCursor:Landroid/database/Cursor;

.field private mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

.field private mEmptyView:Landroid/view/View;

.field private mIdColumnId:I

.field private mIsSortedBySize:Z

.field private mLocalUriColumnId:I

.field private mMediaTypeColumnId:I

.field private mQueuedDialog:Landroid/app/AlertDialog;

.field private mQueuedDownloadId:Ljava/lang/Long;

.field private mReasonColumndId:I

.field private mSelectedIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectionDeleteButton:Landroid/widget/Button;

.field private mSelectionMenuView:Landroid/view/ViewGroup;

.field private mSizeOrderedListView:Landroid/widget/ListView;

.field private mSizeSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

.field private mSizeSortedCursor:Landroid/database/Cursor;

.field private mStatusColumnId:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 61
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 77
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyContentObserver;

    invoke-direct {v0, p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyContentObserver;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mContentObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyContentObserver;

    .line 78
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;

    invoke-direct {v0, p0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDataSetObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    .line 87
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    .line 94
    iput-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDownloadId:Ljava/lang/Long;

    .line 61
    return-void
.end method

.method static synthetic access$0(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V
    .locals 0

    .prologue
    .line 287
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->chooseListToShow()V

    return-void
.end method

.method static synthetic access$1(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V
    .locals 0

    .prologue
    .line 166
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->ensureSomeGroupIsExpanded()V

    return-void
.end method

.method static synthetic access$2(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;

    return-object v0
.end method

.method static synthetic access$3(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)Landroid/widget/ExpandableListView;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateOrderedListView:Landroid/widget/ExpandableListView;

    return-object v0
.end method

.method static synthetic access$4(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;J)V
    .locals 1

    .prologue
    .line 625
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->deleteDownload(J)V

    return-void
.end method

.method static synthetic access$5(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)Lcom/swd3emozillaonline/providers/DownloadManager;
    .locals 1

    .prologue
    .line 72
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    return-object v0
.end method

.method private activeListView()Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 304
    iget-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    if-eqz v0, :cond_0

    .line 305
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeOrderedListView:Landroid/widget/ListView;

    .line 307
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateOrderedListView:Landroid/widget/ExpandableListView;

    goto :goto_0
.end method

.method private checkSelectionForDeletedEntries()V
    .locals 4

    .prologue
    .line 672
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 673
    .local v0, "allIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-interface {v2}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 679
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 680
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Long;>;"
    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 685
    return-void

    .line 675
    .end local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Long;>;"
    :cond_1
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIdColumnId:I

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 673
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 674
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    .line 681
    .restart local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Long;>;"
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 682
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_1
.end method

.method private chooseListToShow()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/16 v1, 0x8

    .line 288
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateOrderedListView:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setVisibility(I)V

    .line 289
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeOrderedListView:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 291
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 292
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 298
    :goto_0
    return-void

    .line 294
    :cond_1
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 295
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->activeListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 296
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->activeListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->invalidateViews()V

    goto :goto_0
.end method

.method private clearSelection()V
    .locals 1

    .prologue
    .line 618
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 619
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->showOrHideSelectionMenu()V

    .line 620
    return-void
.end method

.method private deleteDownload(J)V
    .locals 9
    .param p1, "downloadId"    # J

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 626
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->moveToDownload(J)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 627
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget v7, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mStatusColumnId:I

    invoke-interface {v6, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 628
    .local v3, "status":I
    const/16 v6, 0x8

    if-eq v3, v6, :cond_0

    .line 629
    const/16 v6, 0x10

    if-eq v3, v6, :cond_0

    move v0, v4

    .line 630
    .local v0, "isComplete":Z
    :goto_0
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget v7, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mLocalUriColumnId:I

    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 631
    .local v1, "localUri":Ljava/lang/String;
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 632
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 633
    .local v2, "path":Ljava/lang/String;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v6

    .line 634
    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    .line 633
    invoke-virtual {v2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    .line 634
    if-eqz v6, :cond_1

    .line 635
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    new-array v5, v5, [J

    aput-wide p1, v5, v4

    invoke-virtual {v6, v5}, Lcom/swd3emozillaonline/providers/DownloadManager;->markRowDeleted([J)I

    .line 641
    .end local v0    # "isComplete":Z
    .end local v1    # "localUri":Ljava/lang/String;
    .end local v2    # "path":Ljava/lang/String;
    .end local v3    # "status":I
    :goto_1
    return-void

    .restart local v3    # "status":I
    :cond_0
    move v0, v5

    .line 628
    goto :goto_0

    .line 640
    .end local v3    # "status":I
    :cond_1
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    new-array v5, v5, [J

    aput-wide p1, v5, v4

    invoke-virtual {v6, v5}, Lcom/swd3emozillaonline/providers/DownloadManager;->remove([J)I

    goto :goto_1
.end method

.method private ensureSomeGroupIsExpanded()V
    .locals 2

    .prologue
    .line 167
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateOrderedListView:Landroid/widget/ExpandableListView;

    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$1;

    invoke-direct {v1, p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$1;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;)V

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->post(Ljava/lang/Runnable;)Z

    .line 180
    return-void
.end method

.method private getDeleteClickHandler(J)Landroid/content/DialogInterface$OnClickListener;
    .locals 1
    .param p1, "downloadId"    # J

    .prologue
    .line 316
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$2;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;J)V

    return-object v0
.end method

.method private getErrorMessage(Landroid/database/Cursor;)Ljava/lang/String;
    .locals 1
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 435
    iget v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mReasonColumndId:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 460
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getUnknownErrorMessage()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    .line 437
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->isOnExternalStorage(Landroid/database/Cursor;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 438
    const v0, 0x7f050060

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 443
    :cond_0
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getUnknownErrorMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 447
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->isOnExternalStorage(Landroid/database/Cursor;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 448
    const v0, 0x7f05005d

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 450
    :cond_1
    const v0, 0x7f05005e

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 454
    :pswitch_2
    const v0, 0x7f050061

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 457
    :pswitch_3
    const v0, 0x7f05005f

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 435
    nop

    :pswitch_data_0
    .packed-switch 0x3ee
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method

.method private getPauseClickHandler(J)Landroid/content/DialogInterface$OnClickListener;
    .locals 1
    .param p1, "downloadId"    # J

    .prologue
    .line 330
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$3;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;J)V

    return-object v0
.end method

.method private getRestartClickHandler(J)Landroid/content/DialogInterface$OnClickListener;
    .locals 1
    .param p1, "downloadId"    # J

    .prologue
    .line 358
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$5;

    invoke-direct {v0, p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$5;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;J)V

    return-object v0
.end method

.method private getResumeClickHandler(J)Landroid/content/DialogInterface$OnClickListener;
    .locals 1
    .param p1, "downloadId"    # J

    .prologue
    .line 344
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$4;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;J)V

    return-object v0
.end method

.method private getSelectionAsArray()[J
    .locals 6

    .prologue
    .line 230
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    new-array v2, v3, [J

    .line 231
    .local v2, "selectedIds":[J
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 232
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Long;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v3, v2

    if-lt v0, v3, :cond_0

    .line 235
    return-object v2

    .line 233
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    aput-wide v4, v2, v0

    .line 232
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private getUnknownErrorMessage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 480
    const v0, 0x7f050057

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private handleItemClick(Landroid/database/Cursor;)V
    .locals 5
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 398
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIdColumnId:I

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v0, v2

    .line 399
    .local v0, "id":J
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mStatusColumnId:I

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    .line 428
    :goto_0
    return-void

    .line 402
    :sswitch_0
    invoke-direct {p0, v0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->showRunningDialog(J)V

    goto :goto_0

    .line 406
    :sswitch_1
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->isPausedForWifi(Landroid/database/Cursor;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 407
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDownloadId:Ljava/lang/Long;

    .line 408
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 409
    const v3, 0x7f05005a

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 410
    const v3, 0x7f05005b

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 411
    const v3, 0x7f050067

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 412
    const v3, 0x7f050063

    .line 413
    invoke-direct {p0, v0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getDeleteClickHandler(J)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v4

    .line 412
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 414
    invoke-virtual {v2, p0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    .line 408
    iput-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDialog:Landroid/app/AlertDialog;

    goto :goto_0

    .line 416
    :cond_0
    invoke-direct {p0, v0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->showPausedDialog(J)V

    goto :goto_0

    .line 421
    :sswitch_2
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->openCurrentDownload(Landroid/database/Cursor;)V

    goto :goto_0

    .line 425
    :sswitch_3
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getErrorMessage(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->showFailedDialog(JLjava/lang/String;)V

    goto :goto_0

    .line 399
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x2 -> :sswitch_0
        0x4 -> :sswitch_1
        0x8 -> :sswitch_2
        0x10 -> :sswitch_3
    .end sparse-switch
.end method

.method private haveCursors()Z
    .locals 1

    .prologue
    .line 200
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isOnExternalStorage(Landroid/database/Cursor;)Z
    .locals 7
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    const/4 v4, 0x0

    .line 465
    iget v5, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mLocalUriColumnId:I

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 466
    .local v2, "localUriString":Ljava/lang/String;
    if-nez v2, :cond_1

    .line 476
    :cond_0
    :goto_0
    return v4

    .line 469
    :cond_1
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 470
    .local v1, "localUri":Landroid/net/Uri;
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    const-string v6, "file"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 473
    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 474
    .local v3, "path":Ljava/lang/String;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    .line 475
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 476
    .local v0, "externalRoot":Ljava/lang/String;
    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    goto :goto_0
.end method

.method private isPausedForWifi(Landroid/database/Cursor;)Z
    .locals 2
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 663
    iget v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mReasonColumndId:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private moveToDownload(J)Z
    .locals 3
    .param p1, "downloadId"    # J

    .prologue
    .line 693
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 699
    const/4 v0, 0x0

    :goto_1
    return v0

    .line 695
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIdColumnId:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_1

    .line 696
    const/4 v0, 0x1

    goto :goto_1

    .line 693
    :cond_1
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 694
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0
.end method

.method private openCurrentDownload(Landroid/database/Cursor;)V
    .locals 8
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 371
    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mLocalUriColumnId:I

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 373
    .local v3, "localUri":Landroid/net/Uri;
    :try_start_0
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "r"

    invoke-virtual {v4, v3, v5}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 385
    :goto_0
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 386
    .local v2, "intent":Landroid/content/Intent;
    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mMediaTypeColumnId:I

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 387
    const v4, 0x10000001

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 390
    :try_start_1
    invoke-virtual {p0, v2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 395
    .end local v2    # "intent":Landroid/content/Intent;
    :goto_1
    return-void

    .line 374
    :catch_0
    move-exception v1

    .line 375
    .local v1, "exc":Ljava/io/FileNotFoundException;
    const-string v4, "DownloadList"

    .line 376
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to open download "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIdColumnId:I

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 375
    invoke-static {v4, v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 378
    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIdColumnId:I

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 379
    const v6, 0x7f05005c

    invoke-virtual {p0, v6}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 378
    invoke-direct {p0, v4, v5, v6}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->showFailedDialog(JLjava/lang/String;)V

    goto :goto_1

    .line 391
    .end local v1    # "exc":Ljava/io/FileNotFoundException;
    .restart local v2    # "intent":Landroid/content/Intent;
    :catch_1
    move-exception v0

    .line 392
    .local v0, "ex":Landroid/content/ActivityNotFoundException;
    const v4, 0x7f050062

    .line 393
    const/4 v5, 0x1

    .line 392
    invoke-static {p0, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v4

    .line 393
    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 381
    .end local v0    # "ex":Landroid/content/ActivityNotFoundException;
    .end local v2    # "intent":Landroid/content/Intent;
    :catch_2
    move-exception v4

    goto :goto_0
.end method

.method private refresh()V
    .locals 1

    .prologue
    .line 612
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->requery()Z

    .line 613
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->requery()Z

    .line 615
    return-void
.end method

.method private setupViews()V
    .locals 1

    .prologue
    .line 183
    const v0, 0x7f030001

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->setContentView(I)V

    .line 184
    const v0, 0x7f05004c

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->setTitle(Ljava/lang/CharSequence;)V

    .line 186
    const v0, 0x7f0b0024

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateOrderedListView:Landroid/widget/ExpandableListView;

    .line 187
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateOrderedListView:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p0}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 188
    const v0, 0x7f0b0025

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeOrderedListView:Landroid/widget/ListView;

    .line 189
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeOrderedListView:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 190
    const v0, 0x7f0b0026

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mEmptyView:Landroid/view/View;

    .line 192
    const v0, 0x7f0b0027

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionMenuView:Landroid/view/ViewGroup;

    .line 193
    const v0, 0x7f0b0028

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionDeleteButton:Landroid/widget/Button;

    .line 194
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionDeleteButton:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    const v0, 0x7f0b0029

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    return-void
.end method

.method private showFailedDialog(JLjava/lang/String;)V
    .locals 3
    .param p1, "downloadId"    # J
    .param p3, "dialogBody"    # Ljava/lang/String;

    .prologue
    .line 504
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 505
    const v1, 0x7f050056

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 506
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 507
    const v1, 0x7f050064

    .line 508
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getDeleteClickHandler(J)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 507
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 509
    const v1, 0x7f050069

    .line 510
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getRestartClickHandler(J)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 509
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 510
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 511
    return-void
.end method

.method private showOrHideSelectionMenu()V
    .locals 5

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 543
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    move v1, v2

    .line 544
    .local v1, "shouldBeVisible":Z
    :goto_0
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionMenuView:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    move v0, v3

    .line 545
    .local v0, "isVisible":Z
    :goto_1
    if-eqz v1, :cond_3

    .line 546
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->updateSelectionMenu()V

    .line 547
    if-nez v0, :cond_0

    .line 549
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionMenuView:Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 550
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionMenuView:Landroid/view/ViewGroup;

    .line 551
    const/high16 v3, 0x7f040000

    .line 550
    invoke-static {p0, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V

    .line 559
    :cond_0
    :goto_2
    return-void

    .end local v0    # "isVisible":Z
    .end local v1    # "shouldBeVisible":Z
    :cond_1
    move v1, v3

    .line 543
    goto :goto_0

    .restart local v1    # "shouldBeVisible":Z
    :cond_2
    move v0, v2

    .line 544
    goto :goto_1

    .line 553
    .restart local v0    # "isVisible":Z
    :cond_3
    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 555
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionMenuView:Landroid/view/ViewGroup;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 556
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionMenuView:Landroid/view/ViewGroup;

    .line 557
    const v3, 0x7f040001

    .line 556
    invoke-static {p0, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_2
.end method

.method private showPausedDialog(J)V
    .locals 3
    .param p1, "downloadId"    # J

    .prologue
    .line 494
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 495
    const v1, 0x7f050051

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 496
    const v1, 0x7f050059

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 497
    const v1, 0x7f050064

    .line 498
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getDeleteClickHandler(J)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 497
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 499
    const v1, 0x7f050066

    .line 500
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getResumeClickHandler(J)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 499
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 500
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 501
    return-void
.end method

.method private showRunningDialog(J)V
    .locals 3
    .param p1, "downloadId"    # J

    .prologue
    .line 484
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 485
    const v1, 0x7f050052

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 486
    const v1, 0x7f050058

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 487
    const v1, 0x7f050068

    .line 488
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getDeleteClickHandler(J)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 487
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 489
    const v1, 0x7f050065

    .line 490
    invoke-direct {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getPauseClickHandler(J)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v2

    .line 489
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 490
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 491
    return-void
.end method

.method private updateSelectionMenu()V
    .locals 10

    .prologue
    const/4 v5, 0x1

    .line 565
    const v1, 0x7f050064

    .line 566
    .local v1, "deleteButtonStringId":I
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-ne v2, v5, :cond_0

    .line 567
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    new-instance v4, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v4}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    new-array v5, v5, [J

    const/4 v6, 0x0

    .line 568
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    aput-wide v8, v5, v6

    invoke-virtual {v4, v5}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setFilterById([J)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    move-result-object v2

    .line 567
    invoke-virtual {v3, v2}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    .line 570
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 571
    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mStatusColumnId:I

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    sparse-switch v2, :sswitch_data_0

    .line 586
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 589
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_0
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectionDeleteButton:Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setText(I)V

    .line 590
    return-void

    .line 573
    .restart local v0    # "cursor":Landroid/database/Cursor;
    :sswitch_0
    const v1, 0x7f050064

    .line 574
    goto :goto_0

    .line 577
    :sswitch_1
    const v1, 0x7f050063

    .line 578
    goto :goto_0

    .line 582
    :sswitch_2
    const v1, 0x7f050068

    goto :goto_0

    .line 585
    :catchall_0
    move-exception v2

    .line 586
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 587
    throw v2

    .line 571
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x2 -> :sswitch_2
        0x4 -> :sswitch_2
        0x10 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method handleDownloadsChanged()V
    .locals 2

    .prologue
    .line 652
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->checkSelectionForDeletedEntries()V

    .line 654
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDownloadId:Ljava/lang/Long;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDownloadId:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->moveToDownload(J)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 655
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mStatusColumnId:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 656
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-direct {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->isPausedForWifi(Landroid/database/Cursor;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 657
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->cancel()V

    .line 660
    :cond_1
    return-void
.end method

.method public isDownloadSelected(J)Z
    .locals 3
    .param p1, "id"    # J

    .prologue
    .line 645
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    const/4 v0, 0x0

    .line 707
    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDownloadId:Ljava/lang/Long;

    .line 708
    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mQueuedDialog:Landroid/app/AlertDialog;

    .line 709
    return-void
.end method

.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 1
    .param p1, "parent"    # Landroid/widget/ExpandableListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "groupPosition"    # I
    .param p4, "childPosition"    # I
    .param p5, "id"    # J

    .prologue
    .line 517
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;

    invoke-virtual {v0, p3, p4}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;->moveCursorToChildPosition(II)Z

    .line 519
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-direct {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->handleItemClick(Landroid/database/Cursor;)V

    .line 520
    const/4 v0, 0x1

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 594
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 606
    :goto_0
    return-void

    .line 596
    :pswitch_0
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 599
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->clearSelection()V

    goto :goto_0

    .line 596
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 597
    .local v0, "downloadId":Ljava/lang/Long;
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->deleteDownload(J)V

    goto :goto_1

    .line 603
    .end local v0    # "downloadId":Ljava/lang/Long;
    :pswitch_1
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->clearSelection()V

    goto :goto_0

    .line 594
    :pswitch_data_0
    .packed-switch 0x7f0b0028
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "icicle"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x1

    .line 119
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 120
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->setupViews()V

    .line 122
    new-instance v1, Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 123
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/swd3emozillaonline/providers/DownloadManager;-><init>(Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 122
    iput-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    .line 124
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {v1, v4}, Lcom/swd3emozillaonline/providers/DownloadManager;->setAccessAllDownloads(Z)V

    .line 125
    new-instance v1, Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    invoke-direct {v1}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;-><init>()V

    .line 126
    invoke-virtual {v1, v4}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->setOnlyIncludeVisibleInDownloadsUi(Z)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    move-result-object v0

    .line 127
    .local v0, "baseQuery":Lcom/swd3emozillaonline/providers/DownloadManager$Query;
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    invoke-virtual {v1, v0}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v1

    iput-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 128
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDownloadManager:Lcom/swd3emozillaonline/providers/DownloadManager;

    .line 129
    const-string v2, "total_size"

    .line 130
    const/4 v3, 0x2

    .line 128
    invoke-virtual {v0, v2, v3}, Lcom/swd3emozillaonline/providers/DownloadManager$Query;->orderBy(Ljava/lang/String;I)Lcom/swd3emozillaonline/providers/DownloadManager$Query;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/swd3emozillaonline/providers/DownloadManager;->query(Lcom/swd3emozillaonline/providers/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v1

    iput-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedCursor:Landroid/database/Cursor;

    .line 135
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->haveCursors()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 136
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-virtual {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->startManagingCursor(Landroid/database/Cursor;)V

    .line 137
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedCursor:Landroid/database/Cursor;

    invoke-virtual {p0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->startManagingCursor(Landroid/database/Cursor;)V

    .line 139
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 140
    const-string v2, "status"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 139
    iput v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mStatusColumnId:I

    .line 141
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 142
    const-string v2, "_id"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 141
    iput v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIdColumnId:I

    .line 143
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 144
    const-string v2, "local_uri"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 143
    iput v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mLocalUriColumnId:I

    .line 145
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 146
    const-string v2, "media_type"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 145
    iput v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mMediaTypeColumnId:I

    .line 147
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    .line 148
    const-string v2, "reason"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 147
    iput v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mReasonColumndId:I

    .line 150
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;

    .line 151
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    invoke-direct {v1, p0, v2, p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;)V

    .line 150
    iput-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;

    .line 152
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateOrderedListView:Landroid/widget/ExpandableListView;

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedDownloadAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 153
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedCursor:Landroid/database/Cursor;

    .line 154
    invoke-direct {v1, p0, v2, p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;)V

    .line 153
    iput-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

    .line 155
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeOrderedListView:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedAdapter:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 157
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->ensureSomeGroupIsExpanded()V

    .line 160
    :cond_0
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->chooseListToShow()V

    .line 161
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 252
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->haveCursors()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 253
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 254
    .local v0, "inflater":Landroid/view/MenuInflater;
    const/high16 v1, 0x7f0a0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 256
    .end local v0    # "inflater":Landroid/view/MenuInflater;
    :cond_0
    const/4 v1, 0x1

    return v1
.end method

.method public onDownloadSelectionChanged(JZ)V
    .locals 3
    .param p1, "downloadId"    # J
    .param p3, "isSelected"    # Z

    .prologue
    .line 534
    if-eqz p3, :cond_0

    .line 535
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 539
    :goto_0
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->showOrHideSelectionMenu()V

    .line 540
    return-void

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 527
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedCursor:Landroid/database/Cursor;

    invoke-interface {v0, p3}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 528
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSizeSortedCursor:Landroid/database/Cursor;

    invoke-direct {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->handleItemClick(Landroid/database/Cursor;)V

    .line 529
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 270
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    move v0, v1

    .line 280
    :goto_0
    return v0

    .line 272
    :pswitch_0
    iput-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    .line 273
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->chooseListToShow()V

    goto :goto_0

    .line 276
    :pswitch_1
    iput-boolean v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    .line 277
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->chooseListToShow()V

    goto :goto_0

    .line 270
    nop

    :pswitch_data_0
    .packed-switch 0x7f0b003c
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onPause()V
    .locals 2

    .prologue
    .line 215
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 216
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->haveCursors()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 217
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mContentObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyContentObserver;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 218
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDataSetObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 220
    :cond_0
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 2
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 261
    const v0, 0x7f0b003c

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 262
    iget-boolean v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 261
    :goto_0
    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 263
    const v0, 0x7f0b003d

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 264
    iget-boolean v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    .line 263
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 265
    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0

    .line 262
    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 240
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    .line 241
    const-string v2, "isSortedBySize"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    .line 242
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 243
    const-string v2, "selection"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v3

    array-length v4, v3

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v4, :cond_0

    .line 246
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->chooseListToShow()V

    .line 247
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->showOrHideSelectionMenu()V

    .line 248
    return-void

    .line 243
    :cond_0
    aget-wide v0, v3, v2

    .line 244
    .local v0, "selectedId":J
    iget-object v5, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mSelectedIds:Ljava/util/Set;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 243
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 205
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 206
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->haveCursors()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mContentObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyContentObserver;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->registerContentObserver(Landroid/database/ContentObserver;)V

    .line 208
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDateSortedCursor:Landroid/database/Cursor;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mDataSetObserver:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList$MyDataSetObserver;

    invoke-interface {v0, v1}, Landroid/database/Cursor;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 209
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->refresh()V

    .line 211
    :cond_0
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 224
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 225
    const-string v0, "isSortedBySize"

    iget-boolean v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->mIsSortedBySize:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 226
    const-string v0, "selection"

    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadList;->getSelectionAsArray()[J

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V

    .line 227
    return-void
.end method
