.class public Lcom/softstar/swd3e/jnihelp;
.super Ljava/lang/Object;
.source "jnihelp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/softstar/swd3e/jnihelp$filectrl;
    }
.end annotation


# static fields
.field public static APKX:Ljava/lang/String;

.field public static APKXfilelen:J

.field public static APKXfileoff:J

.field public static APKXreadpath:Ljava/lang/String;

.field static GAMESAVE_PATH:Ljava/lang/String;

.field static GameID:Ljava/lang/String;

.field static InstalledAPKX:I

.field static Inter_BASE_PATH:Ljava/lang/String;

.field private static OptionChecks:I

.field static TARGET_BASE_PATH:Ljava/lang/String;

.field static WebMoreAppCN:Ljava/lang/String;

.field static WebMoreAppTW:Ljava/lang/String;

.field static context:Landroid/content/Context;

.field public static dataLocation:Ljava/lang/String;

.field public static dataPlace:I

.field public static expansionFile:Lcom/android/vending/expansion/zipfile/ZipResourceFile;

.field private static filepool:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Landroid/content/res/AssetFileDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field public static lastADmode:I

.field public static lastADstat:I

.field public static lastGameMode:I

.field private static runninginit:Z

.field public static savePlace:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 29
    const-string v0, "SWD3E"

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    .line 30
    const-string v0, "http://smarturl.it/swd3app"

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->WebMoreAppTW:Ljava/lang/String;

    .line 31
    const-string v0, "http://smarturl.it/swd3app"

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->WebMoreAppCN:Ljava/lang/String;

    .line 32
    const-string v0, ""

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    .line 33
    const-string v0, ""

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    .line 34
    const-string v0, ""

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 35
    sput v1, Lcom/softstar/swd3e/jnihelp;->InstalledAPKX:I

    .line 40
    sput-wide v2, Lcom/softstar/swd3e/jnihelp;->APKXfilelen:J

    .line 41
    sput-wide v2, Lcom/softstar/swd3e/jnihelp;->APKXfileoff:J

    .line 42
    const-string v0, ""

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->APKXreadpath:Ljava/lang/String;

    .line 45
    sput v1, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    .line 46
    const/4 v0, 0x0

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    .line 48
    sput v1, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    .line 52
    sput v1, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->filepool:Ljava/util/HashMap;

    .line 330
    sput-boolean v1, Lcom/softstar/swd3e/jnihelp;->runninginit:Z

    .line 387
    const/4 v0, -0x1

    sput v0, Lcom/softstar/swd3e/jnihelp;->OptionChecks:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ADCheck()I
    .locals 4

    .prologue
    const/16 v3, 0x8

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 71
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v2, :cond_4

    .line 73
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    if-nez v2, :cond_1

    .line 121
    :cond_0
    :goto_0
    return v0

    .line 78
    :cond_1
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->Ad360Enable:Z

    if-eqz v2, :cond_7

    .line 81
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-eqz v2, :cond_2

    move v0, v1

    .line 84
    goto :goto_0

    .line 86
    :cond_2
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerGetVisibility()I

    move-result v2

    if-ne v2, v3, :cond_3

    move v0, v1

    .line 89
    goto :goto_0

    .line 91
    :cond_3
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->netconnent:Z

    if-eqz v2, :cond_0

    move v0, v1

    .line 97
    goto :goto_0

    .line 102
    :cond_4
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    if-eqz v2, :cond_0

    .line 104
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->AdmobEnable:Z

    if-eqz v2, :cond_7

    .line 107
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->isPause:Z

    if-eqz v2, :cond_5

    move v0, v1

    .line 108
    goto :goto_0

    .line 109
    :cond_5
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->BannerGetVisibility()I

    move-result v2

    if-ne v2, v3, :cond_6

    move v0, v1

    .line 111
    goto :goto_0

    .line 113
    :cond_6
    sget-boolean v2, Lcom/softstar/swd3e/StartActivity;->netconnent:Z

    if-eqz v2, :cond_0

    move v0, v1

    .line 115
    goto :goto_0

    .line 121
    :cond_7
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static APKX_CLOSE(I)V
    .locals 2
    .param p0, "id"    # I

    .prologue
    .line 155
    sget-object v0, Lcom/softstar/swd3e/jnihelp;->filepool:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    return-void
.end method

.method public static APKX_Close()V
    .locals 0

    .prologue
    .line 138
    return-void
.end method

.method public static APKX_OPEN(Ljava/lang/String;)I
    .locals 4
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 141
    sget-object v2, Lcom/softstar/swd3e/jnihelp;->expansionFile:Lcom/android/vending/expansion/zipfile/ZipResourceFile;

    invoke-virtual {v2, p0}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getAssetFileDescriptor(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 144
    .local v0, "fd":Landroid/content/res/AssetFileDescriptor;
    const/4 v1, 0x0

    .line 145
    .local v1, "i":I
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xbb8

    if-lt v1, v2, :cond_1

    .line 150
    :cond_0
    sget-object v2, Lcom/softstar/swd3e/jnihelp;->filepool:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    return v1

    .line 147
    :cond_1
    sget-object v2, Lcom/softstar/swd3e/jnihelp;->filepool:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 145
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static APKX_Open()V
    .locals 3

    .prologue
    .line 127
    :try_start_0
    new-instance v1, Lcom/android/vending/expansion/zipfile/ZipResourceFile;

    sget-object v2, Lcom/softstar/swd3e/jnihelp;->APKX:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/softstar/swd3e/jnihelp;->expansionFile:Lcom/android/vending/expansion/zipfile/ZipResourceFile;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    .local v0, "e":Ljava/io/IOException;
    :goto_0
    return-void

    .line 129
    .end local v0    # "e":Ljava/io/IOException;
    :catch_0
    move-exception v0

    .line 131
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static APKX_SetFile(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p0, "dir"    # Ljava/lang/String;
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    .line 167
    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->APKXreadpath:Ljava/lang/String;

    .line 170
    const-string v0, "APKX_SetFile"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 175
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->APKXreadpath:Ljava/lang/String;

    .line 176
    const-string v0, "APKX_SetFile"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static CallChartboostMoreApp()V
    .locals 1

    .prologue
    .line 231
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    if-nez v0, :cond_0

    .line 236
    :goto_0
    return-void

    .line 235
    :cond_0
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->showMoreApps()V

    goto :goto_0
.end method

.method public static CallWebBrowser()V
    .locals 4

    .prologue
    .line 239
    sget-object v1, Lcom/softstar/swd3e/StartActivity;->HintWebUrlTW:Ljava/lang/String;

    .line 240
    .local v1, "url":Ljava/lang/String;
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->GetLocalID()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 241
    sget-object v1, Lcom/softstar/swd3e/StartActivity;->HintWebUrlCN:Ljava/lang/String;

    .line 242
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 243
    .local v0, "intent":Landroid/content/Intent;
    sget-object v2, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 244
    return-void
.end method

.method public static CallWebMoreApp()V
    .locals 4

    .prologue
    .line 247
    sget-object v1, Lcom/softstar/swd3e/StartActivity;->WebMoreAppTW:Ljava/lang/String;

    .line 248
    .local v1, "url":Ljava/lang/String;
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->GetLocalID()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 249
    sget-object v1, Lcom/softstar/swd3e/StartActivity;->WebMoreAppCN:Ljava/lang/String;

    .line 250
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 251
    .local v0, "intent":Landroid/content/Intent;
    sget-object v2, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 252
    return-void
.end method

.method public static GameInstall()I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 813
    const/4 v0, 0x0

    .line 815
    .local v0, "copy":Z
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    .line 816
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v5

    .line 933
    :goto_0
    return v4

    .line 826
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v7}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    .line 827
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/org.dat"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 828
    .local v1, "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    .line 838
    const-string v4, ""

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    .line 839
    const/4 v1, 0x0

    .line 840
    const/4 v4, 0x0

    invoke-static {v4, v5, v6}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v3

    .line 841
    .local v3, "paths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ltz v4, :cond_1

    .line 843
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v2, v4, :cond_6

    .line 855
    .end local v2    # "i":I
    :cond_1
    :goto_2
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    const-string v7, ""

    if-ne v4, v7, :cond_2

    .line 856
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    .line 859
    .end local v3    # "paths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_2
    const/4 v1, 0x0

    .line 861
    sget v4, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    if-nez v4, :cond_8

    .line 862
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/Save"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 877
    :cond_3
    :goto_3
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/Save"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 878
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_4

    .line 880
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_4

    .line 882
    const-string v4, "tag"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "could not create save dir "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/Save"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    :cond_4
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 886
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_5

    .line 888
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_5

    .line 890
    const-string v4, "tag"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "could not create save dir "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 891
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/Save"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 892
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 893
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_5

    .line 895
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_5

    .line 897
    const-string v4, "tag"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "could not create save dir "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    :cond_5
    const/4 v1, 0x0

    .line 907
    const-string v4, "tag"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "inter dir= "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/Cache"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 909
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_a

    .line 911
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_a

    .line 913
    const-string v4, "tag"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "could not create dir "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v4, v5

    .line 914
    goto/16 :goto_0

    .line 845
    .restart local v2    # "i":I
    .restart local v3    # "paths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_6
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/org.dat"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 846
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 848
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    goto/16 :goto_2

    .line 851
    :cond_7
    const/4 v1, 0x0

    .line 843
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 863
    .end local v2    # "i":I
    .end local v3    # "paths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_8
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    const-string v7, ""

    if-ne v4, v7, :cond_3

    .line 865
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/Save"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 866
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 867
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_9

    .line 869
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_9

    .line 871
    const-string v4, "tag"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "could not create save dir "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/Save"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 875
    :cond_9
    const/4 v1, 0x0

    goto/16 :goto_3

    .line 917
    :cond_a
    const/4 v1, 0x0

    .line 918
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/Setting"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 919
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_b

    .line 921
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_b

    .line 923
    const-string v4, "tag"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "could not create dir "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v4, v5

    .line 924
    goto/16 :goto_0

    .line 927
    :cond_b
    const/4 v1, 0x0

    .line 930
    if-eqz v0, :cond_c

    .line 931
    const-string v4, ""

    invoke-static {v4}, Lcom/softstar/swd3e/jnihelp;->copyFileOrDir(Ljava/lang/String;)V

    :cond_c
    move v4, v6

    .line 933
    goto/16 :goto_0
.end method

.method public static GetAPKXFileLen()J
    .locals 2

    .prologue
    .line 219
    sget-wide v0, Lcom/softstar/swd3e/jnihelp;->APKXfilelen:J

    return-wide v0
.end method

.method public static GetAPKXFileOffset()J
    .locals 2

    .prologue
    .line 223
    sget-wide v0, Lcom/softstar/swd3e/jnihelp;->APKXfileoff:J

    return-wide v0
.end method

.method public static GetAPKXpath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 227
    sget-object v0, Lcom/softstar/swd3e/jnihelp;->APKX:Ljava/lang/String;

    return-object v0
.end method

.method public static GetAPKXreadpath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 215
    sget-object v0, Lcom/softstar/swd3e/jnihelp;->APKXreadpath:Ljava/lang/String;

    return-object v0
.end method

.method public static GetFileLastWriteTime(Ljava/lang/String;)J
    .locals 4
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 625
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 626
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 629
    const-wide/16 v2, 0x0

    .line 632
    :goto_0
    return-wide v2

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    goto :goto_0
.end method

.method public static GetLocalID()I
    .locals 3

    .prologue
    .line 679
    sget-object v1, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v0, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 680
    .local v0, "current":Ljava/util/Locale;
    const-string v1, "GetLocalID"

    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "zh_CN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 683
    const-string v1, "GetLocalID"

    const-string v2, "1"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 684
    const/4 v1, 0x1

    .line 692
    :goto_0
    return v1

    .line 686
    :cond_0
    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "zh_TW"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 688
    const-string v1, "GetLocalID"

    const-string v2, "0"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    const/4 v1, 0x0

    goto :goto_0

    .line 691
    :cond_1
    const-string v1, "GetLocalID"

    const-string v2, "2"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    const/4 v1, 0x2

    goto :goto_0
.end method

.method public static GetmegabytesAvailable(Ljava/lang/String;)F
    .locals 3
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 281
    const/4 v0, 0x0

    .line 283
    .local v0, "avaM":F
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/softstar/swd3e/jnihelp;->megabytesAvailable(Ljava/io/File;)F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 287
    :goto_0
    return v0

    .line 284
    :catch_0
    move-exception v1

    .line 285
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public static OpenGameOptionMenu()V
    .locals 11

    .prologue
    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 390
    const/4 v3, 0x2

    .line 391
    .local v3, "maxlist":I
    const/4 v5, 0x0

    invoke-static {v5, v8, v9}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v2

    .line 392
    .local v2, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lez v5, :cond_0

    .line 393
    add-int/lit8 v3, v3, 0x1

    .line 394
    :cond_0
    new-array v1, v3, [Ljava/lang/String;

    .line 395
    .local v1, "items":[Ljava/lang/String;
    sget-object v5, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f05007e

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v1, v8

    .line 396
    sget-object v5, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f050080

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v1, v9

    .line 397
    if-le v3, v10, :cond_1

    .line 399
    new-instance v6, Ljava/lang/StringBuilder;

    sget-object v5, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f05007f

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "("

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/Save)"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v10

    .line 401
    :cond_1
    sget v5, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    if-nez v5, :cond_2

    .line 402
    sput v8, Lcom/softstar/swd3e/jnihelp;->OptionChecks:I

    .line 407
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    sget-object v5, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 409
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    sget-object v5, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f05007d

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 410
    sget v6, Lcom/softstar/swd3e/jnihelp;->OptionChecks:I

    new-instance v7, Lcom/softstar/swd3e/jnihelp$2;

    invoke-direct {v7}, Lcom/softstar/swd3e/jnihelp$2;-><init>()V

    invoke-virtual {v5, v1, v6, v7}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 419
    const v6, 0x104000a

    new-instance v7, Lcom/softstar/swd3e/jnihelp$3;

    invoke-direct {v7}, Lcom/softstar/swd3e/jnihelp$3;-><init>()V

    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 494
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 495
    .local v4, "mutiItemDialog":Landroid/app/AlertDialog;
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 497
    return-void

    .line 403
    .end local v0    # "builder":Landroid/app/AlertDialog$Builder;
    .end local v4    # "mutiItemDialog":Landroid/app/AlertDialog;
    :cond_2
    sget v5, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    if-ne v5, v9, :cond_3

    .line 404
    sput v10, Lcom/softstar/swd3e/jnihelp;->OptionChecks:I

    goto :goto_0

    .line 406
    :cond_3
    sput v9, Lcom/softstar/swd3e/jnihelp;->OptionChecks:I

    goto :goto_0
.end method

.method public static SetGameMode(I)V
    .locals 5
    .param p0, "stat"    # I

    .prologue
    const/4 v4, -0x1

    .line 504
    const/4 v1, -0x1

    .line 505
    .local v1, "mode":I
    sget v0, Lcom/softstar/swd3e/jnihelp;->lastADstat:I

    .line 507
    .local v0, "last":I
    if-ne p0, v4, :cond_1

    .line 508
    move p0, v0

    .line 511
    :goto_0
    sput p0, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    .line 513
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-nez v2, :cond_4

    .line 515
    sparse-switch p0, :sswitch_data_0

    .line 567
    const/4 v1, 0x2

    .line 609
    :goto_1
    if-eq v1, v4, :cond_0

    sget v2, Lcom/softstar/swd3e/jnihelp;->lastADmode:I

    if-ne v2, v1, :cond_5

    .line 613
    :cond_0
    :goto_2
    :sswitch_0
    return-void

    .line 510
    :cond_1
    sput p0, Lcom/softstar/swd3e/jnihelp;->lastADstat:I

    goto :goto_0

    .line 519
    :sswitch_1
    const/4 v1, 0x1

    .line 520
    goto :goto_1

    .line 522
    :sswitch_2
    const/4 v1, 0x2

    .line 523
    goto :goto_1

    .line 525
    :sswitch_3
    const/4 v1, 0x3

    .line 526
    goto :goto_1

    .line 528
    :sswitch_4
    const/4 v1, 0x2

    .line 529
    goto :goto_1

    .line 540
    :sswitch_5
    const/4 v1, 0x1

    .line 541
    goto :goto_1

    .line 543
    :sswitch_6
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->sw_video:Z

    if-eqz v2, :cond_2

    .line 544
    const/4 v1, 0x2

    goto :goto_1

    .line 546
    :cond_2
    const/4 v1, 0x1

    .line 547
    goto :goto_1

    .line 549
    :sswitch_7
    const/4 v1, 0x2

    .line 550
    goto :goto_1

    .line 552
    :sswitch_8
    sget-boolean v2, Lcom/softstar/swd3e/ADControl;->sw_store:Z

    if-eqz v2, :cond_3

    .line 553
    const/4 v1, 0x2

    goto :goto_1

    .line 555
    :cond_3
    const/4 v1, 0x1

    .line 556
    goto :goto_1

    .line 558
    :sswitch_9
    const/4 v1, 0x1

    .line 559
    const-string v2, "setmode9"

    const-string v3, "BANNER close"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 563
    :sswitch_a
    const/4 v1, 0x2

    .line 564
    const-string v2, "setmode10"

    const-string v3, "BANNER open"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 574
    :cond_4
    packed-switch p0, :pswitch_data_0

    .line 605
    const/4 v1, 0x2

    goto :goto_1

    .line 578
    :pswitch_0
    const/4 v1, 0x2

    .line 579
    goto :goto_1

    .line 581
    :pswitch_1
    const/4 v1, 0x2

    .line 582
    goto :goto_1

    .line 584
    :pswitch_2
    const/4 v1, 0x3

    .line 585
    goto :goto_1

    .line 587
    :pswitch_3
    const/4 v1, 0x2

    .line 588
    goto :goto_1

    .line 590
    :pswitch_4
    const/4 v1, 0x2

    .line 591
    goto :goto_1

    .line 593
    :pswitch_5
    const/4 v1, 0x2

    .line 594
    goto :goto_1

    .line 596
    :pswitch_6
    const/4 v1, 0x2

    .line 597
    goto :goto_1

    .line 599
    :pswitch_7
    const/4 v1, 0x2

    .line 600
    goto :goto_1

    .line 602
    :pswitch_8
    const/4 v1, 0x2

    .line 603
    goto :goto_1

    .line 610
    :cond_5
    sput v1, Lcom/softstar/swd3e/jnihelp;->lastADmode:I

    .line 611
    sput v1, Lcom/softstar/swd3e/ADControl;->adReq:I

    .line 612
    const-string v2, "SetGameMode"

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 515
    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_1
        0x0 -> :sswitch_1
        0x1 -> :sswitch_2
        0x2 -> :sswitch_3
        0x3 -> :sswitch_4
        0x4 -> :sswitch_0
        0x5 -> :sswitch_5
        0x6 -> :sswitch_6
        0x7 -> :sswitch_7
        0x8 -> :sswitch_8
        0x9 -> :sswitch_9
        0xa -> :sswitch_a
        0xc8 -> :sswitch_a
    .end sparse-switch

    .line 574
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method static synthetic access$0(I)V
    .locals 0

    .prologue
    .line 387
    sput p0, Lcom/softstar/swd3e/jnihelp;->OptionChecks:I

    return-void
.end method

.method static synthetic access$1()I
    .locals 1

    .prologue
    .line 387
    sget v0, Lcom/softstar/swd3e/jnihelp;->OptionChecks:I

    return v0
.end method

.method public static copyDirectory(Ljava/io/File;Ljava/io/File;Z)V
    .locals 11
    .param p0, "sourceLocation"    # Ljava/io/File;
    .param p1, "targetLocation"    # Ljava/io/File;
    .param p2, "overwrite"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 699
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 700
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-nez v8, :cond_0

    .line 701
    new-instance v8, Ljava/io/IOException;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Cannot create dir "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 704
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    .line 705
    .local v2, "children":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v8, v2

    if-lt v4, v8, :cond_2

    .line 735
    .end local v2    # "children":[Ljava/lang/String;
    .end local v4    # "i":I
    :cond_1
    :goto_1
    return-void

    .line 706
    .restart local v2    # "children":[Ljava/lang/String;
    .restart local v4    # "i":I
    :cond_2
    new-instance v8, Ljava/io/File;

    aget-object v9, v2, v4

    invoke-direct {v8, p0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 707
    new-instance v9, Ljava/io/File;

    aget-object v10, v2, v4

    invoke-direct {v9, p1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 706
    invoke-static {v8, v9, p2}, Lcom/softstar/swd3e/jnihelp;->copyDirectory(Ljava/io/File;Ljava/io/File;Z)V

    .line 705
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 712
    .end local v2    # "children":[Ljava/lang/String;
    .end local v4    # "i":I
    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 713
    .local v3, "directory":Ljava/io/File;
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-nez v8, :cond_4

    .line 714
    new-instance v8, Ljava/io/IOException;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Cannot create dir "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 717
    :cond_4
    const/4 v1, 0x1

    .line 718
    .local v1, "cancopy":Z
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_5

    if-nez p2, :cond_5

    .line 719
    const/4 v1, 0x0

    .line 720
    :cond_5
    if-eqz v1, :cond_1

    .line 722
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 723
    .local v5, "in":Ljava/io/InputStream;
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 726
    .local v7, "out":Ljava/io/OutputStream;
    const/16 v8, 0x400

    new-array v0, v8, [B

    .line 728
    .local v0, "buf":[B
    :goto_2
    invoke-virtual {v5, v0}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .local v6, "len":I
    if-gtz v6, :cond_6

    .line 731
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 732
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    goto :goto_1

    .line 729
    :cond_6
    const/4 v8, 0x0

    invoke-virtual {v7, v0, v8, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_2
.end method

.method private static copyFile(Ljava/lang/String;)I
    .locals 13
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    const/4 v12, 0x0

    .line 775
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 776
    .local v2, "context":Landroid/content/Context;
    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 778
    .local v0, "assetManager":Landroid/content/res/AssetManager;
    const/4 v5, 0x0

    .line 779
    .local v5, "in":Ljava/io/InputStream;
    const/4 v7, 0x0

    .line 780
    .local v7, "out":Ljava/io/OutputStream;
    const/4 v6, 0x0

    .line 781
    .local v6, "newFileName":Ljava/lang/String;
    const-string v10, ".jpg"

    invoke-virtual {p0, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 782
    new-instance v10, Ljava/lang/StringBuilder;

    sget-object v11, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v11

    add-int/lit8 v11, v11, -0x4

    invoke-virtual {p0, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 785
    :goto_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 786
    .local v4, "f":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 787
    const/4 v10, 0x2

    .line 808
    :goto_1
    return v10

    .line 784
    .end local v4    # "f":Ljava/io/File;
    :cond_0
    new-instance v10, Ljava/lang/StringBuilder;

    sget-object v11, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 789
    .restart local v4    # "f":Ljava/io/File;
    :cond_1
    :try_start_0
    const-string v10, "tag"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "copyFile() "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-virtual {v0, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 791
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 793
    .end local v7    # "out":Ljava/io/OutputStream;
    .local v8, "out":Ljava/io/OutputStream;
    const/16 v10, 0x400

    :try_start_1
    new-array v1, v10, [B

    .line 795
    .local v1, "buffer":[B
    :goto_2
    invoke-virtual {v5, v1}, Ljava/io/InputStream;->read([B)I

    move-result v9

    .local v9, "read":I
    const/4 v10, -0x1

    if-ne v9, v10, :cond_2

    .line 798
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 799
    const/4 v5, 0x0

    .line 800
    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V

    .line 801
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 802
    const/4 v7, 0x0

    .line 808
    .end local v1    # "buffer":[B
    .end local v8    # "out":Ljava/io/OutputStream;
    .end local v9    # "read":I
    .restart local v7    # "out":Ljava/io/OutputStream;
    :goto_3
    const/4 v10, 0x1

    goto :goto_1

    .line 796
    .end local v7    # "out":Ljava/io/OutputStream;
    .restart local v1    # "buffer":[B
    .restart local v8    # "out":Ljava/io/OutputStream;
    .restart local v9    # "read":I
    :cond_2
    const/4 v10, 0x0

    invoke-virtual {v8, v1, v10, v9}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 804
    .end local v1    # "buffer":[B
    .end local v9    # "read":I
    :catch_0
    move-exception v3

    move-object v7, v8

    .line 805
    .end local v8    # "out":Ljava/io/OutputStream;
    .local v3, "e":Ljava/lang/Exception;
    .restart local v7    # "out":Ljava/io/OutputStream;
    :goto_4
    const-string v10, "tag"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Exception in copyFile() of "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    const-string v10, "tag"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Exception in copyFile() "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 804
    .end local v3    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    goto :goto_4
.end method

.method private static copyFileOrDir(Ljava/lang/String;)V
    .locals 11
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 738
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 739
    .local v2, "context":Landroid/content/Context;
    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 740
    .local v0, "assetManager":Landroid/content/res/AssetManager;
    const/4 v1, 0x0

    .line 742
    .local v1, "assets":[Ljava/lang/String;
    :try_start_0
    const-string v8, "tag"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "copyFileOrDir() "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    invoke-virtual {v0, p0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 744
    array-length v8, v1

    if-nez v8, :cond_1

    .line 746
    invoke-static {p0}, Lcom/softstar/swd3e/jnihelp;->copyFile(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_0

    .line 772
    :cond_0
    :goto_0
    return-void

    .line 748
    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    sget-object v9, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 749
    .local v5, "fullPath":Ljava/lang/String;
    const-string v8, "tag"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "path="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 751
    .local v3, "dir":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_2

    const-string v8, "images"

    invoke-virtual {p0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    const-string v8, "sounds"

    invoke-virtual {p0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    const-string v8, "webkit"

    invoke-virtual {p0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 752
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-nez v8, :cond_4

    .line 753
    const-string v8, "tag"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "could not create dir "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    :cond_2
    :goto_1
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2
    array-length v8, v1

    if-ge v6, v8, :cond_0

    .line 760
    const-string v8, ""

    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 761
    const-string v7, ""

    .line 765
    .local v7, "p":Ljava/lang/String;
    :goto_3
    const-string v8, "images"

    invoke-virtual {p0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "sounds"

    invoke-virtual {p0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "webkit"

    invoke-virtual {p0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 766
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v9, v1, v6

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/softstar/swd3e/jnihelp;->copyFileOrDir(Ljava/lang/String;)V

    .line 758
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 756
    .end local v6    # "i":I
    .end local v7    # "p":Ljava/lang/String;
    :cond_4
    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-virtual {v3, v8, v9}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 769
    .end local v3    # "dir":Ljava/io/File;
    .end local v5    # "fullPath":Ljava/lang/String;
    :catch_0
    move-exception v4

    .line 770
    .local v4, "ex":Ljava/io/IOException;
    const-string v8, "tag"

    const-string v9, "I/O Exception"

    invoke-static {v8, v9, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    .line 763
    .end local v4    # "ex":Ljava/io/IOException;
    .restart local v3    # "dir":Ljava/io/File;
    .restart local v5    # "fullPath":Ljava/lang/String;
    .restart local v6    # "i":I
    :cond_5
    :try_start_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v7

    .restart local v7    # "p":Ljava/lang/String;
    goto :goto_3
.end method

.method public static getAPKXfd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 2
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 160
    sget-object v1, Lcom/softstar/swd3e/jnihelp;->expansionFile:Lcom/android/vending/expansion/zipfile/ZipResourceFile;

    invoke-virtual {v1, p0}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getAssetFileDescriptor(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 161
    .local v0, "afd":Landroid/content/res/AssetFileDescriptor;
    if-nez v0, :cond_0

    .line 162
    const-string v1, "getAPKXfd"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :cond_0
    return-object v0
.end method

.method public static getDownloadDir()Ljava/lang/String;
    .locals 1

    .prologue
    .line 500
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSettings(Landroid/content/Context;)V
    .locals 6
    .param p0, "c"    # Landroid/content/Context;

    .prologue
    const/4 v5, 0x0

    .line 333
    sput-object p0, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    .line 334
    sget-object v3, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    sget-object v4, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 335
    .local v2, "settings":Landroid/content/SharedPreferences;
    const-string v3, "DataPlace"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    .line 336
    const-string v3, "DataLocation"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    .line 337
    const-string v3, "SavePlace"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    .line 338
    const-string v3, "SaveLocation"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 339
    const-string v3, "InstalledAPKXver"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/jnihelp;->InstalledAPKX:I

    .line 340
    const-string v3, "UsingAPKXpath"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/jnihelp;->APKX:Ljava/lang/String;

    .line 341
    sget-boolean v3, Lcom/softstar/swd3e/jnihelp;->runninginit:Z

    if-nez v3, :cond_0

    .line 343
    const/4 v3, 0x1

    sput-boolean v3, Lcom/softstar/swd3e/jnihelp;->runninginit:Z

    .line 344
    sget v3, Lcom/softstar/swd3e/jnihelp;->InstalledAPKX:I

    if-nez v3, :cond_0

    .line 346
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 347
    .local v0, "TargetPath":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 348
    .local v1, "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3

    .line 350
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_1

    .line 373
    .end local v0    # "TargetPath":Ljava/lang/String;
    .end local v1    # "dir":Ljava/io/File;
    :cond_0
    :goto_0
    return-void

    .line 352
    .restart local v0    # "TargetPath":Ljava/lang/String;
    .restart local v1    # "dir":Ljava/io/File;
    :cond_1
    const/4 v1, 0x0

    .line 353
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/Save"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 354
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 355
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 356
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 368
    :cond_2
    sput-object v0, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    .line 369
    const/4 v3, 0x2

    sput v3, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    .line 370
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    goto :goto_0

    .line 361
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/Save"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 362
    const/4 v1, 0x0

    .line 363
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 364
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 365
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0
.end method

.method public static getTrueSDCardPath(FZZ)Ljava/util/ArrayList;
    .locals 11
    .param p0, "mixsize"    # F
    .param p1, "addsize"    # Z
    .param p2, "addGameID"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FZZ)",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v10, 0x0

    .line 293
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 295
    .local v4, "mStringList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :try_start_0
    new-instance v5, Ljava/io/File;

    const-string v7, "/proc/mounts"

    invoke-direct {v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 296
    .local v5, "mountFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 297
    new-instance v6, Ljava/util/Scanner;

    invoke-direct {v6, v5}, Ljava/util/Scanner;-><init>(Ljava/io/File;)V

    .line 298
    .local v6, "scanner":Ljava/util/Scanner;
    :cond_0
    :goto_0
    invoke-virtual {v6}, Ljava/util/Scanner;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2

    .line 323
    invoke-virtual {v6}, Ljava/util/Scanner;->close()V

    .line 328
    .end local v5    # "mountFile":Ljava/io/File;
    .end local v6    # "scanner":Ljava/util/Scanner;
    :cond_1
    :goto_1
    return-object v4

    .line 299
    .restart local v5    # "mountFile":Ljava/io/File;
    .restart local v6    # "scanner":Ljava/util/Scanner;
    :cond_2
    invoke-virtual {v6}, Ljava/util/Scanner;->nextLine()Ljava/lang/String;

    move-result-object v2

    .line 300
    .local v2, "line":Ljava/lang/String;
    const-string v7, "/dev/block/vold/"

    invoke-virtual {v2, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 302
    const-string v7, " "

    invoke-virtual {v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 303
    .local v3, "lineElements":[Ljava/lang/String;
    const/4 v0, 0x0

    .line 305
    .local v0, "avaM":F
    new-instance v7, Ljava/io/File;

    const/4 v8, 0x1

    aget-object v8, v3, v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lcom/softstar/swd3e/jnihelp;->megabytesAvailable(Ljava/io/File;)F

    move-result v0

    .line 307
    cmpl-float v7, p0, v10

    if-ltz v7, :cond_0

    cmpl-float v7, v0, v10

    if-lez v7, :cond_0

    cmpl-float v7, v0, p0

    if-gtz v7, :cond_3

    cmpl-float v7, p0, v10

    if-nez v7, :cond_0

    .line 309
    :cond_3
    if-eqz p1, :cond_5

    .line 310
    if-eqz p2, :cond_4

    .line 311
    new-instance v7, Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-object v8, v3, v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "M)"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 319
    :goto_2
    const-string v7, "sdpath"

    new-instance v8, Ljava/lang/StringBuilder;

    const/4 v9, 0x1

    aget-object v9, v3, v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " size:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 325
    .end local v0    # "avaM":F
    .end local v2    # "line":Ljava/lang/String;
    .end local v3    # "lineElements":[Ljava/lang/String;
    .end local v5    # "mountFile":Ljava/io/File;
    .end local v6    # "scanner":Ljava/util/Scanner;
    :catch_0
    move-exception v1

    .line 326
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_1

    .line 313
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v0    # "avaM":F
    .restart local v2    # "line":Ljava/lang/String;
    .restart local v3    # "lineElements":[Ljava/lang/String;
    .restart local v5    # "mountFile":Ljava/io/File;
    .restart local v6    # "scanner":Ljava/util/Scanner;
    :cond_4
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-object v8, v3, v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, "("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "M)"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 315
    :cond_5
    if-eqz p2, :cond_6

    .line 316
    new-instance v7, Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-object v8, v3, v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 318
    :cond_6
    const/4 v7, 0x1

    aget-object v7, v3, v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2
.end method

.method public static init(Landroid/content/Context;)V
    .locals 0
    .param p0, "c"    # Landroid/content/Context;

    .prologue
    .line 66
    sput-object p0, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    .line 67
    return-void
.end method

.method public static isExists(Ljava/lang/String;)Z
    .locals 2
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 616
    const/4 v1, 0x0

    .line 617
    .local v1, "ret":Z
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 618
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    .line 619
    const/4 v0, 0x0

    .line 620
    return v1
.end method

.method public static megabytesAvailable(Ljava/io/File;)F
    .locals 8
    .param p0, "f"    # Ljava/io/File;

    .prologue
    .line 268
    const-wide/16 v0, 0x0

    .line 271
    .local v0, "bytesAvailable":J
    :try_start_0
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 272
    .local v2, "stat":Landroid/os/StatFs;
    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSize()I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBlocks()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    int-to-long v6, v3

    mul-long v0, v4, v6

    .line 277
    .end local v2    # "stat":Landroid/os/StatFs;
    :goto_0
    long-to-float v3, v0

    const/high16 v4, 0x49800000    # 1048576.0f

    div-float/2addr v3, v4

    return v3

    .line 274
    :catch_0
    move-exception v3

    goto :goto_0
.end method

.method public static nativeGetGAMESAVEPath()Ljava/lang/String;
    .locals 3

    .prologue
    .line 638
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 639
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 640
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/Save"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 641
    :goto_0
    return-object v1

    :cond_0
    sget-object v1, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    goto :goto_0
.end method

.method public static nativeGetInterPath()Ljava/lang/String;
    .locals 2

    .prologue
    .line 671
    sget-object v0, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    .line 674
    :goto_0
    return-object v0

    .line 672
    :cond_0
    const-string v0, "nativeGetInterPath"

    sget-object v1, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    sget-object v0, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    .line 674
    sget-object v0, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    goto :goto_0
.end method

.method public static nativeGetSDPath()Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 654
    sget-object v3, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 655
    sget-object v1, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    .line 665
    .local v0, "file":Ljava/io/File;
    :cond_0
    :goto_0
    return-object v1

    .line 657
    .end local v0    # "file":Ljava/io/File;
    :cond_1
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mounted"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    move-object v1, v2

    .line 658
    goto :goto_0

    .line 659
    :cond_2
    sget-object v3, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    .line 660
    .local v1, "path":Ljava/lang/String;
    const-string v3, "nativeGetSDPath"

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 663
    .restart local v0    # "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    move-object v1, v2

    .line 664
    goto :goto_0
.end method

.method public static nativeGetTargetPath()Ljava/lang/String;
    .locals 2

    .prologue
    .line 646
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 647
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 648
    sget-object v1, Lcom/softstar/swd3e/jnihelp;->Inter_BASE_PATH:Ljava/lang/String;

    .line 649
    :goto_0
    return-object v1

    :cond_0
    sget-object v1, Lcom/softstar/swd3e/jnihelp;->TARGET_BASE_PATH:Ljava/lang/String;

    goto :goto_0
.end method

.method public static setSettings()V
    .locals 5

    .prologue
    .line 376
    sget-object v2, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    sget-object v3, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 377
    .local v1, "settings":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 378
    .local v0, "PE":Landroid/content/SharedPreferences$Editor;
    const-string v2, "InstalledAPKXver"

    sget v3, Lcom/softstar/swd3e/jnihelp;->InstalledAPKX:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 379
    const-string v2, "DataPlace"

    sget v3, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 380
    const-string v2, "SavePlace"

    sget v3, Lcom/softstar/swd3e/jnihelp;->savePlace:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 381
    const-string v2, "DataLocation"

    sget-object v3, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 382
    const-string v2, "SaveLocation"

    sget-object v3, Lcom/softstar/swd3e/jnihelp;->GAMESAVE_PATH:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 383
    const-string v2, "UsingAPKXpath"

    sget-object v3, Lcom/softstar/swd3e/jnihelp;->APKX:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 384
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 385
    return-void
.end method

.method public static showAleartDialog(II)V
    .locals 3
    .param p0, "title"    # I
    .param p1, "msg"    # I

    .prologue
    .line 255
    new-instance v0, Landroid/app/AlertDialog$Builder;

    sget-object v1, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 256
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 257
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 258
    const v1, 0x104000a

    new-instance v2, Lcom/softstar/swd3e/jnihelp$1;

    invoke-direct {v2}, Lcom/softstar/swd3e/jnihelp$1;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 263
    const v1, 0x1080027

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 265
    return-void
.end method
