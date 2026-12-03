.class public Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;
.super Ljava/lang/Object;
.source "DateSortedExpandableListAdapter.java"

# interfaces
.implements Landroid/widget/ExpandableListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$ChangeObserver;,
        Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCursor:Landroid/database/Cursor;

.field private mDateIndex:I

.field private mDateSorter:Landroid/webkit/DateSorter;

.field private mIdIndex:I

.field private mItemMap:[I

.field private mNumberOfBins:I

.field private mObservers:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Landroid/database/DataSetObserver;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "dateIndex"    # I

    .prologue
    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mContext:Landroid/content/Context;

    .line 84
    new-instance v0, Landroid/webkit/DateSorter;

    invoke-direct {v0, p1}, Landroid/webkit/DateSorter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mDateSorter:Landroid/webkit/DateSorter;

    .line 85
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mObservers:Ljava/util/Vector;

    .line 86
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    .line 87
    const-string v0, "_id"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mIdIndex:I

    .line 88
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$ChangeObserver;

    invoke-direct {v0, p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$ChangeObserver;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;)V

    invoke-interface {p2, v0}, Landroid/database/Cursor;->registerContentObserver(Landroid/database/ContentObserver;)V

    .line 89
    new-instance v0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;)V

    invoke-interface {p2, v0}, Landroid/database/Cursor;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 90
    iput p3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mDateIndex:I

    .line 91
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->buildMap()V

    .line 92
    return-void
.end method

.method static synthetic access$0(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;)V
    .locals 0

    .prologue
    .line 97
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->buildMap()V

    return-void
.end method

.method static synthetic access$1(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;)Ljava/util/Vector;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mObservers:Ljava/util/Vector;

    return-object v0
.end method

.method private buildMap()V
    .locals 8

    .prologue
    const/4 v7, 0x5

    const/4 v6, 0x0

    .line 100
    new-array v0, v7, [I

    .line 102
    .local v0, "array":[I
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_0
    if-lt v5, v7, :cond_1

    .line 105
    iput v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mNumberOfBins:I

    .line 106
    const/4 v1, -0x1

    .line 107
    .local v1, "dateIndex":I
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v6

    if-lez v6, :cond_0

    .line 108
    :goto_1
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 126
    :cond_0
    :goto_2
    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mItemMap:[I

    .line 127
    return-void

    .line 103
    .end local v1    # "dateIndex":I
    :cond_1
    aput v6, v0, v5

    .line 102
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 109
    .restart local v1    # "dateIndex":I
    :cond_2
    iget v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mDateIndex:I

    invoke-virtual {p0, v6}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->getLong(I)J

    move-result-wide v2

    .line 110
    .local v2, "date":J
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mDateSorter:Landroid/webkit/DateSorter;

    invoke-virtual {v6, v2, v3}, Landroid/webkit/DateSorter;->getIndex(J)I

    move-result v4

    .line 111
    .local v4, "index":I
    if-le v4, v1, :cond_4

    .line 112
    iget v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mNumberOfBins:I

    add-int/lit8 v6, v6, 0x1

    iput v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mNumberOfBins:I

    .line 113
    const/4 v6, 0x4

    if-ne v4, v6, :cond_3

    .line 116
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v6

    .line 117
    iget-object v7, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v7}, Landroid/database/Cursor;->getPosition()I

    move-result v7

    sub-int/2addr v6, v7

    .line 116
    aput v6, v0, v4

    goto :goto_2

    .line 120
    :cond_3
    move v1, v4

    .line 122
    :cond_4
    aget v6, v0, v1

    add-int/lit8 v6, v6, 0x1

    aput v6, v0, v1

    .line 123
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_1
.end method

.method private groupPositionToBin(I)I
    .locals 3
    .param p1, "groupPosition"    # I

    .prologue
    const/4 v2, 0x5

    .line 209
    if-ltz p1, :cond_0

    if-lt p1, v2, :cond_1

    .line 210
    :cond_0
    new-instance v1, Ljava/lang/AssertionError;

    const-string v2, "group position out of range"

    invoke-direct {v1, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1

    .line 212
    :cond_1
    iget v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mNumberOfBins:I

    if-eq v2, v1, :cond_2

    iget v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mNumberOfBins:I

    if-nez v1, :cond_4

    :cond_2
    move v0, p1

    .line 228
    :cond_3
    return v0

    .line 221
    :cond_4
    const/4 v0, -0x1

    .line 222
    .local v0, "arrayPosition":I
    :cond_5
    :goto_0
    const/4 v1, -0x1

    if-le p1, v1, :cond_3

    .line 223
    add-int/lit8 v0, v0, 0x1

    .line 224
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mItemMap:[I

    aget v1, v1, v0

    if-eqz v1, :cond_5

    .line 225
    add-int/lit8 p1, p1, -0x1

    goto :goto_0
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    .prologue
    .line 293
    const/4 v0, 0x1

    return v0
.end method

.method getBlob(I)[B
    .locals 1
    .param p1, "cursorIndex"    # I

    .prologue
    .line 138
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0

    return-object v0
.end method

.method public getChild(II)Ljava/lang/Object;
    .locals 1
    .param p1, "groupPosition"    # I
    .param p2, "childPosition"    # I

    .prologue
    .line 313
    const/4 v0, 0x0

    return-object v0
.end method

.method public getChildId(II)J
    .locals 2
    .param p1, "groupPosition"    # I
    .param p2, "childPosition"    # I

    .prologue
    .line 321
    invoke-virtual {p0, p1, p2}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->moveCursorToChildPosition(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 322
    iget v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mIdIndex:I

    invoke-virtual {p0, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->getLong(I)J

    move-result-wide v0

    .line 324
    :goto_0
    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    goto :goto_0
.end method

.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1, "groupPosition"    # I
    .param p2, "childPosition"    # I
    .param p3, "isLastChild"    # Z
    .param p4, "convertView"    # Landroid/view/View;
    .param p5, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 289
    const/4 v0, 0x0

    return-object v0
.end method

.method public getChildrenCount(I)I
    .locals 2
    .param p1, "groupPosition"    # I

    .prologue
    .line 305
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mItemMap:[I

    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->groupPositionToBin(I)I

    move-result v1

    aget v0, v0, v1

    return v0
.end method

.method public getCombinedChildId(JJ)J
    .locals 1
    .param p1, "groupId"    # J
    .param p3, "childId"    # J

    .prologue
    .line 346
    return-wide p3
.end method

.method public getCombinedGroupId(J)J
    .locals 1
    .param p1, "groupId"    # J

    .prologue
    .line 350
    return-wide p1
.end method

.method getContext()Landroid/content/Context;
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1
    .param p1, "groupPosition"    # I

    .prologue
    .line 309
    const/4 v0, 0x0

    return-object v0
.end method

.method public getGroupCount()I
    .locals 1

    .prologue
    .line 301
    iget v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mNumberOfBins:I

    return v0
.end method

.method public getGroupId(I)J
    .locals 2
    .param p1, "groupPosition"    # I

    .prologue
    .line 317
    int-to-long v0, p1

    return-wide v0
.end method

.method public getGroupView(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5
    .param p1, "groupPosition"    # I
    .param p2, "isExpanded"    # Z
    .param p3, "convertView"    # Landroid/view/View;
    .param p4, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 276
    if-eqz p3, :cond_0

    instance-of v3, p3, Landroid/widget/TextView;

    if-nez v3, :cond_1

    .line 277
    :cond_0
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 278
    .local v0, "factory":Landroid/view/LayoutInflater;
    const v3, 0x7f030004

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 282
    .end local v0    # "factory":Landroid/view/LayoutInflater;
    .local v1, "item":Landroid/widget/TextView;
    :goto_0
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mDateSorter:Landroid/webkit/DateSorter;

    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->groupPositionToBin(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/webkit/DateSorter;->getLabel(I)Ljava/lang/String;

    move-result-object v2

    .line 283
    .local v2, "label":Ljava/lang/String;
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    return-object v1

    .end local v1    # "item":Landroid/widget/TextView;
    .end local v2    # "label":Ljava/lang/String;
    :cond_1
    move-object v1, p3

    .line 280
    check-cast v1, Landroid/widget/TextView;

    .restart local v1    # "item":Landroid/widget/TextView;
    goto :goto_0
.end method

.method getInt(I)I
    .locals 1
    .param p1, "cursorIndex"    # I

    .prologue
    .line 154
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    return v0
.end method

.method getLong(I)J
    .locals 2
    .param p1, "cursorIndex"    # I

    .prologue
    .line 162
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getString(I)Ljava/lang/String;
    .locals 1
    .param p1, "cursorIndex"    # I

    .prologue
    .line 174
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method groupFromChildId(J)I
    .locals 7
    .param p1, "childId"    # J

    .prologue
    .line 182
    const/4 v1, -0x1

    .line 183
    .local v1, "group":I
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v3}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_0
    move v0, v1

    .line 198
    :cond_1
    return v0

    .line 185
    :cond_2
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mIdIndex:I

    invoke-virtual {p0, v3}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->getLong(I)J

    move-result-wide v4

    cmp-long v3, v4, p1

    if-nez v3, :cond_4

    .line 186
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mDateSorter:Landroid/webkit/DateSorter;

    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mDateIndex:I

    invoke-virtual {p0, v4}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Landroid/webkit/DateSorter;->getIndex(J)I

    move-result v0

    .line 189
    .local v0, "bin":I
    const/4 v3, 0x5

    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mNumberOfBins:I

    if-eq v3, v4, :cond_1

    .line 191
    const/4 v1, 0x0

    .line 192
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v0, :cond_0

    .line 193
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mItemMap:[I

    aget v3, v3, v2

    if-eqz v3, :cond_3

    add-int/lit8 v1, v1, 0x1

    .line 192
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 184
    .end local v0    # "bin":I
    .end local v2    # "i":I
    :cond_4
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0
.end method

.method public hasStableIds()Z
    .locals 1

    .prologue
    .line 328
    const/4 v0, 0x1

    return v0
.end method

.method public isChildSelectable(II)Z
    .locals 1
    .param p1, "groupPosition"    # I
    .param p2, "childPosition"    # I

    .prologue
    .line 297
    const/4 v0, 0x1

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .prologue
    .line 354
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method moveCursorToChildPosition(II)Z
    .locals 3
    .param p1, "groupPosition"    # I
    .param p2, "childPosition"    # I

    .prologue
    .line 257
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v2}, Landroid/database/Cursor;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 263
    :goto_0
    return v2

    .line 258
    :cond_0
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->groupPositionToBin(I)I

    move-result p1

    .line 259
    move v1, p2

    .line 260
    .local v1, "index":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-lt v0, p1, :cond_1

    .line 263
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v2, v1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v2

    goto :goto_0

    .line 261
    :cond_1
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mItemMap:[I

    aget v2, v2, v0

    add-int/2addr v1, v2

    .line 260
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method moveCursorToPackedChildPosition(J)Z
    .locals 5
    .param p1, "packedPosition"    # J

    .prologue
    .line 237
    invoke-static {p1, p2}, Landroid/widget/ExpandableListView;->getPackedPositionType(J)I

    move-result v2

    .line 238
    const/4 v3, 0x1

    .line 237
    if-eq v2, v3, :cond_0

    .line 239
    const/4 v2, 0x0

    .line 245
    :goto_0
    return v2

    .line 241
    :cond_0
    invoke-static {p1, p2}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    move-result v1

    .line 243
    .local v1, "groupPosition":I
    invoke-static {p1, p2}, Landroid/widget/ExpandableListView;->getPackedPositionChild(J)I

    move-result v0

    .line 245
    .local v0, "childPosition":I
    invoke-virtual {p0, v1, v0}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->moveCursorToChildPosition(II)Z

    move-result v2

    goto :goto_0
.end method

.method public onGroupCollapsed(I)V
    .locals 0
    .param p1, "groupPosition"    # I

    .prologue
    .line 343
    return-void
.end method

.method public onGroupExpanded(I)V
    .locals 0
    .param p1, "groupPosition"    # I

    .prologue
    .line 340
    return-void
.end method

.method refreshData()V
    .locals 1

    .prologue
    .line 267
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 271
    :goto_0
    return-void

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->requery()Z

    goto :goto_0
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1
    .param p1, "observer"    # Landroid/database/DataSetObserver;

    .prologue
    .line 332
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mObservers:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 333
    return-void
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1
    .param p1, "observer"    # Landroid/database/DataSetObserver;

    .prologue
    .line 336
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->mObservers:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    .line 337
    return-void
.end method
