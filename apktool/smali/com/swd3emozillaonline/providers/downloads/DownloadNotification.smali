.class Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;
.super Ljava/lang/Object;
.source "DownloadNotification.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;
    }
.end annotation


# static fields
.field static final LOGTAG:Ljava/lang/String; = "DownloadNotification"

.field static final WHERE_COMPLETED:Ljava/lang/String; = "status >= \'200\' AND visibility == \'1\'"

.field static final WHERE_RUNNING:Ljava/lang/String; = "(status >= \'100\') AND (status <= \'199\') AND (visibility IS NULL OR visibility == \'0\' OR visibility == \'1\')"


# instance fields
.field mContext:Landroid/content/Context;

.field mNotifications:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;",
            ">;"
        }
    .end annotation
.end field

.field private mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "systemFacade"    # Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .prologue
    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    .line 101
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .line 102
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mNotifications:Ljava/util/HashMap;

    .line 103
    return-void
.end method

.method private getDownloadingText(JJ)Ljava/lang/String;
    .locals 7
    .param p1, "totalBytes"    # J
    .param p3, "currentBytes"    # J

    .prologue
    .line 274
    const-wide/16 v4, 0x0

    cmp-long v3, p1, v4

    if-gtz v3, :cond_0

    .line 275
    const-string v3, ""

    .line 281
    :goto_0
    return-object v3

    .line 277
    :cond_0
    const-wide/16 v4, 0x64

    mul-long/2addr v4, p3

    div-long v0, v4, p1

    .line 278
    .local v0, "progress":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 279
    .local v2, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 280
    const/16 v3, 0x25

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 281
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0
.end method

.method private isActiveAndVisible(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)Z
    .locals 2
    .param p1, "download"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .prologue
    .line 261
    const/16 v0, 0x64

    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    if-gt v0, v1, :cond_0

    iget v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_0

    .line 262
    iget v0, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mVisibility:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 261
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isCompleteAndVisible(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)Z
    .locals 3
    .param p1, "download"    # Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .prologue
    const/4 v0, 0x1

    .line 266
    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_0

    .line 267
    iget v1, p1, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mVisibility:I

    if-ne v1, v0, :cond_0

    .line 266
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private updateActiveNotification(Ljava/util/Collection;)V
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 115
    .local p1, "downloads":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;>;"
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mNotifications:Ljava/util/HashMap;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Ljava/util/HashMap;->clear()V

    .line 116
    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :cond_0
    :goto_0
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-nez v22, :cond_1

    .line 150
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mNotifications:Ljava/util/HashMap;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v21

    invoke-interface/range {v21 .. v21}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_1
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-nez v21, :cond_5

    .line 208
    return-void

    .line 116
    :cond_1
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 117
    .local v12, "download":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    move-object/from16 v0, p0

    invoke-direct {v0, v12}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->isActiveAndVisible(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)Z

    move-result v22

    if-eqz v22, :cond_0

    .line 120
    iget-object v0, v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mPackage:Ljava/lang/String;

    move-object/from16 v20, v0

    .line 121
    .local v20, "packageName":Ljava/lang/String;
    iget-wide v10, v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTotalBytes:J

    .line 122
    .local v10, "max":J
    iget-wide v8, v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mCurrentBytes:J

    .line 123
    .local v8, "progress":J
    iget-wide v0, v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    move-wide/from16 v16, v0

    .line 124
    .local v16, "id":J
    iget-object v7, v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTitle:Ljava/lang/String;

    .line 125
    .local v7, "title":Ljava/lang/String;
    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v22

    if-nez v22, :cond_3

    .line 126
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v22}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v22

    .line 127
    const v23, 0x7f050041

    .line 126
    invoke-virtual/range {v22 .. v23}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 131
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mNotifications:Ljava/util/HashMap;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_4

    .line 132
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mNotifications:Ljava/util/HashMap;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;

    .line 133
    .local v6, "item":Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;
    invoke-virtual/range {v6 .. v11}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->addItem(Ljava/lang/String;JJ)V

    .line 142
    :goto_2
    iget v0, v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    move/from16 v22, v0

    const/16 v23, 0xc4

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_0

    .line 143
    iget-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mPausedText:Ljava/lang/String;

    move-object/from16 v22, v0

    if-nez v22, :cond_0

    .line 144
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v22}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v22

    .line 145
    const v23, 0x7f050044

    .line 144
    invoke-virtual/range {v22 .. v23}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v22

    iput-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mPausedText:Ljava/lang/String;

    goto/16 :goto_0

    .line 135
    .end local v6    # "item":Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;
    :cond_4
    new-instance v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;

    invoke-direct {v6}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;-><init>()V

    .line 136
    .restart local v6    # "item":Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;
    move-wide/from16 v0, v16

    long-to-int v0, v0

    move/from16 v22, v0

    move/from16 v0, v22

    iput v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mId:I

    .line 137
    move-object/from16 v0, v20

    iput-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mPackageName:Ljava/lang/String;

    .line 138
    iget-object v0, v12, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDescription:Ljava/lang/String;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    iput-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mDescription:Ljava/lang/String;

    .line 139
    invoke-virtual/range {v6 .. v11}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->addItem(Ljava/lang/String;JJ)V

    .line 140
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mNotifications:Ljava/util/HashMap;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v20

    invoke-virtual {v0, v1, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 150
    .end local v6    # "item":Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;
    .end local v7    # "title":Ljava/lang/String;
    .end local v8    # "progress":J
    .end local v10    # "max":J
    .end local v12    # "download":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .end local v16    # "id":J
    .end local v20    # "packageName":Ljava/lang/String;
    :cond_5
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;

    .line 152
    .restart local v6    # "item":Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;
    new-instance v19, Landroid/app/Notification;

    invoke-direct/range {v19 .. v19}, Landroid/app/Notification;-><init>()V

    .line 154
    .local v19, "n":Landroid/app/Notification;
    iget-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mPausedText:Ljava/lang/String;

    move-object/from16 v21, v0

    if-eqz v21, :cond_8

    const/4 v14, 0x1

    .line 155
    .local v14, "hasPausedText":Z
    :goto_3
    const v15, 0x1080081

    .line 156
    .local v15, "iconResource":I
    if-eqz v14, :cond_6

    .line 157
    const v15, 0x108008a

    .line 159
    :cond_6
    move-object/from16 v0, v19

    iput v15, v0, Landroid/app/Notification;->icon:I

    .line 161
    move-object/from16 v0, v19

    iget v0, v0, Landroid/app/Notification;->flags:I

    move/from16 v21, v0

    or-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    move-object/from16 v1, v19

    iput v0, v1, Landroid/app/Notification;->flags:I

    .line 164
    new-instance v13, Landroid/widget/RemoteViews;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v21

    .line 165
    const v23, 0x7f030006

    .line 164
    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-direct {v13, v0, v1}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 166
    .local v13, "expandedView":Landroid/widget/RemoteViews;
    new-instance v7, Ljava/lang/StringBuilder;

    iget-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTitles:[Ljava/lang/String;

    move-object/from16 v21, v0

    const/16 v23, 0x0

    aget-object v21, v21, v23

    move-object/from16 v0, v21

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 167
    .local v7, "title":Ljava/lang/StringBuilder;
    iget v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTitleCount:I

    move/from16 v21, v0

    const/16 v23, 0x1

    move/from16 v0, v21

    move/from16 v1, v23

    if-le v0, v1, :cond_9

    .line 168
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    move-object/from16 v21, v0

    const v23, 0x7f050042

    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    iget-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTitles:[Ljava/lang/String;

    move-object/from16 v21, v0

    const/16 v23, 0x1

    aget-object v21, v21, v23

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    iget v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTitleCount:I

    move/from16 v21, v0

    move/from16 v0, v21

    move-object/from16 v1, v19

    iput v0, v1, Landroid/app/Notification;->number:I

    .line 171
    iget v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTitleCount:I

    move/from16 v21, v0

    const/16 v23, 0x2

    move/from16 v0, v21

    move/from16 v1, v23

    if-le v0, v1, :cond_7

    .line 172
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    move-object/from16 v21, v0

    const v23, 0x7f050043

    .line 173
    const/16 v24, 0x1

    move/from16 v0, v24

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    iget v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTitleCount:I

    move/from16 v26, v0

    add-int/lit8 v26, v26, -0x2

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    aput-object v26, v24, v25

    .line 172
    move-object/from16 v0, v21

    move/from16 v1, v23

    move-object/from16 v2, v24

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    :cond_7
    :goto_4
    const v21, 0x7f0b0038

    move/from16 v0, v21

    invoke-virtual {v13, v0, v7}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 181
    if-eqz v14, :cond_a

    .line 182
    const v21, 0x7f0b003a

    const/16 v23, 0x8

    move/from16 v0, v21

    move/from16 v1, v23

    invoke-virtual {v13, v0, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 183
    const v21, 0x7f0b003b

    iget-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mPausedText:Ljava/lang/String;

    move-object/from16 v23, v0

    move/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v13, v0, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 191
    :goto_5
    const v21, 0x7f0b0037

    .line 192
    iget-wide v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTotalTotal:J

    move-wide/from16 v24, v0

    iget-wide v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTotalCurrent:J

    move-wide/from16 v26, v0

    move-object/from16 v0, p0

    move-wide/from16 v1, v24

    move-wide/from16 v3, v26

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->getDownloadingText(JJ)Ljava/lang/String;

    move-result-object v23

    .line 191
    move/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v13, v0, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 193
    const v21, 0x7f0b0036

    move/from16 v0, v21

    invoke-virtual {v13, v0, v15}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 194
    move-object/from16 v0, v19

    iput-object v13, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 196
    new-instance v18, Landroid/content/Intent;

    const-string v21, "android.intent.action.DOWNLOAD_LIST"

    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 197
    .local v18, "intent":Landroid/content/Intent;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v21

    .line 198
    const-class v23, Lcom/swd3emozillaonline/providers/downloads/DownloadReceiver;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v23

    .line 197
    move-object/from16 v0, v18

    move-object/from16 v1, v21

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 200
    sget-object v21, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    iget v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mId:I

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-long v0, v0

    move-wide/from16 v24, v0

    move-object/from16 v0, v21

    move-wide/from16 v1, v24

    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v21

    .line 199
    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 201
    const-string v23, "multiple"

    iget v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTitleCount:I

    move/from16 v21, v0

    const/16 v24, 0x1

    move/from16 v0, v21

    move/from16 v1, v24

    if-le v0, v1, :cond_c

    const/16 v21, 0x1

    :goto_6
    move-object/from16 v0, v18

    move-object/from16 v1, v23

    move/from16 v2, v21

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 203
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    move-object/from16 v21, v0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v23

    move-object/from16 v2, v18

    move/from16 v3, v24

    invoke-static {v0, v1, v2, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v21

    move-object/from16 v0, v21

    move-object/from16 v1, v19

    iput-object v0, v1, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    .line 205
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    move-object/from16 v21, v0

    iget v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mId:I

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-long v0, v0

    move-wide/from16 v24, v0

    move-object/from16 v0, v21

    move-wide/from16 v1, v24

    move-object/from16 v3, v19

    invoke-interface {v0, v1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->postNotification(JLandroid/app/Notification;)V

    goto/16 :goto_1

    .line 154
    .end local v7    # "title":Ljava/lang/StringBuilder;
    .end local v13    # "expandedView":Landroid/widget/RemoteViews;
    .end local v14    # "hasPausedText":Z
    .end local v15    # "iconResource":I
    .end local v18    # "intent":Landroid/content/Intent;
    :cond_8
    const/4 v14, 0x0

    goto/16 :goto_3

    .line 176
    .restart local v7    # "title":Ljava/lang/StringBuilder;
    .restart local v13    # "expandedView":Landroid/widget/RemoteViews;
    .restart local v14    # "hasPausedText":Z
    .restart local v15    # "iconResource":I
    :cond_9
    const v21, 0x7f0b0039

    .line 177
    iget-object v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mDescription:Ljava/lang/String;

    move-object/from16 v23, v0

    .line 176
    move/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v13, v0, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    goto/16 :goto_4

    .line 185
    :cond_a
    const v21, 0x7f0b003b

    const/16 v23, 0x8

    move/from16 v0, v21

    move/from16 v1, v23

    invoke-virtual {v13, v0, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 186
    const v23, 0x7f0b003a

    .line 187
    iget-wide v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTotalTotal:J

    move-wide/from16 v24, v0

    move-wide/from16 v0, v24

    long-to-int v0, v0

    move/from16 v24, v0

    .line 188
    iget-wide v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTotalCurrent:J

    move-wide/from16 v26, v0

    move-wide/from16 v0, v26

    long-to-int v0, v0

    move/from16 v25, v0

    .line 189
    iget-wide v0, v6, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification$NotificationItem;->mTotalTotal:J

    move-wide/from16 v26, v0

    const-wide/16 v28, -0x1

    cmp-long v21, v26, v28

    if-nez v21, :cond_b

    const/16 v21, 0x1

    .line 186
    :goto_7
    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v3, v21

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    goto/16 :goto_5

    .line 189
    :cond_b
    const/16 v21, 0x0

    goto :goto_7

    .line 201
    .restart local v18    # "intent":Landroid/content/Intent;
    :cond_c
    const/16 v21, 0x0

    goto/16 :goto_6
.end method

.method private updateCompletedNotification(Ljava/util/Collection;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p1, "downloads":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;>;"
    const/4 v12, 0x0

    .line 211
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_1

    .line 258
    return-void

    .line 211
    :cond_1
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 212
    .local v2, "download":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    invoke-direct {p0, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->isCompleteAndVisible(Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 216
    new-instance v6, Landroid/app/Notification;

    invoke-direct {v6}, Landroid/app/Notification;-><init>()V

    .line 217
    .local v6, "n":Landroid/app/Notification;
    const v9, 0x1080082

    iput v9, v6, Landroid/app/Notification;->icon:I

    .line 219
    iget-wide v4, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    .line 220
    .local v4, "id":J
    iget-object v7, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mTitle:Ljava/lang/String;

    .line 221
    .local v7, "title":Ljava/lang/String;
    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_3

    .line 222
    :cond_2
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    .line 223
    const v10, 0x7f050041

    .line 222
    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 226
    :cond_3
    sget-object v9, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    invoke-static {v9, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    .line 229
    .local v1, "contentUri":Landroid/net/Uri;
    iget v9, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mStatus:I

    invoke-static {v9}, Lcom/swd3emozillaonline/providers/downloads/Downloads;->isStatusError(I)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 230
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    .line 231
    const v10, 0x7f050001

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 232
    .local v0, "caption":Ljava/lang/String;
    new-instance v3, Landroid/content/Intent;

    const-string v9, "android.intent.action.DOWNLOAD_LIST"

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 242
    .local v3, "intent":Landroid/content/Intent;
    :goto_1
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    .line 243
    const-class v10, Lcom/swd3emozillaonline/providers/downloads/DownloadReceiver;

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    .line 242
    invoke-virtual {v3, v9, v10}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 244
    invoke-virtual {v3, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 246
    iget-wide v10, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mLastMod:J

    iput-wide v10, v6, Landroid/app/Notification;->when:J

    .line 247
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    .line 248
    iget-object v10, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    invoke-static {v10, v12, v3, v12}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v10

    .line 247
    invoke-virtual {v6, v9, v7, v0, v10}, Landroid/app/Notification;->setLatestEventInfo(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 250
    new-instance v3, Landroid/content/Intent;

    .end local v3    # "intent":Landroid/content/Intent;
    const-string v9, "android.intent.action.DOWNLOAD_HIDE"

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 251
    .restart local v3    # "intent":Landroid/content/Intent;
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    .line 252
    const-class v10, Lcom/swd3emozillaonline/providers/downloads/DownloadReceiver;

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    .line 251
    invoke-virtual {v3, v9, v10}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 253
    invoke-virtual {v3, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 254
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    invoke-static {v9, v12, v3, v12}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    iput-object v9, v6, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    .line 256
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    iget-wide v10, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    invoke-interface {v9, v10, v11, v6}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->postNotification(JLandroid/app/Notification;)V

    goto/16 :goto_0

    .line 234
    .end local v0    # "caption":Ljava/lang/String;
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_4
    iget-object v9, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    .line 235
    const/high16 v10, 0x7f050000

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 236
    .restart local v0    # "caption":Ljava/lang/String;
    iget v9, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDestination:I

    if-nez v9, :cond_5

    .line 237
    new-instance v3, Landroid/content/Intent;

    const-string v9, "android.intent.action.DOWNLOAD_OPEN"

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 238
    .restart local v3    # "intent":Landroid/content/Intent;
    goto :goto_1

    .line 239
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_5
    new-instance v3, Landroid/content/Intent;

    const-string v9, "android.intent.action.DOWNLOAD_LIST"

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .restart local v3    # "intent":Landroid/content/Intent;
    goto :goto_1
.end method


# virtual methods
.method public updateNotification(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 109
    .local p1, "downloads":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;>;"
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->updateActiveNotification(Ljava/util/Collection;)V

    .line 110
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->updateCompletedNotification(Ljava/util/Collection;)V

    .line 111
    return-void
.end method
