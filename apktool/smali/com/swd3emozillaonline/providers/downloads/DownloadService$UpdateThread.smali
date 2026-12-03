.class Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;
.super Ljava/lang/Thread;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UpdateThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;


# direct methods
.method public constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V
    .locals 1

    .prologue
    .line 167
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    .line 168
    const-string v0, "Download Service"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 169
    return-void
.end method

.method private scheduleAlarm(J)V
    .locals 7
    .param p1, "wakeUp"    # J

    .prologue
    const/4 v6, 0x0

    .line 270
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    const-string v3, "alarm"

    invoke-virtual {v2, v3}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 271
    .local v0, "alarms":Landroid/app/AlarmManager;
    if-nez v0, :cond_0

    .line 272
    const-string v2, "DownloadManager"

    const-string v3, "couldn\'t get alarm manager"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    :goto_0
    return-void

    .line 276
    :cond_0
    sget-boolean v2, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v2, :cond_1

    .line 277
    const-string v2, "DownloadManager"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "scheduling retry in "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.DOWNLOAD_WAKEUP"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 281
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-virtual {v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 282
    const-class v3, Lcom/swd3emozillaonline/providers/downloads/DownloadReceiver;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 281
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 284
    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    iget-object v2, v2, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v2}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->currentTimeMillis()J

    move-result-wide v2

    add-long/2addr v2, p1

    .line 285
    iget-object v4, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    .line 286
    const/high16 v5, 0x40000000    # 2.0f

    .line 285
    invoke-static {v4, v6, v1, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 283
    invoke-virtual {v0, v6, v2, v3, v4}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 24

    .prologue
    .line 172
    const/16 v4, 0xa

    invoke-static {v4}, Landroid/os/Process;->setThreadPriority(I)V

    .line 174
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$1(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V

    .line 175
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$2(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)V

    .line 177
    const/16 v16, 0x0

    .line 180
    .local v16, "keepService":Z
    const-wide v22, 0x7fffffffffffffffL

    .line 182
    .local v22, "wakeUp":J
    :cond_0
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    monitor-enter v5

    .line 183
    :try_start_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    iget-object v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mUpdateThread:Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;

    move-object/from16 v0, p0

    if-eq v4, v0, :cond_1

    .line 184
    new-instance v4, Ljava/lang/IllegalStateException;

    .line 185
    const-string v6, "multiple UpdateThreads in DownloadService"

    .line 184
    invoke-direct {v4, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 182
    :catchall_0
    move-exception v4

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4

    .line 187
    :cond_1
    :try_start_1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$3(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 188
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    const/4 v6, 0x0

    iput-object v6, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mUpdateThread:Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;

    .line 189
    if-nez v16, :cond_2

    .line 190
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-virtual {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->stopSelf()V

    .line 192
    :cond_2
    const-wide v6, 0x7fffffffffffffffL

    cmp-long v4, v22, v6

    if-eqz v4, :cond_3

    .line 193
    move-object/from16 v0, p0

    move-wide/from16 v1, v22

    invoke-direct {v0, v1, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->scheduleAlarm(J)V

    .line 195
    :cond_3
    monitor-exit v5

    return-void

    .line 197
    :cond_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    const/4 v6, 0x0

    invoke-static {v4, v6}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$4(Lcom/swd3emozillaonline/providers/downloads/DownloadService;Z)V

    .line 182
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 200
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    iget-object v4, v4, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->mSystemFacade:Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    invoke-interface {v4}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->currentTimeMillis()J

    move-result-wide v20

    .line 201
    .local v20, "now":J
    const/16 v16, 0x0

    .line 202
    const-wide v22, 0x7fffffffffffffffL

    .line 203
    new-instance v14, Ljava/util/HashSet;

    .line 204
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$5(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    .line 203
    invoke-direct {v14, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 206
    .local v14, "idsNoLongerInDatabase":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-virtual {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 207
    sget-object v5, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 208
    const/4 v9, 0x0

    .line 206
    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    .line 209
    .local v10, "cursor":Landroid/database/Cursor;
    if-eqz v10, :cond_0

    .line 213
    :try_start_2
    new-instance v17, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;

    .line 214
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-virtual {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 213
    move-object/from16 v0, v17

    invoke-direct {v0, v4, v10}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;-><init>(Landroid/content/ContentResolver;Landroid/database/Cursor;)V

    .line 215
    .local v17, "reader":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;
    const-string v4, "_id"

    invoke-interface {v10, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    .line 217
    .local v11, "idColumn":I
    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    invoke-interface {v10}, Landroid/database/Cursor;->isAfterLast()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-result v4

    if-eqz v4, :cond_7

    .line 238
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 241
    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_c

    .line 248
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$5(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_d

    .line 255
    :goto_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$9(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$5(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadNotification;->updateNotification(Ljava/util/Collection;)V

    .line 260
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$5(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_6
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 261
    .local v15, "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    iget-boolean v5, v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDeleted:Z

    if-eqz v5, :cond_6

    .line 262
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-virtual {v5}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    iget-wide v6, v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mId:J

    .line 263
    iget-object v8, v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mFileName:Ljava/lang/String;

    iget-object v9, v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mMimeType:Ljava/lang/String;

    .line 262
    invoke-static {v5, v6, v7, v8, v9}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->deleteFile(Landroid/content/ContentResolver;JLjava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 219
    .end local v15    # "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    :cond_7
    :try_start_3
    invoke-interface {v10, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 220
    .local v12, "id":J
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 221
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-static {v4}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$5(Lcom/swd3emozillaonline/providers/downloads/DownloadService;)Ljava/util/Map;

    move-result-object v4

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 222
    .restart local v15    # "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    if-eqz v15, :cond_a

    .line 223
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    move-object/from16 v0, v17

    move-wide/from16 v1, v20

    invoke-static {v4, v0, v15, v1, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$6(Lcom/swd3emozillaonline/providers/downloads/DownloadService;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;J)V

    .line 227
    :goto_4
    invoke-virtual {v15}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->hasCompletionNotification()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 228
    const/16 v16, 0x1

    .line 230
    :cond_8
    move-wide/from16 v0, v20

    invoke-virtual {v15, v0, v1}, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->nextAction(J)J

    move-result-wide v18

    .line 231
    .local v18, "next":J
    const-wide/16 v4, 0x0

    cmp-long v4, v18, v4

    if-nez v4, :cond_b

    .line 232
    const/16 v16, 0x1

    .line 218
    :cond_9
    :goto_5
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto/16 :goto_0

    .line 237
    .end local v11    # "idColumn":I
    .end local v12    # "id":J
    .end local v15    # "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .end local v17    # "reader":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;
    .end local v18    # "next":J
    :catchall_1
    move-exception v4

    .line 238
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 239
    throw v4

    .line 225
    .restart local v11    # "idColumn":I
    .restart local v12    # "id":J
    .restart local v15    # "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .restart local v17    # "reader":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;
    :cond_a
    :try_start_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    move-object/from16 v0, v17

    move-wide/from16 v1, v20

    invoke-static {v4, v0, v1, v2}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$7(Lcom/swd3emozillaonline/providers/downloads/DownloadService;Lcom/swd3emozillaonline/providers/downloads/DownloadInfo$Reader;J)Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-result-object v15

    goto :goto_4

    .line 233
    .restart local v18    # "next":J
    :cond_b
    const-wide/16 v4, 0x0

    cmp-long v4, v18, v4

    if-lez v4, :cond_9

    cmp-long v4, v18, v22

    if-gez v4, :cond_9

    .line 234
    move-wide/from16 v22, v18

    goto :goto_5

    .line 241
    .end local v12    # "id":J
    .end local v15    # "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    .end local v18    # "next":J
    :cond_c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    .line 242
    .local v12, "id":Ljava/lang/Long;
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/swd3emozillaonline/providers/downloads/DownloadService$UpdateThread;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadService;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v5, v6, v7}, Lcom/swd3emozillaonline/providers/downloads/DownloadService;->access$8(Lcom/swd3emozillaonline/providers/downloads/DownloadService;J)V

    goto/16 :goto_1

    .line 248
    .end local v12    # "id":Ljava/lang/Long;
    :cond_d
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;

    .line 249
    .restart local v15    # "info":Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;
    iget-boolean v5, v15, Lcom/swd3emozillaonline/providers/downloads/DownloadInfo;->mDeleted:Z

    if-eqz v5, :cond_5

    .line 250
    const/16 v16, 0x1

    .line 251
    goto/16 :goto_2
.end method
