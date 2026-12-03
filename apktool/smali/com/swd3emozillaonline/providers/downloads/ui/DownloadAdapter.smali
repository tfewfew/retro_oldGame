.class public Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;
.super Landroid/widget/CursorAdapter;
.source "DownloadAdapter.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mCurrentBytesColumnId:I

.field private mCursor:Landroid/database/Cursor;

.field private final mDateColumnId:I

.field private mDateFormat:Ljava/text/DateFormat;

.field private mDownloadSelectionListener:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;

.field private final mIdColumnId:I

.field private final mMediaTypeColumnId:I

.field private final mReasonColumnId:I

.field private mResources:Landroid/content/res/Resources;

.field private final mStatusColumnId:I

.field private mTimeFormat:Ljava/text/DateFormat;

.field private final mTitleColumnId:I

.field private final mTotalBytesColumnId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "selectionListener"    # Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;

    .prologue
    const/4 v1, 0x3

    .line 69
    invoke-direct {p0, p1, p2}, Landroid/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 70
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mContext:Landroid/content/Context;

    .line 71
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    .line 72
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mResources:Landroid/content/res/Resources;

    .line 73
    iput-object p3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mDownloadSelectionListener:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;

    .line 74
    invoke-static {v1}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mDateFormat:Ljava/text/DateFormat;

    .line 75
    invoke-static {v1}, Ljava/text/DateFormat;->getTimeInstance(I)Ljava/text/DateFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mTimeFormat:Ljava/text/DateFormat;

    .line 77
    const-string v0, "_id"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mIdColumnId:I

    .line 79
    const-string v0, "title"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 78
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mTitleColumnId:I

    .line 81
    const-string v0, "status"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 80
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mStatusColumnId:I

    .line 83
    const-string v0, "reason"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 82
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mReasonColumnId:I

    .line 85
    const-string v0, "total_size"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 84
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mTotalBytesColumnId:I

    .line 87
    const-string v0, "bytes_so_far"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 86
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCurrentBytesColumnId:I

    .line 89
    const-string v0, "media_type"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 88
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mMediaTypeColumnId:I

    .line 91
    const-string v0, "last_modified_timestamp"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 90
    iput v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mDateColumnId:I

    .line 92
    return-void
.end method

.method private getDateString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 150
    new-instance v0, Ljava/util/Date;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    iget v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mDateColumnId:I

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 151
    .local v0, "date":Ljava/util/Date;
    invoke-direct {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->getStartOfToday()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 152
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mDateFormat:Ljava/text/DateFormat;

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 154
    :goto_0
    return-object v1

    :cond_0
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mTimeFormat:Ljava/text/DateFormat;

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method private getSizeText(J)Ljava/lang/String;
    .locals 5
    .param p1, "totalBytes"    # J

    .prologue
    .line 175
    const-string v0, ""

    .line 176
    .local v0, "sizeText":Ljava/lang/String;
    const-wide/16 v2, 0x0

    cmp-long v1, p1, v2

    if-ltz v1, :cond_0

    .line 177
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mContext:Landroid/content/Context;

    invoke-static {v1, p1, p2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    .line 179
    :cond_0
    return-object v0
.end method

.method private getStartOfToday()Ljava/util/Date;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 159
    new-instance v0, Ljava/util/GregorianCalendar;

    invoke-direct {v0}, Ljava/util/GregorianCalendar;-><init>()V

    .line 160
    .local v0, "today":Ljava/util/Calendar;
    const/16 v1, 0xb

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 161
    const/16 v1, 0xc

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 162
    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 163
    const/16 v1, 0xe

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 164
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    return-object v1
.end method

.method private getStatusStringId(I)I
    .locals 4
    .param p1, "status"    # I

    .prologue
    .line 183
    sparse-switch p1, :sswitch_data_0

    .line 201
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown status: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 202
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mStatusColumnId:I

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 201
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 185
    :sswitch_0
    const v0, 0x7f050055

    .line 198
    :goto_0
    return v0

    .line 188
    :sswitch_1
    const v0, 0x7f050054

    goto :goto_0

    .line 192
    :sswitch_2
    const v0, 0x7f050052

    goto :goto_0

    .line 195
    :sswitch_3
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mReasonColumnId:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 196
    const v0, 0x7f050051

    goto :goto_0

    .line 198
    :cond_0
    const v0, 0x7f050053

    goto :goto_0

    .line 183
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x2 -> :sswitch_2
        0x4 -> :sswitch_3
        0x8 -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method

.method private retrieveAndSetIcon(Landroid/view/View;)V
    .locals 10
    .param p1, "convertView"    # Landroid/view/View;

    .prologue
    const/4 v9, 0x0

    .line 206
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    iget v7, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mMediaTypeColumnId:I

    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 208
    .local v4, "mediaType":Ljava/lang/String;
    const v6, 0x7f0b002b

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 207
    check-cast v1, Landroid/widget/ImageView;

    .line 209
    .local v1, "iconView":Landroid/widget/ImageView;
    const/4 v6, 0x4

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 211
    if-nez v4, :cond_0

    .line 228
    :goto_0
    return-void

    .line 215
    :cond_0
    new-instance v2, Landroid/content/Intent;

    const-string v6, "android.intent.action.VIEW"

    invoke-direct {v2, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 216
    .local v2, "intent":Landroid/content/Intent;
    const-string v6, "file"

    const-string v7, ""

    const/4 v8, 0x0

    invoke-static {v6, v7, v8}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v2, v6, v4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 217
    iget-object v6, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 219
    .local v5, "pm":Landroid/content/pm/PackageManager;
    const/high16 v6, 0x10000

    .line 218
    invoke-virtual {v5, v2, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 220
    .local v3, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-eqz v6, :cond_1

    .line 224
    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v6, v5}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 225
    .local v0, "icon":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 227
    .end local v0    # "icon":Landroid/graphics/drawable/Drawable;
    :cond_1
    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0
.end method

.method private setTextForView(Landroid/view/View;ILjava/lang/String;)V
    .locals 1
    .param p1, "parent"    # Landroid/view/View;
    .param p2, "textViewId"    # I
    .param p3, "text"    # Ljava/lang/String;

    .prologue
    .line 231
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 232
    .local v0, "view":Landroid/widget/TextView;
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;)V
    .locals 17
    .param p1, "convertView"    # Landroid/view/View;

    .prologue
    .line 102
    move-object/from16 v0, p1

    instance-of v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem;

    if-nez v14, :cond_0

    .line 147
    :goto_0
    return-void

    .line 106
    :cond_0
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    move-object/from16 v0, p0

    iget v15, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mIdColumnId:I

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .local v6, "downloadId":J
    move-object/from16 v14, p1

    .line 107
    check-cast v14, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem;

    invoke-virtual {v14, v6, v7}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem;->setDownloadId(J)V

    .line 110
    invoke-direct/range {p0 .. p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->retrieveAndSetIcon(Landroid/view/View;)V

    .line 112
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    move-object/from16 v0, p0

    iget v15, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mTitleColumnId:I

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 113
    .local v11, "title":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    move-object/from16 v0, p0

    iget v15, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mTotalBytesColumnId:I

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 114
    .local v12, "totalBytes":J
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    move-object/from16 v0, p0

    iget v15, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCurrentBytesColumnId:I

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 115
    .local v4, "currentBytes":J
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mCursor:Landroid/database/Cursor;

    move-object/from16 v0, p0

    iget v15, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mStatusColumnId:I

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    .line 117
    .local v10, "status":I
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_1

    .line 118
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mResources:Landroid/content/res/Resources;

    const v15, 0x7f05004e

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 120
    :cond_1
    const v14, 0x7f0b002c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v14, v11}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->setTextForView(Landroid/view/View;ILjava/lang/String;)V

    .line 122
    move-object/from16 v0, p0

    invoke-virtual {v0, v12, v13, v4, v5}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->getProgressValue(JJ)I

    move-result v8

    .line 124
    .local v8, "progress":I
    const/4 v14, 0x1

    if-ne v10, v14, :cond_4

    const/4 v3, 0x1

    .line 126
    .local v3, "indeterminate":Z
    :goto_1
    const v14, 0x7f0b002d

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 125
    check-cast v9, Landroid/widget/ProgressBar;

    .line 127
    .local v9, "progressBar":Landroid/widget/ProgressBar;
    invoke-virtual {v9, v3}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 128
    if-nez v3, :cond_2

    .line 129
    invoke-virtual {v9, v8}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 131
    :cond_2
    const/16 v14, 0x10

    if-eq v10, v14, :cond_3

    .line 132
    const/16 v14, 0x8

    if-ne v10, v14, :cond_5

    .line 133
    :cond_3
    const/16 v14, 0x8

    invoke-virtual {v9, v14}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 138
    :goto_2
    const v14, 0x7f0b0030

    move-object/from16 v0, p0

    invoke-direct {v0, v12, v13}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->getSizeText(J)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v14, v15}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->setTextForView(Landroid/view/View;ILjava/lang/String;)V

    .line 139
    const v14, 0x7f0b002f

    .line 140
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mResources:Landroid/content/res/Resources;

    move-object/from16 v0, p0

    invoke-direct {v0, v10}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->getStatusStringId(I)I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 139
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v14, v15}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->setTextForView(Landroid/view/View;ILjava/lang/String;)V

    .line 141
    const v14, 0x7f0b002e

    invoke-direct/range {p0 .. p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->getDateString()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v14, v15}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->setTextForView(Landroid/view/View;ILjava/lang/String;)V

    .line 144
    const v14, 0x7f0b002a

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 143
    check-cast v2, Landroid/widget/CheckBox;

    .line 145
    .local v2, "checkBox":Landroid/widget/CheckBox;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mDownloadSelectionListener:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;

    .line 146
    invoke-interface {v14, v6, v7}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;->isDownloadSelected(J)Z

    move-result v14

    .line 145
    invoke-virtual {v2, v14}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto/16 :goto_0

    .line 124
    .end local v2    # "checkBox":Landroid/widget/CheckBox;
    .end local v3    # "indeterminate":Z
    .end local v9    # "progressBar":Landroid/widget/ProgressBar;
    :cond_4
    const/4 v3, 0x0

    goto :goto_1

    .line 135
    .restart local v3    # "indeterminate":Z
    .restart local v9    # "progressBar":Landroid/widget/ProgressBar;
    :cond_5
    const/4 v14, 0x0

    invoke-virtual {v9, v14}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_2
.end method

.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 244
    invoke-virtual {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->bindView(Landroid/view/View;)V

    .line 245
    return-void
.end method

.method public getProgressValue(JJ)I
    .locals 3
    .param p1, "totalBytes"    # J
    .param p3, "currentBytes"    # J

    .prologue
    .line 168
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    .line 169
    const/4 v0, 0x0

    .line 171
    :goto_0
    return v0

    :cond_0
    const-wide/16 v0, 0x64

    mul-long/2addr v0, p3

    div-long/2addr v0, p1

    long-to-int v0, v0

    goto :goto_0
.end method

.method public newView()Landroid/view/View;
    .locals 4

    .prologue
    .line 95
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 96
    const v2, 0x7f030002

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 95
    check-cast v0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem;

    .line 97
    .local v0, "view":Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem;
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->mDownloadSelectionListener:Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;

    invoke-virtual {v0, v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem;->setSelectListener(Lcom/swd3emozillaonline/providers/downloads/ui/DownloadItem$DownloadSelectListener;)V

    .line 98
    return-object v0
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 239
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/ui/DownloadAdapter;->newView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method
