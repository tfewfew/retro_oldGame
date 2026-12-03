.class Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;
.super Landroid/os/AsyncTask;
.source "swd3eDownloaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UnZipTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field dailog:Landroid/app/ProgressDialog;

.field public hasError:Z

.field final synthetic this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;


# direct methods
.method private constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V
    .locals 1

    .prologue
    .line 1160
    iput-object p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 1162
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->hasError:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;)V
    .locals 0

    .prologue
    .line 1160
    invoke-direct {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    return-void
.end method

.method private copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    .locals 6
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "output"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1237
    const/16 v4, 0x2000

    new-array v0, v4, [B

    .line 1238
    .local v0, "buffer":[B
    const-wide/16 v2, 0x0

    .line 1239
    .local v2, "count":J
    const/4 v1, 0x0

    .line 1240
    .local v1, "n":I
    :goto_0
    const/4 v4, -0x1

    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ne v4, v1, :cond_0

    .line 1244
    return-wide v2

    .line 1241
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {p2, v0, v4, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 1242
    int-to-long v4, v1

    add-long/2addr v2, v4

    goto :goto_0
.end method

.method private createDir(Ljava/io/File;)V
    .locals 3
    .param p1, "dir"    # Ljava/io/File;

    .prologue
    .line 1283
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1289
    :cond_0
    return-void

    .line 1286
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1287
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not create dir "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private unzipEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/lang/String;)V
    .locals 7
    .param p1, "zipfile"    # Ljava/util/zip/ZipFile;
    .param p2, "entry"    # Ljava/util/zip/ZipEntry;
    .param p3, "outputDir"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1249
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1250
    new-instance v4, Ljava/io/File;

    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->createDir(Ljava/io/File;)V

    .line 1280
    :goto_0
    return-void

    .line 1254
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, p3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1255
    .local v2, "outputFile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1256
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->createDir(Ljava/io/File;)V

    .line 1259
    :cond_1
    const-string v4, ""

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Extracting: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1260
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-virtual {p1, p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1261
    .local v1, "inputStream":Ljava/io/BufferedInputStream;
    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 1264
    .local v3, "outputStream":Ljava/io/BufferedOutputStream;
    :try_start_0
    invoke-direct {p0, v1, v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1274
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->flush()V

    .line 1275
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 1276
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    goto :goto_0

    .line 1267
    :catch_0
    move-exception v0

    .line 1269
    .local v0, "e":Ljava/io/IOException;
    :try_start_1
    new-instance v4, Ljava/lang/RuntimeException;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "write error ! : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1272
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v4

    .line 1274
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->flush()V

    .line 1275
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 1276
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    .line 1279
    throw v4
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 14
    .param p1, "params"    # [Ljava/lang/String;

    .prologue
    const/4 v13, 0x0

    const/4 v12, 0x1

    .line 1166
    aget-object v6, p1, v13

    .line 1167
    .local v6, "filePath":Ljava/lang/String;
    aget-object v2, p1, v12

    .line 1169
    .local v2, "destinationPath":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1173
    .local v0, "archive":Ljava/io/File;
    :try_start_0
    new-instance v8, Ljava/util/zip/ZipFile;

    invoke-direct {v8, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1174
    .local v8, "zipfile":Ljava/util/zip/ZipFile;
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->size()I

    move-result v7

    .line 1175
    .local v7, "total":I
    const/4 v1, 0x0

    .line 1176
    .local v1, "count":I
    iget-object v9, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    invoke-virtual {v9, v7}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 1177
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    .local v4, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :goto_0
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v9

    if-nez v9, :cond_0

    .line 1196
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .end local v1    # "count":I
    .end local v4    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v7    # "total":I
    .end local v8    # "zipfile":Ljava/util/zip/ZipFile;
    :goto_1
    return-object v9

    .line 1178
    .restart local v1    # "count":I
    .restart local v4    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v7    # "total":I
    .restart local v8    # "zipfile":Ljava/util/zip/ZipFile;
    :cond_0
    :try_start_1
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 1179
    .local v5, "entry":Ljava/util/zip/ZipEntry;
    invoke-direct {p0, v8, v5, v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->unzipEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 1180
    add-int/lit8 v1, v1, 0x1

    .line 1182
    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Integer;

    const/4 v10, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v9, v10

    invoke-virtual {p0, v9}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->publishProgress([Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 1189
    .end local v1    # "count":I
    .end local v4    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v5    # "entry":Ljava/util/zip/ZipEntry;
    .end local v7    # "total":I
    .end local v8    # "zipfile":Ljava/util/zip/ZipFile;
    :catch_0
    move-exception v3

    .line 1190
    .local v3, "e":Ljava/lang/Exception;
    const-string v9, "LVLDownloader"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Cannot unzip file! "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1191
    iget-object v10, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    iget-object v9, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v9}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v11, 0x7f050082

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v10, v9}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->showAleartDialog(Ljava/lang/String;)V

    .line 1192
    iput-boolean v12, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->hasError:Z

    .line 1193
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    goto :goto_1
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->doInBackground([Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2
    .param p1, "result"    # Ljava/lang/Boolean;

    .prologue
    .line 1213
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 1215
    iget-boolean v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->hasError:Z

    if-eqz v1, :cond_0

    .line 1217
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$0(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    .line 1227
    :goto_0
    return-void

    .line 1222
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-static {v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->access$1(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1223
    :catch_0
    move-exception v0

    .line 1225
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .prologue
    .line 1200
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    .line 1201
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 1202
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05006b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 1203
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050076

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->this$0:Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05007a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1204
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 1206
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1207
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 1208
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 1209
    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .locals 2
    .param p1, "progresses"    # [Ljava/lang/Integer;

    .prologue
    .line 1231
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->dailog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 1233
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 1234
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
