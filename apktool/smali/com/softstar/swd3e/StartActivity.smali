.class public Lcom/softstar/swd3e/StartActivity;
.super Landroid/app/Activity;
.source "StartActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/softstar/swd3e/StartActivity$GetWebDataTask;
    }
.end annotation


# static fields
.field public static Ad360Enable:Z

.field public static Ad360ID:Ljava/lang/String;

.field public static Ad360InterstitialEnable:Z

.field public static Ad360InterstitialID:Ljava/lang/String;

.field public static Ad360debug:Z

.field public static AdmobBunnerID:Ljava/lang/String;

.field public static AdmobEnable:Z

.field public static AdmobInterstitialEnable:Z

.field public static AdmobInterstitialID:Ljava/lang/String;

.field public static AndroidSDKlevel:I

.field public static BannerTimer:I

.field public static CBEnable:Z

.field public static CBID:Ljava/lang/String;

.field public static CBInterstitialEnable:Z

.field public static CBInterstitialTimer:I

.field public static CBSignature:Ljava/lang/String;

.field public static HintWebUrlCN:Ljava/lang/String;

.field public static HintWebUrlTW:Ljava/lang/String;

.field public static InterstitialTimer:I

.field public static ReturnMainMenuFunc:Z

.field public static WebMoreAppCN:Ljava/lang/String;

.field public static WebMoreAppTW:Ljava/lang/String;

.field public static context:Landroid/content/Context;

.field public static forAD360:Z

.field private static inited:Z

.field public static loadWebFinish:Z

.field public static netconnent:Z

.field static softstar:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 34
    const-string v0, "http://www.legame.tw/download/webdata.txt"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->softstar:Ljava/lang/String;

    .line 36
    sput-boolean v1, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    .line 38
    sput-boolean v2, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    .line 39
    sput-boolean v2, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    .line 40
    const-string v0, "ca-app-pub-2152192611627881/9511321651"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->AdmobBunnerID:Ljava/lang/String;

    .line 41
    const-string v0, "ca-app-pub-2152192611627881/1546756053"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialID:Ljava/lang/String;

    .line 42
    sput-boolean v2, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    .line 43
    sput-boolean v1, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    .line 44
    const-string v0, "53e8302ac26ee41e8a4c5a6c"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->CBID:Ljava/lang/String;

    .line 45
    const-string v0, "8dfb4500f190ffd7f1fe193a5b5f708e43ffc742"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->CBSignature:Ljava/lang/String;

    .line 46
    sput-boolean v2, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    .line 47
    sput-boolean v2, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialEnable:Z

    .line 48
    const-string v0, "5kkQu7jHXT"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->Ad360ID:Ljava/lang/String;

    .line 49
    const-string v0, "Fkul5cE7N0"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialID:Ljava/lang/String;

    .line 50
    sput-boolean v1, Lcom/softstar/swd3e/StartActivity;->Ad360debug:Z

    .line 51
    const-string v0, "http://www.legame.tw/swd3mg/"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->HintWebUrlTW:Ljava/lang/String;

    .line 52
    const-string v0, "http://www.legame.tw/swd3mg/"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->HintWebUrlCN:Ljava/lang/String;

    .line 53
    const-string v0, "http://smarturl.it/swd3app"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->WebMoreAppTW:Ljava/lang/String;

    .line 54
    const-string v0, "http://smarturl.it/swd3app"

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->WebMoreAppCN:Ljava/lang/String;

    .line 55
    const/4 v0, 0x2

    sput v0, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    .line 56
    const/16 v0, 0xa

    sput v0, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    .line 57
    const/4 v0, 0x5

    sput v0, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    .line 58
    sput-boolean v1, Lcom/softstar/swd3e/StartActivity;->loadWebFinish:Z

    .line 59
    sput-boolean v1, Lcom/softstar/swd3e/StartActivity;->netconnent:Z

    .line 60
    const/4 v0, 0x0

    sput-object v0, Lcom/softstar/swd3e/StartActivity;->context:Landroid/content/Context;

    .line 61
    sput-boolean v1, Lcom/softstar/swd3e/StartActivity;->inited:Z

    .line 62
    sput-boolean v2, Lcom/softstar/swd3e/StartActivity;->ReturnMainMenuFunc:Z

    .line 64
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private setupShortcut()V
    .locals 4

    .prologue
    .line 270
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 273
    .local v1, "shortcutIntent":Landroid/content/Intent;
    const-string v2, "android.intent.extra.shortcut.NAME"

    const v3, 0x7f05006b

    invoke-virtual {p0, v3}, Lcom/softstar/swd3e/StartActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 274
    const-string v2, "android.intent.extra.shortcut.ICON_RESOURCE"

    const v3, 0x7f02001b

    invoke-static {p0, v3}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 276
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 277
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 278
    const-string v2, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 280
    const/4 v2, -0x1

    invoke-virtual {p0, v2, v1}, Lcom/softstar/swd3e/StartActivity;->setResult(ILandroid/content/Intent;)V

    .line 293
    return-void
.end method


# virtual methods
.method Enter()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 219
    new-instance v4, Lcom/softstar/swd3e/StartActivity$GetWebDataTask;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/softstar/swd3e/StartActivity$GetWebDataTask;-><init>(Lcom/softstar/swd3e/StartActivity;Lcom/softstar/swd3e/StartActivity$GetWebDataTask;)V

    new-array v5, v6, [Ljava/lang/Void;

    invoke-virtual {v4, v5}, Lcom/softstar/swd3e/StartActivity$GetWebDataTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v3

    .line 220
    .local v3, "task":Landroid/os/AsyncTask;, "Landroid/os/AsyncTask<Ljava/lang/Void;Ljava/lang/Void;Ljava/lang/Void;>;"
    const/4 v0, 0x0

    .line 221
    .local v0, "count":I
    :cond_0
    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->loadWebFinish:Z

    if-eqz v4, :cond_2

    .line 247
    :goto_0
    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v4, :cond_4

    .line 249
    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    if-eqz v4, :cond_3

    .line 251
    sput-boolean v7, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    .line 261
    :cond_1
    :goto_1
    const-string v4, "ADstart"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Ad360Enable = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v6, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " AdmobEnable = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-boolean v6, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " CBEnable = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-boolean v6, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " CBI = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-boolean v6, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 264
    .local v2, "intent":Landroid/content/Intent;
    const-class v4, Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v2, p0, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 265
    invoke-virtual {p0, v2}, Lcom/softstar/swd3e/StartActivity;->startActivity(Landroid/content/Intent;)V

    .line 267
    .end local v2    # "intent":Landroid/content/Intent;
    :goto_2
    return-void

    .line 225
    :cond_2
    const-wide/16 v4, 0x64

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 226
    add-int/lit8 v0, v0, 0x1

    .line 229
    const/16 v4, 0x1e

    if-le v0, v4, :cond_0

    .line 231
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/os/AsyncTask;->cancel(Z)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 235
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {p0}, Lcom/softstar/swd3e/StartActivity;->Enter()V

    goto :goto_2

    .line 254
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_3
    sput-boolean v6, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    goto :goto_1

    .line 258
    :cond_4
    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    if-eqz v4, :cond_1

    .line 259
    sput-boolean v6, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    goto :goto_1
.end method

.method public getKeyHash(Landroid/app/Activity;)I
    .locals 9
    .param p1, "context"    # Landroid/app/Activity;

    .prologue
    .line 174
    const/4 v2, -0x1

    .line 178
    .local v2, "hash":I
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 181
    .local v4, "packageName":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 182
    const/16 v7, 0x40

    .line 181
    invoke-virtual {v6, v4, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 184
    .local v3, "packageInfo":Landroid/content/pm/PackageInfo;
    const-string v6, "Package Name="

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v6, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v7, 0x0

    aget-object v5, v6, v7

    .line 187
    .local v5, "sig":Landroid/content/pm/Signature;
    invoke-virtual {v5}, Landroid/content/pm/Signature;->hashCode()I

    move-result v2

    .line 188
    const-string v6, "HashCode"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Key Hash="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    const/4 v6, 0x1

    invoke-static {p1, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 192
    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-direct {v6, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 193
    const v7, 0x7f050081

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 194
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 195
    invoke-virtual {v6, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 196
    const v7, 0x104000a

    new-instance v8, Lcom/softstar/swd3e/StartActivity$2;

    invoke-direct {v8, p0}, Lcom/softstar/swd3e/StartActivity$2;-><init>(Lcom/softstar/swd3e/StartActivity;)V

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 202
    const v7, 0x1080027

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 203
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 213
    .end local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    .end local v4    # "packageName":Ljava/lang/String;
    .end local v5    # "sig":Landroid/content/pm/Signature;
    :goto_0
    return v2

    .line 205
    :catch_0
    move-exception v1

    .line 206
    .local v1, "e1":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v6, "Name not found"

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 209
    .end local v1    # "e1":Landroid/content/pm/PackageManager$NameNotFoundException;
    :catch_1
    move-exception v0

    .line 210
    .local v0, "e":Ljava/lang/Exception;
    const-string v6, "Exception"

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v6, 0x1

    .line 78
    invoke-static {p0}, Lcom/softstar/swd3e/ActivityStackControlUtil;->add(Landroid/app/Activity;)V

    .line 79
    const-string v3, "StartActivity"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onCreate si="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const-string v3, "StartActivity"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onCreate IntentAction="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/softstar/swd3e/StartActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 83
    const-string v3, "android.intent.action.CREATE_SHORTCUT"

    invoke-virtual {p0}, Lcom/softstar/swd3e/StartActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 85
    invoke-direct {p0}, Lcom/softstar/swd3e/StartActivity;->setupShortcut()V

    .line 86
    invoke-virtual {p0}, Lcom/softstar/swd3e/StartActivity;->finish()V

    .line 142
    :cond_0
    :goto_0
    return-void

    .line 89
    :cond_1
    sget-boolean v3, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v3, :cond_2

    .line 91
    const-string v3, "http://www.legame.tw/download/webdata360.txt"

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->softstar:Ljava/lang/String;

    .line 92
    :cond_2
    const v3, 0x7f030003

    invoke-virtual {p0, v3}, Lcom/softstar/swd3e/StartActivity;->setContentView(I)V

    .line 93
    invoke-virtual {p0}, Lcom/softstar/swd3e/StartActivity;->getApplication()Landroid/app/Application;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->context:Landroid/content/Context;

    .line 94
    sget-boolean v3, Lcom/softstar/swd3e/StartActivity;->inited:Z

    if-nez v3, :cond_0

    .line 97
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    sput v3, Lcom/softstar/swd3e/StartActivity;->AndroidSDKlevel:I

    .line 100
    sget-object v3, Lcom/softstar/swd3e/StartActivity;->context:Landroid/content/Context;

    sget-object v4, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 101
    .local v2, "settings":Landroid/content/SharedPreferences;
    const-string v3, "AdmobEnable"

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    .line 102
    const-string v3, "AdmobInterstitialEnable"

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialEnable:Z

    .line 103
    const-string v3, "CBEnable"

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    .line 104
    const-string v3, "CBInterstitialEnable"

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/softstar/swd3e/StartActivity;->CBInterstitialEnable:Z

    .line 105
    const-string v3, "Ad360Enable"

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    .line 106
    const-string v3, "Ad360InterstitialEnable"

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialEnable:Z

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialEnable:Z

    .line 107
    const-string v3, "Ad360ID"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->Ad360ID:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->Ad360ID:Ljava/lang/String;

    .line 108
    const-string v3, "Ad360InterstitialID"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialID:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->Ad360InterstitialID:Ljava/lang/String;

    .line 109
    const-string v3, "AdmobBunnerID"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->AdmobBunnerID:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->AdmobBunnerID:Ljava/lang/String;

    .line 110
    const-string v3, "AdmobInterstitialID"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialID:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->AdmobInterstitialID:Ljava/lang/String;

    .line 111
    const-string v3, "CBID"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->CBID:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->CBID:Ljava/lang/String;

    .line 112
    const-string v3, "CBSignature"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->CBSignature:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->CBSignature:Ljava/lang/String;

    .line 113
    const-string v3, "HintWebUrlTW"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->HintWebUrlTW:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->HintWebUrlTW:Ljava/lang/String;

    .line 114
    const-string v3, "HintWebUrlCN"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->HintWebUrlCN:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->HintWebUrlCN:Ljava/lang/String;

    .line 115
    const-string v3, "WebMoreAppTW"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->WebMoreAppTW:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->WebMoreAppTW:Ljava/lang/String;

    .line 116
    const-string v3, "WebMoreAppCN"

    sget-object v4, Lcom/softstar/swd3e/StartActivity;->WebMoreAppCN:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/StartActivity;->WebMoreAppCN:Ljava/lang/String;

    .line 117
    const-string v3, "BannerTimer"

    sget v4, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/StartActivity;->BannerTimer:I

    .line 118
    const-string v3, "InterstitialTimer"

    sget v4, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/StartActivity;->InterstitialTimer:I

    .line 119
    const-string v3, "CBInterstitialTimer"

    sget v4, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/StartActivity;->CBInterstitialTimer:I

    .line 120
    const-string v3, "ReturnMainMenuFunc"

    sget-boolean v4, Lcom/softstar/swd3e/StartActivity;->ReturnMainMenuFunc:Z

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/softstar/swd3e/StartActivity;->ReturnMainMenuFunc:Z

    .line 122
    invoke-virtual {p0, p0}, Lcom/softstar/swd3e/StartActivity;->getKeyHash(Landroid/app/Activity;)I

    move-result v0

    .line 123
    .local v0, "hash":I
    const-string v3, "Please wait ..."

    const-string v4, "Loading ..."

    invoke-static {p0, v3, v4, v6}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Landroid/app/ProgressDialog;

    move-result-object v1

    .line 124
    .local v1, "ringProgressDialog":Landroid/app/ProgressDialog;
    invoke-virtual {v1, v6}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 125
    invoke-virtual {v1}, Landroid/app/ProgressDialog;->show()V

    goto/16 :goto_0
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 69
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 72
    invoke-static {p0}, Lcom/softstar/swd3e/ActivityStackControlUtil;->remove(Landroid/app/Activity;)V

    .line 74
    return-void
.end method

.method protected onStart()V
    .locals 3

    .prologue
    .line 145
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 147
    const-string v1, "StartActivity"

    const-string v2, "onStart"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    sget-boolean v1, Lcom/softstar/swd3e/StartActivity;->inited:Z

    if-eqz v1, :cond_0

    .line 151
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 152
    .local v0, "intent":Landroid/content/Intent;
    const-class v1, Lcom/softstar/swd3e/swd3eDownloaderActivity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 153
    invoke-virtual {p0, v0}, Lcom/softstar/swd3e/StartActivity;->startActivity(Landroid/content/Intent;)V

    .line 170
    .end local v0    # "intent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 156
    :cond_0
    new-instance v1, Lcom/softstar/swd3e/StartActivity$1;

    invoke-direct {v1, p0}, Lcom/softstar/swd3e/StartActivity$1;-><init>(Lcom/softstar/swd3e/StartActivity;)V

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/StartActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 169
    const/4 v1, 0x1

    sput-boolean v1, Lcom/softstar/swd3e/StartActivity;->inited:Z

    goto :goto_0
.end method
