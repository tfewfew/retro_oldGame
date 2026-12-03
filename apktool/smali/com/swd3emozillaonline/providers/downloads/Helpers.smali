.class public Lcom/swd3emozillaonline/providers/downloads/Helpers;
.super Ljava/lang/Object;
.source "Helpers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;,
        Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;
    }
.end annotation


# static fields
.field private static final CONTENT_DISPOSITION_PATTERN:Ljava/util/regex/Pattern;

.field public static sRandom:Ljava/util/Random;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 43
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-direct {v0, v2, v3}, Ljava/util/Random;-><init>(J)V

    sput-object v0, Lcom/swd3emozillaonline/providers/downloads/Helpers;->sRandom:Ljava/util/Random;

    .line 47
    const-string v0, "attachment;\\s*filename\\s*=\\s*\"([^\"]*)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 46
    sput-object v0, Lcom/swd3emozillaonline/providers/downloads/Helpers;->CONTENT_DISPOSITION_PATTERN:Ljava/util/regex/Pattern;

    .line 47
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method private static checkCanHandleDownload(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mimeType"    # Ljava/lang/String;
    .param p2, "destination"    # I
    .param p3, "isPublicApi"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    const/16 v6, 0x196

    .line 193
    if-eqz p3, :cond_1

    .line 230
    :cond_0
    return-void

    .line 197
    :cond_1
    if-nez p2, :cond_0

    .line 198
    if-nez p1, :cond_2

    .line 199
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    .line 201
    const-string v4, "external download with no mime type not allowed"

    .line 199
    invoke-direct {v3, v6, v4}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v3

    .line 206
    :cond_2
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 215
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 216
    .local v1, "pm":Landroid/content/pm/PackageManager;
    const-string v3, "file"

    const-string v4, ""

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 218
    const/high16 v3, 0x10000

    .line 217
    invoke-virtual {v1, v0, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    .line 220
    .local v2, "ri":Landroid/content/pm/ResolveInfo;
    if-nez v2, :cond_0

    .line 221
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v3, :cond_3

    .line 222
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "no handler found for type "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 222
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    :cond_3
    new-instance v3, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    .line 227
    const-string v4, "no handler found for this download type"

    .line 225
    invoke-direct {v3, v6, v4}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v3
.end method

.method private static chooseExtensionFromFilename(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;
    .locals 6
    .param p0, "mimeType"    # Ljava/lang/String;
    .param p1, "destination"    # I
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "dotIndex"    # I

    .prologue
    .line 413
    const/4 v0, 0x0

    .line 414
    .local v0, "extension":Ljava/lang/String;
    if-eqz p0, :cond_1

    .line 417
    const/16 v3, 0x2e

    invoke-virtual {p2, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 418
    .local v1, "lastDotIndex":I
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v3

    .line 420
    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 419
    invoke-virtual {v3, v4}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 421
    .local v2, "typeFromExt":Ljava/lang/String;
    if-eqz v2, :cond_0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 422
    :cond_0
    const/4 v3, 0x0

    invoke-static {p0, v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->chooseExtensionFromMimeType(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 423
    if-eqz v0, :cond_4

    .line 424
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_1

    .line 425
    const-string v3, "DownloadManager"

    const-string v4, "substituting extension from type"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    .end local v1    # "lastDotIndex":I
    .end local v2    # "typeFromExt":Ljava/lang/String;
    :cond_1
    :goto_0
    if-nez v0, :cond_3

    .line 436
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_2

    .line 437
    const-string v3, "DownloadManager"

    const-string v4, "keeping extension"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    :cond_2
    invoke-virtual {p2, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 441
    :cond_3
    return-object v0

    .line 428
    .restart local v1    # "lastDotIndex":I
    .restart local v2    # "typeFromExt":Ljava/lang/String;
    :cond_4
    sget-boolean v3, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v3, :cond_1

    .line 429
    const-string v3, "DownloadManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "couldn\'t find extension for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 430
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 429
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private static chooseExtensionFromMimeType(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 4
    .param p0, "mimeType"    # Ljava/lang/String;
    .param p1, "useDefaults"    # Z

    .prologue
    .line 372
    const/4 v0, 0x0

    .line 373
    .local v0, "extension":Ljava/lang/String;
    if-eqz p0, :cond_1

    .line 374
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 376
    if-eqz v0, :cond_4

    .line 377
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_0

    .line 378
    const-string v1, "DownloadManager"

    const-string v2, "adding extension from type"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 388
    :cond_1
    :goto_0
    if-nez v0, :cond_3

    .line 389
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "text/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 390
    const-string v1, "text/html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 391
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_2

    .line 392
    const-string v1, "DownloadManager"

    const-string v2, "adding default html extension"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    :cond_2
    const-string v0, ".html"

    .line 408
    :cond_3
    :goto_1
    return-object v0

    .line 382
    :cond_4
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_1

    .line 383
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "couldn\'t find extension for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 384
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 383
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 395
    :cond_5
    if-eqz p1, :cond_3

    .line 396
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_6

    .line 397
    const-string v1, "DownloadManager"

    const-string v2, "adding default text extension"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    :cond_6
    const-string v0, ".txt"

    .line 401
    goto :goto_1

    :cond_7
    if-eqz p1, :cond_3

    .line 402
    sget-boolean v1, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v1, :cond_8

    .line 403
    const-string v1, "DownloadManager"

    const-string v2, "adding default binary extension"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    :cond_8
    const-string v0, ".bin"

    goto :goto_1
.end method

.method private static chooseFilename(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 8
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "hint"    # Ljava/lang/String;
    .param p2, "contentDisposition"    # Ljava/lang/String;
    .param p3, "contentLocation"    # Ljava/lang/String;
    .param p4, "destination"    # I

    .prologue
    const/16 v7, 0x3f

    const/16 v6, 0x2f

    .line 292
    const/4 v2, 0x0

    .line 295
    .local v2, "filename":Ljava/lang/String;
    if-nez v2, :cond_1

    if-eqz p1, :cond_1

    const-string v4, "/"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 296
    sget-boolean v4, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v4, :cond_0

    .line 297
    const-string v4, "DownloadManager"

    const-string v5, "getting filename from hint"

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    :cond_0
    invoke-virtual {p1, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v3, v4, 0x1

    .line 300
    .local v3, "index":I
    if-lez v3, :cond_a

    .line 301
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 309
    .end local v3    # "index":I
    :cond_1
    :goto_0
    if-nez v2, :cond_3

    if-eqz p2, :cond_3

    .line 310
    invoke-static {p2}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->parseContentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 311
    if-eqz v2, :cond_3

    .line 312
    sget-boolean v4, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v4, :cond_2

    .line 313
    const-string v4, "DownloadManager"

    .line 314
    const-string v5, "getting filename from content-disposition"

    .line 313
    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    :cond_2
    invoke-virtual {v2, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v3, v4, 0x1

    .line 317
    .restart local v3    # "index":I
    if-lez v3, :cond_3

    .line 318
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 324
    .end local v3    # "index":I
    :cond_3
    if-nez v2, :cond_5

    if-eqz p3, :cond_5

    .line 325
    invoke-static {p3}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 326
    .local v0, "decodedContentLocation":Ljava/lang/String;
    if-eqz v0, :cond_5

    .line 327
    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 328
    invoke-virtual {v0, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_5

    .line 329
    sget-boolean v4, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v4, :cond_4

    .line 330
    const-string v4, "DownloadManager"

    .line 331
    const-string v5, "getting filename from content-location"

    .line 330
    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    :cond_4
    invoke-virtual {v0, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v3, v4, 0x1

    .line 334
    .restart local v3    # "index":I
    if-lez v3, :cond_b

    .line 335
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 343
    .end local v0    # "decodedContentLocation":Ljava/lang/String;
    .end local v3    # "index":I
    :cond_5
    :goto_1
    if-nez v2, :cond_7

    .line 344
    invoke-static {p0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 345
    .local v1, "decodedUrl":Ljava/lang/String;
    if-eqz v1, :cond_7

    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 346
    invoke-virtual {v1, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_7

    .line 347
    invoke-virtual {v1, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v3, v4, 0x1

    .line 348
    .restart local v3    # "index":I
    if-lez v3, :cond_7

    .line 349
    sget-boolean v4, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v4, :cond_6

    .line 350
    const-string v4, "DownloadManager"

    const-string v5, "getting filename from uri"

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    :cond_6
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 358
    .end local v1    # "decodedUrl":Ljava/lang/String;
    .end local v3    # "index":I
    :cond_7
    if-nez v2, :cond_9

    .line 359
    sget-boolean v4, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v4, :cond_8

    .line 360
    const-string v4, "DownloadManager"

    const-string v5, "using default filename"

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    :cond_8
    const-string v2, "downloadfile"

    .line 365
    :cond_9
    const-string v4, "[^a-zA-Z0-9\\.\\-_]+"

    const-string v5, "_"

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 367
    return-object v2

    .line 303
    .restart local v3    # "index":I
    :cond_a
    move-object v2, p1

    goto/16 :goto_0

    .line 337
    .restart local v0    # "decodedContentLocation":Ljava/lang/String;
    :cond_b
    move-object v2, v0

    goto :goto_1
.end method

.method private static chooseFullPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;
    .locals 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "hint"    # Ljava/lang/String;
    .param p3, "contentDisposition"    # Ljava/lang/String;
    .param p4, "contentLocation"    # Ljava/lang/String;
    .param p5, "mimeType"    # Ljava/lang/String;
    .param p6, "destination"    # I
    .param p7, "contentLength"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    .line 184
    move-object/from16 v0, p5

    move/from16 v1, p6

    move-wide/from16 v2, p7

    invoke-static {p0, v0, v1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->locateDestinationDirectory(Landroid/content/Context;Ljava/lang/String;IJ)Ljava/io/File;

    move-result-object v12

    .line 186
    .local v12, "base":Ljava/io/File;
    invoke-virtual {v12}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    move-object v5, p1

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move/from16 v9, p6

    move-wide/from16 v10, p7

    invoke-static/range {v4 .. v11}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->generateFilePath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private static chooseUniqueFilename(ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 8
    .param p0, "destination"    # I
    .param p1, "filename"    # Ljava/lang/String;
    .param p2, "extension"    # Ljava/lang/String;
    .param p3, "recoveryDir"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    .line 447
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 448
    .local v0, "fullFilename":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    if-nez p3, :cond_0

    move-object v1, v0

    .line 468
    .end local v0    # "fullFilename":Ljava/lang/String;
    .local v1, "fullFilename":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 451
    .end local v1    # "fullFilename":Ljava/lang/String;
    .restart local v0    # "fullFilename":Ljava/lang/String;
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 463
    const/4 v4, 0x1

    .line 464
    .local v4, "sequence":I
    const/4 v3, 0x1

    .local v3, "magnitude":I
    :goto_1
    const v5, 0x3b9aca00

    if-lt v3, v5, :cond_1

    .line 477
    new-instance v5, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    const/16 v6, 0x1ec

    .line 478
    const-string v7, "failed to generate an unused filename on internal download storage"

    .line 477
    invoke-direct {v5, v6, v7}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v5

    .line 465
    :cond_1
    const/4 v2, 0x0

    .local v2, "iteration":I
    :goto_2
    const/16 v5, 0x9

    if-lt v2, v5, :cond_2

    .line 464
    mul-int/lit8 v3, v3, 0xa

    goto :goto_1

    .line 466
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 467
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_3

    move-object v1, v0

    .line 468
    .end local v0    # "fullFilename":Ljava/lang/String;
    .restart local v1    # "fullFilename":Ljava/lang/String;
    goto :goto_0

    .line 470
    .end local v1    # "fullFilename":Ljava/lang/String;
    .restart local v0    # "fullFilename":Ljava/lang/String;
    :cond_3
    sget-boolean v5, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v5, :cond_4

    .line 471
    const-string v5, "DownloadManager"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "file with sequence number "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 472
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " exists"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 471
    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    :cond_4
    sget-object v5, Lcom/swd3emozillaonline/providers/downloads/Helpers;->sRandom:Ljava/util/Random;

    invoke-virtual {v5, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    .line 465
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method static deleteFile(Landroid/content/ContentResolver;JLjava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p0, "resolver"    # Landroid/content/ContentResolver;
    .param p1, "id"    # J
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 781
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 782
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 786
    .end local v1    # "file":Ljava/io/File;
    :goto_0
    sget-object v2, Lcom/swd3emozillaonline/providers/downloads/Downloads;->ALL_DOWNLOADS_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "_id = ? "

    .line 787
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 786
    invoke-virtual {p0, v2, v3, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 788
    return-void

    .line 783
    :catch_0
    move-exception v0

    .line 784
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "DownloadManager"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "file: \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' couldn\'t be deleted"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private static generateFilePath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;
    .locals 7
    .param p0, "basePath"    # Ljava/lang/String;
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentDisposition"    # Ljava/lang/String;
    .param p3, "contentLocation"    # Ljava/lang/String;
    .param p4, "mimeType"    # Ljava/lang/String;
    .param p5, "destination"    # I
    .param p6, "contentLength"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    .line 152
    const/4 v4, 0x0

    invoke-static {p1, v4, p2, p3, p5}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->chooseFilename(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 157
    .local v2, "filename":Ljava/lang/String;
    const/4 v1, 0x0

    .line 158
    .local v1, "extension":Ljava/lang/String;
    const/16 v4, 0x2e

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 159
    .local v0, "dotIndex":I
    if-gez v0, :cond_1

    .line 160
    const/4 v4, 0x1

    invoke-static {p4, v4}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->chooseExtensionFromMimeType(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 167
    :goto_0
    const-string v4, "recovery"

    .line 168
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    .line 170
    .local v3, "recoveryDir":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 172
    sget-boolean v4, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGVV:Z

    if-eqz v4, :cond_0

    .line 173
    const-string v4, "DownloadManager"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "target file: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    :cond_0
    invoke-static {p5, v2, v1, v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->chooseUniqueFilename(ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 162
    .end local v3    # "recoveryDir":Z
    :cond_1
    invoke-static {p4, p5, v2, v0}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->chooseExtensionFromFilename(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 164
    const/4 v4, 0x0

    invoke-virtual {v2, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0
.end method

.method public static generateSaveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)Ljava/lang/String;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "hint"    # Ljava/lang/String;
    .param p3, "contentDisposition"    # Ljava/lang/String;
    .param p4, "contentLocation"    # Ljava/lang/String;
    .param p5, "mimeType"    # Ljava/lang/String;
    .param p6, "destination"    # I
    .param p7, "contentLength"    # J
    .param p9, "isPublicApi"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    .line 95
    invoke-static {p0, p5, p6, p9}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->checkCanHandleDownload(Landroid/content/Context;Ljava/lang/String;IZ)V

    .line 96
    const/4 v0, 0x4

    if-ne p6, v0, :cond_0

    .line 97
    invoke-static/range {p1 .. p8}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->getPathForFileUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;

    move-result-object v0

    .line 100
    :goto_0
    return-object v0

    :cond_0
    invoke-static/range {p0 .. p8}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->chooseFullPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static getAvailableBytes(Ljava/io/File;)J
    .locals 8
    .param p0, "root"    # Ljava/io/File;

    .prologue
    .line 283
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 286
    .local v2, "stat":Landroid/os/StatFs;
    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v3

    int-to-long v4, v3

    const-wide/16 v6, 0x4

    sub-long v0, v4, v6

    .line 287
    .local v0, "availableBlocks":J
    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSize()I

    move-result v3

    int-to-long v4, v3

    mul-long/2addr v4, v0

    return-wide v4
.end method

.method private static getExternalDestination(J)Ljava/io/File;
    .locals 6
    .param p0, "contentLength"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    .line 240
    invoke-static {}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->isExternalMediaMounted()Z

    move-result v2

    if-nez v2, :cond_0

    .line 241
    new-instance v2, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    .line 242
    const/16 v3, 0x1f3

    .line 243
    const-string v4, "external media not mounted"

    .line 241
    invoke-direct {v2, v3, v4}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v2

    .line 246
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 247
    .local v1, "root":Ljava/io/File;
    invoke-static {v1}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->getAvailableBytes(Ljava/io/File;)J

    move-result-wide v2

    cmp-long v2, v2, p0

    if-gez v2, :cond_1

    .line 249
    const-string v2, "DownloadManager"

    const-string v3, "download aborted - not enough free space"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    new-instance v2, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    .line 251
    const/16 v3, 0x1f2

    .line 252
    const-string v4, "insufficient space on external media"

    .line 250
    invoke-direct {v2, v3, v4}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v2

    .line 255
    :cond_1
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/download"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 256
    .local v0, "base":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-nez v2, :cond_2

    .line 261
    new-instance v2, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    const/16 v3, 0x1ec

    .line 262
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "unable to create external downloads directory "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 263
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 262
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 261
    invoke-direct {v2, v3, v4}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v2

    .line 265
    :cond_2
    return-object v0
.end method

.method public static getFilesystemRoot(Ljava/lang/String;)Ljava/io/File;
    .locals 5
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 137
    invoke-static {}, Landroid/os/Environment;->getDownloadCacheDirectory()Ljava/io/File;

    move-result-object v0

    .line 138
    .local v0, "cache":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 143
    .end local v0    # "cache":Ljava/io/File;
    :goto_0
    return-object v0

    .line 141
    .restart local v0    # "cache":Ljava/io/File;
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 142
    .local v1, "external":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, v1

    .line 143
    goto :goto_0

    .line 145
    :cond_1
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 146
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Cannot determine filesystem root for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 145
    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static getPathForFileUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;
    .locals 10
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "hint"    # Ljava/lang/String;
    .param p2, "contentDisposition"    # Ljava/lang/String;
    .param p3, "contentLocation"    # Ljava/lang/String;
    .param p4, "mimeType"    # Ljava/lang/String;
    .param p5, "destination"    # I
    .param p6, "contentLength"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    .line 108
    invoke-static {}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->isExternalMediaMounted()Z

    move-result v1

    if-nez v1, :cond_0

    .line 109
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    .line 110
    const/16 v2, 0x1f3

    .line 111
    const-string v3, "external media not mounted"

    .line 109
    invoke-direct {v1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v1

    .line 113
    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 114
    .local v8, "path":Ljava/lang/String;
    const-string v1, "/"

    invoke-virtual {v8, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 115
    const/4 v1, 0x0

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v8, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .local v0, "basePath":Ljava/lang/String;
    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-wide/from16 v6, p6

    .line 116
    invoke-static/range {v0 .. v7}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->generateFilePath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;

    move-result-object v8

    .line 124
    .end local v0    # "basePath":Ljava/lang/String;
    :cond_1
    invoke-static {v8}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->getFilesystemRoot(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->getAvailableBytes(Ljava/io/File;)J

    move-result-wide v2

    cmp-long v1, v2, p6

    if-gez v1, :cond_3

    .line 125
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    .line 126
    const/16 v2, 0x1f2

    .line 127
    const-string v3, "insufficient space on external storage"

    .line 125
    invoke-direct {v1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v1

    .line 118
    :cond_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 119
    const-string v1, "DownloadManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "File already exists: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;

    .line 121
    const/16 v2, 0x1e8

    .line 122
    const-string v3, "requested destination file already exists"

    .line 120
    invoke-direct {v1, v2, v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;-><init>(ILjava/lang/String;)V

    throw v1

    .line 130
    :cond_3
    return-object v8
.end method

.method public static isExternalMediaMounted()Z
    .locals 2

    .prologue
    .line 269
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 270
    const-string v1, "mounted"

    .line 269
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 270
    if-nez v0, :cond_0

    .line 272
    const-string v0, "DownloadManager"

    const-string v1, "no external storage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    const/4 v0, 0x0

    .line 275
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static isFilenameValid(Ljava/lang/String;)Z
    .locals 2
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 492
    const-string v0, "/+"

    const-string v1, "/"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 494
    invoke-static {}, Landroid/os/Environment;->getDownloadCacheDirectory()Ljava/io/File;

    move-result-object v0

    .line 495
    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    .line 494
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 495
    if-nez v0, :cond_0

    .line 497
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    .line 496
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 497
    if-nez v0, :cond_0

    .line 494
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static isNetworkAvailable(Lcom/swd3emozillaonline/providers/downloads/SystemFacade;)Z
    .locals 1
    .param p0, "system"    # Lcom/swd3emozillaonline/providers/downloads/SystemFacade;

    .prologue
    .line 485
    invoke-interface {p0}, Lcom/swd3emozillaonline/providers/downloads/SystemFacade;->getActiveNetworkType()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static locateDestinationDirectory(Landroid/content/Context;Ljava/lang/String;IJ)Ljava/io/File;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mimeType"    # Ljava/lang/String;
    .param p2, "destination"    # I
    .param p3, "contentLength"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
        }
    .end annotation

    .prologue
    .line 235
    invoke-static {p3, p4}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->getExternalDestination(J)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private static parseContentDisposition(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "contentDisposition"    # Ljava/lang/String;

    .prologue
    .line 60
    :try_start_0
    sget-object v1, Lcom/swd3emozillaonline/providers/downloads/Helpers;->CONTENT_DISPOSITION_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 61
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 62
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 68
    .end local v0    # "m":Ljava/util/regex/Matcher;
    :goto_0
    return-object v1

    .line 64
    :catch_0
    move-exception v1

    .line 68
    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private static parseExpression(Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;)V
    .locals 2
    .param p0, "lexer"    # Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;

    .prologue
    .line 532
    :goto_0
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 533
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    .line 534
    invoke-static {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->parseExpression(Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;)V

    .line 535
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 536
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 537
    const-string v1, "syntax error, unmatched parenthese"

    .line 536
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 539
    :cond_0
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    .line 544
    :goto_1
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    .line 549
    return-void

    .line 542
    :cond_1
    invoke-static {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->parseStatement(Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;)V

    goto :goto_1

    .line 547
    :cond_2
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    goto :goto_0
.end method

.method private static parseStatement(Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;)V
    .locals 2
    .param p0, "lexer"    # Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;

    .prologue
    .line 555
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 556
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 557
    const-string v1, "syntax error, expected column name"

    .line 556
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 559
    :cond_0
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    .line 562
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    .line 563
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    .line 564
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    .line 565
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 566
    const-string v1, "syntax error, expected quoted string"

    .line 565
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 568
    :cond_1
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    .line 580
    :goto_0
    return-void

    .line 573
    :cond_2
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_4

    .line 574
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    .line 575
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_3

    .line 576
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 577
    const-string v1, "syntax error, expected NULL"

    .line 576
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 579
    :cond_3
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    goto :goto_0

    .line 584
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "syntax error after column name"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static validateSelection(Ljava/lang/String;Ljava/util/Set;)V
    .locals 5
    .param p0, "selection"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 506
    .local p1, "allowedColumns":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    .line 524
    :cond_0
    return-void

    .line 509
    :cond_1
    new-instance v1, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;

    invoke-direct {v1, p0, p1}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    .line 510
    .local v1, "lexer":Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;
    invoke-static {v1}, Lcom/swd3emozillaonline/providers/downloads/Helpers;->parseExpression(Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;)V

    .line 511
    invoke-virtual {v1}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->currentToken()I

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_0

    .line 512
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "syntax error"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 514
    .end local v1    # "lexer":Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;
    :catch_0
    move-exception v0

    .line 515
    .local v0, "ex":Ljava/lang/RuntimeException;
    sget-boolean v2, Lcom/swd3emozillaonline/providers/downloads/Constants;->LOGV:Z

    if-eqz v2, :cond_2

    .line 516
    const-string v2, "DownloadManager"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "invalid selection ["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 517
    const-string v4, "] triggered "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 516
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    :goto_0
    throw v0

    .line 519
    :cond_2
    const-string v2, "DownloadManager"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "invalid selection triggered "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
