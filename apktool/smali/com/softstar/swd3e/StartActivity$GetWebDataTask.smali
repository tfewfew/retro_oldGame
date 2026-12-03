.class Lcom/softstar/swd3e/StartActivity$GetWebDataTask;
.super Landroid/os/AsyncTask;
.source "StartActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softstar/swd3e/StartActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GetWebDataTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/softstar/swd3e/StartActivity;


# direct methods
.method private constructor <init>(Lcom/softstar/swd3e/StartActivity;)V
    .locals 0

    .prologue
    .line 295
    iput-object p1, p0, Lcom/softstar/swd3e/StartActivity$GetWebDataTask;->this$0:Lcom/softstar/swd3e/StartActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/softstar/swd3e/StartActivity;Lcom/softstar/swd3e/StartActivity$GetWebDataTask;)V
    .locals 0

    .prologue
    .line 295
    invoke-direct {p0, p1}, Lcom/softstar/swd3e/StartActivity$GetWebDataTask;-><init>(Lcom/softstar/swd3e/StartActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/StartActivity$GetWebDataTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 12
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 301
    sget-object v9, Lcom/softstar/swd3e/StartActivity;->context:Landroid/content/Context;

    sget-object v10, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 302
    .local v6, "settings":Landroid/content/SharedPreferences;
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 304
    .local v0, "PE":Landroid/content/SharedPreferences$Editor;
    :try_start_0
    new-instance v7, Ljava/net/URL;

    sget-object v9, Lcom/softstar/swd3e/StartActivity;->softstar:Ljava/lang/String;

    invoke-direct {v7, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 305
    .local v7, "textUrl":Ljava/net/URL;
    const-string v9, "homeurl"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->softstar:Ljava/lang/String;

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-virtual {v7}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 310
    .local v2, "bufferReader":Ljava/io/BufferedReader;
    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .local v1, "StringBuffer":Ljava/lang/String;
    if-nez v1, :cond_1

    .line 489
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 490
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->netconnent:Z

    .line 491
    const-string v9, "GetWebDataTask"

    const-string v10, "netconnent"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 502
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->loadWebFinish:Z

    .line 503
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 506
    .end local v1    # "StringBuffer":Ljava/lang/String;
    .end local v2    # "bufferReader":Ljava/io/BufferedReader;
    .end local v7    # "textUrl":Ljava/net/URL;
    :goto_1
    const/4 v9, 0x0

    return-object v9

    .line 311
    .restart local v1    # "StringBuffer":Ljava/lang/String;
    .restart local v2    # "bufferReader":Ljava/io/BufferedReader;
    .restart local v7    # "textUrl":Ljava/net/URL;
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_0

    .line 313
    const-string v9, "//"

    invoke-virtual {v1, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-eqz v9, :cond_0

    .line 315
    const-string v9, "webdata"

    invoke-static {v9, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    const-string v9, "="

    invoke-virtual {v1, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 317
    .local v5, "kv":[Ljava/lang/String;
    array-length v9, v5

    const/4 v10, 0x2

    if-ne v9, v10, :cond_0

    .line 319
    const/4 v9, 0x0

    aget-object v9, v5, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 320
    .local v4, "key":Ljava/lang/String;
    const/4 v9, 0x1

    aget-object v9, v5, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 321
    .local v8, "value":Ljava/lang/String;
    const-string v9, "AdmobEnable"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 323
    const-string v9, "true"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 325
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    .line 326
    const-string v9, "webdata"

    const-string v10, "AdmobEnable true"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    :goto_2
    const-string v9, "AdmobEnable"

    sget-boolean v10, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 492
    .end local v1    # "StringBuffer":Ljava/lang/String;
    .end local v2    # "bufferReader":Ljava/io/BufferedReader;
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "kv":[Ljava/lang/String;
    .end local v7    # "textUrl":Ljava/net/URL;
    .end local v8    # "value":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 494
    .local v3, "e":Ljava/net/MalformedURLException;
    :try_start_2
    invoke-virtual {v3}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 495
    const-string v9, "GetWebDataTask"

    invoke-virtual {v3}, Ljava/net/MalformedURLException;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 502
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->loadWebFinish:Z

    .line 503
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1

    .line 329
    .end local v3    # "e":Ljava/net/MalformedURLException;
    .restart local v1    # "StringBuffer":Ljava/lang/String;
    .restart local v2    # "bufferReader":Ljava/io/BufferedReader;
    .restart local v4    # "key":Ljava/lang/String;
    .restart local v5    # "kv":[Ljava/lang/String;
    .restart local v7    # "textUrl":Ljava/net/URL;
    .restart local v8    # "value":Ljava/lang/String;
    :cond_2
    const/4 v9, 0x0

    :try_start_3
    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z
    :try_end_3
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    .line 496
    .end local v1    # "StringBuffer":Ljava/lang/String;
    .end local v2    # "bufferReader":Ljava/io/BufferedReader;
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "kv":[Ljava/lang/String;
    .end local v7    # "textUrl":Ljava/net/URL;
    .end local v8    # "value":Ljava/lang/String;
    :catch_1
    move-exception v3

    .line 498
    .local v3, "e":Ljava/io/IOException;
    :try_start_4
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 499
    const-string v9, "GetWebDataTask"

    invoke-virtual {v3}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 502
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->loadWebFinish:Z

    .line 503
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1

    .line 332
    .end local v3    # "e":Ljava/io/IOException;
    .restart local v1    # "StringBuffer":Ljava/lang/String;
    .restart local v2    # "bufferReader":Ljava/io/BufferedReader;
    .restart local v4    # "key":Ljava/lang/String;
    .restart local v5    # "kv":[Ljava/lang/String;
    .restart local v7    # "textUrl":Ljava/net/URL;
    .restart local v8    # "value":Ljava/lang/String;
    :cond_3
    :try_start_5
    const-string v9, "AdmobInterstitialEnable"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 334
    const-string v9, "true"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 336
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    .line 337
    const-string v9, "webdata"

    const-string v10, "AdmobInterstitialEnable true"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    :goto_3
    const-string v9, "AdmobInterstitialEnable"

    sget-boolean v10, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    :try_end_5
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_0

    .line 501
    .end local v1    # "StringBuffer":Ljava/lang/String;
    .end local v2    # "bufferReader":Ljava/io/BufferedReader;
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "kv":[Ljava/lang/String;
    .end local v7    # "textUrl":Ljava/net/URL;
    .end local v8    # "value":Ljava/lang/String;
    :catchall_0
    move-exception v9

    .line 502
    const/4 v10, 0x1

    sput-boolean v10, Lcom/softstar/swd3e/StartActivity;->loadWebFinish:Z

    .line 503
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 504
    throw v9

    .line 340
    .restart local v1    # "StringBuffer":Ljava/lang/String;
    .restart local v2    # "bufferReader":Ljava/io/BufferedReader;
    .restart local v4    # "key":Ljava/lang/String;
    .restart local v5    # "kv":[Ljava/lang/String;
    .restart local v7    # "textUrl":Ljava/net/URL;
    .restart local v8    # "value":Ljava/lang/String;
    :cond_4
    const/4 v9, 0x0

    :try_start_6
    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    goto :goto_3

    .line 343
    :cond_5
    const-string v9, "Ad360debug"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 345
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->Ad360debug:Z

    goto/16 :goto_0

    .line 347
    :cond_6
    const-string v9, "AdmobBunnerID"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x1e

    if-le v9, v10, :cond_7

    .line 349
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->AdmobBunnerID:Ljava/lang/String;

    .line 350
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "AdmobBunnerID = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    const-string v9, "AdmobBunnerID"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->AdmobBunnerID:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 353
    :cond_7
    const-string v9, "AdmobInterstitialID"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x1e

    if-le v9, v10, :cond_8

    .line 355
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialID:Ljava/lang/String;

    .line 356
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "AdmobInterstitialID = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    const-string v9, "AdmobInterstitialID"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialID:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 359
    :cond_8
    const-string v9, "Ad360ID"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0xa

    if-lt v9, v10, :cond_9

    .line 361
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->Ad360ID:Ljava/lang/String;

    .line 362
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Ad360ID = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    const-string v9, "Ad360ID"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->Ad360ID:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 365
    :cond_9
    const-string v9, "Ad360InterstitialID"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0xa

    if-lt v9, v10, :cond_a

    .line 367
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialID:Ljava/lang/String;

    .line 368
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Ad360InterstitialID = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    const-string v9, "Ad360InterstitialID"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialID:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 371
    :cond_a
    const-string v9, "CBEnable"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 373
    const-string v9, "true"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 375
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    .line 376
    const-string v9, "webdata"

    const-string v10, "CBEnable true"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :goto_4
    const-string v9, "CBEnable"

    sget-boolean v10, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 379
    :cond_b
    const/4 v9, 0x0

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    goto :goto_4

    .line 382
    :cond_c
    const-string v9, "fwgoogle"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_d

    sget-boolean v9, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v9, :cond_d

    .line 384
    const-string v9, "true"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 386
    const/4 v9, 0x0

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    goto/16 :goto_0

    .line 389
    :cond_d
    const-string v9, "ReturnMainMenuFunc"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_f

    .line 391
    const-string v9, "false"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 393
    const/4 v9, 0x0

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->ReturnMainMenuFunc:Z

    .line 397
    :goto_5
    const-string v9, "ReturnMainMenuFunc"

    sget-boolean v10, Lcom/softstar/swd3e/StartActivity;->ReturnMainMenuFunc:Z

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 396
    :cond_e
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->ReturnMainMenuFunc:Z

    goto :goto_5

    .line 399
    :cond_f
    const-string v9, "CBInterstitialEnable"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_11

    .line 401
    const-string v9, "true"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 403
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    .line 404
    const-string v9, "webdata"

    const-string v10, "CBInterstitialEnable true"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :goto_6
    const-string v9, "CBInterstitialEnable"

    sget-boolean v10, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 407
    :cond_10
    const/4 v9, 0x0

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    goto :goto_6

    .line 410
    :cond_11
    const-string v9, "CBID"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_12

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x14

    if-le v9, v10, :cond_12

    .line 412
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->CBID:Ljava/lang/String;

    .line 413
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "CBID = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    const-string v9, "CBID"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->CBID:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 416
    :cond_12
    const-string v9, "CBSignature"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_13

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x14

    if-le v9, v10, :cond_13

    .line 418
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->CBSignature:Ljava/lang/String;

    .line 419
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "CBSignature = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    const-string v9, "CBSignature"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->CBSignature:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 422
    :cond_13
    const-string v9, "HintWebUrlTW"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_14

    const-string v9, "http://"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_14

    .line 424
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->HintWebUrlTW:Ljava/lang/String;

    .line 425
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "HintWebUrlTW = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    const-string v9, "HintWebUrlTW"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->HintWebUrlTW:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 428
    :cond_14
    const-string v9, "HintWebUrlCN"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_15

    const-string v9, "http://"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_15

    .line 430
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->HintWebUrlCN:Ljava/lang/String;

    .line 431
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "HintWebUrlCN = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    const-string v9, "HintWebUrlCN"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->HintWebUrlCN:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 434
    :cond_15
    const-string v9, "WebMoreAppTW"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_16

    const-string v9, "http://"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_16

    .line 436
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->WebMoreAppTW:Ljava/lang/String;

    .line 437
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "WebMoreAppTW = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    const-string v9, "WebMoreAppTW"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->WebMoreAppTW:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 440
    :cond_16
    const-string v9, "WebMoreAppCN"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_17

    const-string v9, "http://"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_17

    .line 442
    sput-object v8, Lcom/softstar/swd3e/StartActivity;->WebMoreAppCN:Ljava/lang/String;

    .line 443
    const-string v9, "webdata"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "WebMoreAppCN = "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    const-string v9, "WebMoreAppCN"

    sget-object v10, Lcom/softstar/swd3e/StartActivity;->WebMoreAppCN:Ljava/lang/String;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 446
    :cond_17
    const-string v9, "Ad360Enable"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_19

    .line 448
    const-string v9, "true"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_18

    .line 450
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    .line 451
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    .line 452
    const-string v9, "webdata"

    const-string v10, "Ad360Enable true"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    :goto_7
    const-string v9, "Ad360Enable"

    sget-boolean v10, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 455
    :cond_18
    const/4 v9, 0x0

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    goto :goto_7

    .line 458
    :cond_19
    const-string v9, "Ad360InterstitialEnable"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1b

    .line 460
    const-string v9, "true"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1a

    .line 462
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    .line 463
    const/4 v9, 0x1

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialEnable:Z

    .line 464
    const-string v9, "webdata"

    const-string v10, "Ad360InterstitialEnable true"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    :goto_8
    const-string v9, "Ad360InterstitialEnable"

    sget-boolean v10, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 467
    :cond_1a
    const/4 v9, 0x0

    sput-boolean v9, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialEnable:Z

    goto :goto_8

    .line 470
    :cond_1b
    const-string v9, "BannerTimer"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1e

    .line 472
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    sput v9, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    .line 473
    sget v9, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    if-ltz v9, :cond_1c

    sget v9, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    const/16 v10, 0xa

    if-le v9, v10, :cond_1d

    :cond_1c
    const/4 v9, 0x2

    sput v9, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    .line 474
    :cond_1d
    const-string v9, "BannerTimer"

    sget v10, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 476
    :cond_1e
    const-string v9, "InterstitialTimer"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_21

    .line 478
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    sput v9, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    .line 479
    sget v9, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    if-ltz v9, :cond_1f

    sget v9, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    const/16 v10, 0x1e

    if-le v9, v10, :cond_20

    :cond_1f
    const/16 v9, 0xa

    sput v9, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    .line 480
    :cond_20
    const-string v9, "InterstitialTimer"

    sget v10, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 482
    :cond_21
    const-string v9, "CBInterstitialTimer"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 484
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    sput v9, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    .line 485
    sget v9, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    if-ltz v9, :cond_22

    sget v9, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    const/16 v10, 0x1e

    if-le v9, v10, :cond_23

    :cond_22
    const/4 v9, 0x5

    sput v9, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    .line 486
    :cond_23
    const-string v9, "CBInterstitialTimer"

    sget v10, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    :try_end_6
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/softstar/swd3e/StartActivity$GetWebDataTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 516
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 517
    return-void
.end method
