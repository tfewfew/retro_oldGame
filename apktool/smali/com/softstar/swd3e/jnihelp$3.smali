.class Lcom/softstar/swd3e/jnihelp$3;
.super Ljava/lang/Object;
.source "jnihelp.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/jnihelp;->OpenGameOptionMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 419
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 12
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    .line 425
    sget-object v0, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 426
    .local v0, "SourcePath":Ljava/lang/String;
    const-string v1, ""

    .line 428
    .local v1, "TargetPath":Ljava/lang/String;
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->access$1()I

    move-result v9

    if-nez v9, :cond_1

    sget v9, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    if-eqz v9, :cond_1

    .line 430
    new-instance v9, Ljava/lang/StringBuilder;

    sget-object v10, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, "/Save"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 431
    const/4 v8, 0x0

    .line 462
    .local v8, "newsavePlace":I
    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 463
    .local v3, "dir":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_5

    .line 465
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v9

    if-nez v9, :cond_5

    .line 467
    const v9, 0x7f050081

    const v10, 0x7f050082

    invoke-static {v9, v10}, Lcom/softstar/swd3e/jnihelp;->showAleartDialog(II)V

    .line 491
    .end local v3    # "dir":Ljava/io/File;
    .end local v8    # "newsavePlace":I
    :cond_0
    :goto_1
    return-void

    .line 433
    :cond_1
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->access$1()I

    move-result v9

    const/4 v10, 0x1

    if-ne v9, v10, :cond_3

    sget v9, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    const/4 v10, 0x2

    if-eq v9, v10, :cond_3

    .line 435
    new-instance v9, Ljava/lang/StringBuilder;

    sget-object v10, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v10}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 436
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 437
    .restart local v3    # "dir":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_2

    .line 439
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v9

    if-nez v9, :cond_2

    .line 441
    const v9, 0x7f050081

    const v10, 0x7f050082

    invoke-static {v9, v10}, Lcom/softstar/swd3e/jnihelp;->showAleartDialog(II)V

    goto :goto_1

    .line 445
    :cond_2
    const/4 v3, 0x0

    .line 446
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, "/Save"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 447
    const/4 v8, 0x2

    .line 448
    .restart local v8    # "newsavePlace":I
    goto :goto_0

    .line 449
    .end local v3    # "dir":Ljava/io/File;
    .end local v8    # "newsavePlace":I
    :cond_3
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->access$1()I

    move-result v9

    const/4 v10, 0x2

    if-lt v9, v10, :cond_0

    sget v9, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    const/4 v10, 0x1

    if-eq v9, v10, :cond_0

    .line 451
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    invoke-static {v9, v10, v11}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v7

    .line 452
    .local v7, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x1

    if-ge v9, v10, :cond_4

    .line 454
    const v9, 0x7f050081

    const v10, 0x7f050082

    invoke-static {v9, v10}, Lcom/softstar/swd3e/jnihelp;->showAleartDialog(II)V

    goto/16 :goto_1

    .line 457
    :cond_4
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->access$1()I

    move-result v9

    add-int/lit8 v9, v9, -0x2

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "/Save"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 458
    const/4 v8, 0x1

    .line 459
    .restart local v8    # "newsavePlace":I
    goto/16 :goto_0

    .line 471
    .end local v7    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v3    # "dir":Ljava/io/File;
    :cond_5
    const/4 v3, 0x0

    .line 474
    :try_start_0
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v11, 0x0

    invoke-static {v9, v10, v11}, Lcom/softstar/swd3e/jnihelp;->copyDirectory(Ljava/io/File;Ljava/io/File;Z)V

    .line 477
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 478
    .end local v3    # "dir":Ljava/io/File;
    .local v4, "dir":Ljava/io/File;
    :try_start_1
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_6

    .line 479
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    .line 480
    .local v2, "children":[Ljava/lang/String;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2
    array-length v9, v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    if-lt v6, v9, :cond_7

    .line 488
    .end local v2    # "children":[Ljava/lang/String;
    .end local v6    # "i":I
    :cond_6
    sput-object v1, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 489
    sput v8, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    .line 490
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    goto/16 :goto_1

    .line 481
    .restart local v2    # "children":[Ljava/lang/String;
    .restart local v6    # "i":I
    :cond_7
    :try_start_2
    new-instance v9, Ljava/io/File;

    aget-object v10, v2, v6

    invoke-direct {v9, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->delete()Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 480
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 484
    .end local v2    # "children":[Ljava/lang/String;
    .end local v4    # "dir":Ljava/io/File;
    .end local v6    # "i":I
    .restart local v3    # "dir":Ljava/io/File;
    :catch_0
    move-exception v5

    .line 485
    .local v5, "e":Ljava/io/IOException;
    :goto_3
    const v9, 0x7f050081

    const v10, 0x7f050082

    invoke-static {v9, v10}, Lcom/softstar/swd3e/jnihelp;->showAleartDialog(II)V

    goto/16 :goto_1

    .line 484
    .end local v3    # "dir":Ljava/io/File;
    .end local v5    # "e":Ljava/io/IOException;
    .restart local v4    # "dir":Ljava/io/File;
    :catch_1
    move-exception v5

    move-object v3, v4

    .end local v4    # "dir":Ljava/io/File;
    .restart local v3    # "dir":Ljava/io/File;
    goto :goto_3
.end method
