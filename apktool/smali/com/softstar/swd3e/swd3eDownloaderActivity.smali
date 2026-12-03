.class public Lcom/softstar/swd3e/swd3eDownloaderActivity;
.super Landroid/app/Activity;
.source "swd3eDownloaderActivity.java"

# interfaces
.implements Lcom/google/android/vending/expansion/downloader/IDownloaderClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;,
        Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;,
        Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;
    }
.end annotation


# static fields
.field private static final CheckTargetFile:Ljava/lang/String; = "/huge.lmf"

.field private static final LOG_TAG:Ljava/lang/String; = "LVLDownloader"

.field private static final SMOOTHING_FACTOR:F = 0.005f

.field private static dTask:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync; = null

.field private static final needInstallSize:F = 1500.0f

.field public static url360:Ljava/lang/String;

.field private static final xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;


# instance fields
.field public ApkxTarget:Ljava/lang/String;

.field public ApkxTargetavaM:F

.field public ApkxTargetname:Ljava/lang/String;

.field public apkxSize:J

.field private conexion:Ljava/net/HttpURLConnection;

.field private context:Landroid/content/Context;

.field private input:Ljava/io/InputStream;

.field private is360download:Z

.field private isDoing:Z

.field private isUnzipMode:Z

.field private mAverageSpeed:Landroid/widget/TextView;

.field private mCancelValidation:Z

.field private mCellMessage:Landroid/view/View;

.field private mDashboard:Landroid/view/View;

.field private mDownloaderClientStub:Lcom/google/android/vending/expansion/downloader/IStub;

.field private mPB:Landroid/widget/ProgressBar;

.field private mPauseButton:Landroid/widget/Button;

.field private mProgressFraction:Landroid/widget/TextView;

.field private mProgressPercent:Landroid/widget/TextView;

.field private mRemoteService:Lcom/google/android/vending/expansion/downloader/IDownloaderService;

.field private mState:I

.field private mStatePaused:Z

.field private mStatusText:Landroid/widget/TextView;

.field private mTimeRemaining:Landroid/widget/TextView;

.field private mWiFiSettingsButton:Landroid/widget/Button;

.field public mutiItemDialog:Landroid/app/AlertDialog;

.field private output:Ljava/io/OutputStream;

.field unzipLocation:Ljava/lang/String;

.field zipFile:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 96
    const-string v0, "http://m.shouji.360tpcdn.com/static/partner/"

    sput-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->url360:Ljava/lang/String;

    .line 163
    new-array v0, v6, [Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    const/4 v1, 0x0

    .line 164
    new-instance v2, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    .line 166
    const/16 v3, 0x38

    .line 168
    const-wide/32 v4, 0x5f6a84c4

    .line 164
    invoke-direct {v2, v6, v3, v4, v5}, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;-><init>(ZIJ)V

    aput-object v2, v0, v1

    .line 163
    sput-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    .line 779
    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 95
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 231
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->apkxSize:J

    .line 774
    iput-boolean v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->isUnzipMode:Z

    .line 775
    const-string v0, ""

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTarget:Ljava/lang/String;

    .line 776
    const/4 v0, 0x0

    iput v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetavaM:F

    .line 778
    const-string v0, ""

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetname:Ljava/lang/String;

    .line 780
    iput-boolean v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->is360download:Z

    .line 1158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/here your unzip file name/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    .line 1159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/here your zip file.zip"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->zipFile:Ljava/lang/String;

    .line 1300
    iput-boolean v2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->isDoing:Z

    .line 1301
    iput-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->input:Ljava/io/InputStream;

    .line 1302
    iput-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->output:Ljava/io/OutputStream;

    .line 1303
    iput-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->conexion:Ljava/net/HttpURLConnection;

    .line 95
    return-void
.end method

.method static synthetic access$0(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V
    .locals 0

    .prologue
    .line 744
    invoke-direct {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->gohome()V

    return-void
.end method

.method static synthetic access$1(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 754
    invoke-direct {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->zipfinish()V

    return-void
.end method

.method static synthetic access$10(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V
    .locals 0

    .prologue
    .line 351
    iput-boolean p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mCancelValidation:Z

    return-void
.end method

.method static synthetic access$11(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z
    .locals 1

    .prologue
    .line 351
    iget-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mCancelValidation:Z

    return v0
.end method

.method static synthetic access$12(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z
    .locals 1

    .prologue
    .line 116
    iget-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mStatePaused:Z

    return v0
.end method

.method static synthetic access$13(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Lcom/google/android/vending/expansion/downloader/IDownloaderService;
    .locals 1

    .prologue
    .line 119
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mRemoteService:Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    return-object v0
.end method

.method static synthetic access$14(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V
    .locals 0

    .prologue
    .line 130
    invoke-direct {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->setButtonPausedState(Z)V

    return-void
.end method

.method static synthetic access$2(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 103
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->context:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$3(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Z
    .locals 1

    .prologue
    .line 1300
    iget-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->isDoing:Z

    return v0
.end method

.method static synthetic access$4(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V
    .locals 0

    .prologue
    .line 1300
    iput-boolean p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->isDoing:Z

    return-void
.end method

.method static synthetic access$5(Lcom/softstar/swd3e/swd3eDownloaderActivity;Z)V
    .locals 0

    .prologue
    .line 780
    iput-boolean p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->is360download:Z

    return-void
.end method

.method static synthetic access$6(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;
    .locals 1

    .prologue
    .line 110
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDashboard:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$7(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/view/View;
    .locals 1

    .prologue
    .line 111
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mCellMessage:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$8(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 104
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mStatusText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$9(Lcom/softstar/swd3e/swd3eDownloaderActivity;)Landroid/widget/Button;
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPauseButton:Landroid/widget/Button;

    return-object v0
.end method

.method private gohome()V
    .locals 4

    .prologue
    .line 746
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 747
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 748
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 749
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x4000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 750
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "EXIT"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 751
    invoke-virtual {p0, v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 752
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V

    .line 753
    return-void
.end method

.method private initializeDownloadUI()V
    .locals 4

    .prologue
    const/16 v3, 0x8

    .line 533
    .line 534
    const-class v1, Lcom/softstar/swd3e/swd3eDownloaderService;

    .line 533
    invoke-static {p0, v1}, Lcom/google/android/vending/expansion/downloader/DownloaderClientMarshaller;->CreateStub(Lcom/google/android/vending/expansion/downloader/IDownloaderClient;Ljava/lang/Class;)Lcom/google/android/vending/expansion/downloader/IStub;

    move-result-object v1

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDownloaderClientStub:Lcom/google/android/vending/expansion/downloader/IStub;

    .line 535
    const/high16 v1, 0x7f030000

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->setContentView(I)V

    .line 537
    const v1, 0x7f0b0018

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPB:Landroid/widget/ProgressBar;

    .line 538
    const v1, 0x7f0b0014

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mStatusText:Landroid/widget/TextView;

    .line 539
    const v1, 0x7f0b0016

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mProgressFraction:Landroid/widget/TextView;

    .line 540
    const v1, 0x7f0b0017

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mProgressPercent:Landroid/widget/TextView;

    .line 541
    const v1, 0x7f0b0019

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mAverageSpeed:Landroid/widget/TextView;

    .line 542
    const v1, 0x7f0b001a

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mTimeRemaining:Landroid/widget/TextView;

    .line 543
    const v1, 0x7f0b0015

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDashboard:Landroid/view/View;

    .line 544
    const v1, 0x7f0b001e

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mCellMessage:Landroid/view/View;

    .line 545
    const v1, 0x7f0b001c

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPauseButton:Landroid/widget/Button;

    .line 546
    const v1, 0x7f0b0023

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mWiFiSettingsButton:Landroid/widget/Button;

    .line 547
    iget-boolean v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->isUnzipMode:Z

    if-eqz v1, :cond_0

    .line 549
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPauseButton:Landroid/widget/Button;

    const v2, 0x7f050075

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(I)V

    .line 550
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mProgressFraction:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 551
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPB:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 552
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mProgressPercent:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 553
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPauseButton:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 555
    :cond_0
    sget-boolean v1, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v1, :cond_1

    .line 556
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPauseButton:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 557
    :cond_1
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPauseButton:Landroid/widget/Button;

    new-instance v2, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;

    invoke-direct {v2, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$2;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 570
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mWiFiSettingsButton:Landroid/widget/Button;

    new-instance v2, Lcom/softstar/swd3e/swd3eDownloaderActivity$3;

    invoke-direct {v2, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$3;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 578
    const v1, 0x7f0b0022

    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 579
    .local v0, "resumeOnCell":Landroid/widget/Button;
    new-instance v1, Lcom/softstar/swd3e/swd3eDownloaderActivity$4;

    invoke-direct {v1, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$4;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 588
    return-void
.end method

.method private setButtonPausedState(Z)V
    .locals 2
    .param p1, "paused"    # Z

    .prologue
    .line 131
    iput-boolean p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mStatePaused:Z

    .line 132
    if-eqz p1, :cond_0

    const v0, 0x7f050074

    .line 134
    .local v0, "stringResourceID":I
    :goto_0
    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPauseButton:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(I)V

    .line 135
    return-void

    .line 133
    .end local v0    # "stringResourceID":I
    :cond_0
    const v0, 0x7f050073

    goto :goto_0
.end method

.method private setState(I)V
    .locals 2
    .param p1, "newState"    # I

    .prologue
    .line 124
    iget v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mState:I

    if-eq v0, p1, :cond_0

    .line 125
    iput p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mState:I

    .line 126
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mStatusText:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/google/android/vending/expansion/downloader/Helpers;->getDownloaderStringResourceIDFromState(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 128
    :cond_0
    return-void
.end method

.method private zipfinish()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 756
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v2

    .line 757
    .local v2, "path":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 759
    .local v0, "fileForOldFile":Ljava/io/File;
    sget-object v3, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    iget v3, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileVersion:I

    sput v3, Lcom/softstar/swd3e/jnihelp;->InstalledAPKX:I

    .line 760
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    .line 761
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 763
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 767
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 768
    .local v1, "intent":Landroid/content/Intent;
    const-class v3, Lcom/softstar/swd3e/SDLActivity;

    invoke-virtual {v1, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 769
    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 770
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V

    .line 772
    return-void
.end method


# virtual methods
.method CheckAPKXisUnpack()Z
    .locals 6

    .prologue
    .line 334
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 335
    .local v0, "fileForNewFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 336
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x2

    cmp-long v1, v2, v4

    if-nez v1, :cond_0

    .line 337
    const/4 v1, 0x1

    .line 340
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method GetAPKXPath()Ljava/lang/String;
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 282
    sget-object v6, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    aget-object v6, v6, v8

    iget-boolean v6, v6, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mIsMain:Z

    sget-object v7, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    aget-object v7, v7, v8

    iget v7, v7, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileVersion:I

    invoke-static {p0, v6, v7}, Lcom/google/android/vending/expansion/downloader/Helpers;->getExpansionAPKFileName(Landroid/content/Context;ZI)Ljava/lang/String;

    move-result-object v3

    .line 283
    .local v3, "fn":Ljava/lang/String;
    invoke-static {p0, v3}, Lcom/google/android/vending/expansion/downloader/Helpers;->generateSaveFileName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 285
    .local v0, "apkx":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 286
    .local v1, "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v6, v0

    .line 330
    :goto_0
    return-object v6

    .line 289
    :cond_0
    const/4 v1, 0x0

    .line 290
    sget-object v6, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v6}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    .line 291
    .local v2, "downloadpath":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 292
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 293
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    move-object v6, v0

    .line 294
    goto :goto_0

    .line 296
    :cond_1
    const/4 v1, 0x0

    .line 297
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 298
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 299
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v6, v0

    .line 300
    goto :goto_0

    .line 301
    :cond_2
    const/4 v1, 0x0

    .line 303
    const/4 v6, 0x0

    invoke-static {v6, v8, v8}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v5

    .line 304
    .local v5, "paths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ltz v6, :cond_3

    .line 306
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lt v4, v6, :cond_4

    .line 330
    .end local v4    # "i":I
    :cond_3
    invoke-static {p0, v3}, Lcom/google/android/vending/expansion/downloader/Helpers;->generateSaveFileName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 308
    .restart local v4    # "i":I
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 309
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 310
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_5

    move-object v6, v0

    .line 311
    goto/16 :goto_0

    .line 312
    :cond_5
    const/4 v1, 0x0

    .line 313
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 314
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 315
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_6

    move-object v6, v0

    .line 316
    goto/16 :goto_0

    .line 317
    :cond_6
    const/4 v1, 0x0

    .line 318
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 319
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 320
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_7

    move-object v6, v0

    .line 321
    goto/16 :goto_0

    .line 322
    :cond_7
    const/4 v1, 0x0

    .line 323
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/softstar/swd3e/jnihelp;->GameID:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 324
    new-instance v1, Ljava/io/File;

    .end local v1    # "dir":Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 325
    .restart local v1    # "dir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_8

    move-object v6, v0

    .line 326
    goto/16 :goto_0

    .line 327
    :cond_8
    const/4 v1, 0x0

    .line 306
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1
.end method

.method checkInstalled()Z
    .locals 5

    .prologue
    const/4 v2, 0x1

    .line 195
    sget v3, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    if-nez v3, :cond_2

    sget-object v3, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    const-string v4, ""

    if-ne v3, v4, :cond_2

    .line 197
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/huge.lmf"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 198
    .local v0, "cfile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 200
    sget-object v3, Lcom/softstar/swd3e/jnihelp;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    .line 229
    :cond_0
    :goto_0
    return v2

    .line 205
    :cond_1
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findInstalledData()Ljava/lang/String;

    move-result-object v1

    .line 206
    .local v1, "find":Ljava/lang/String;
    if-eqz v1, :cond_3

    .line 208
    sput v2, Lcom/softstar/swd3e/jnihelp;->dataPlace:I

    .line 209
    sput-object v1, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    .line 210
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    goto :goto_0

    .line 217
    .end local v0    # "cfile":Ljava/io/File;
    .end local v1    # "find":Ljava/lang/String;
    :cond_2
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/huge.lmf"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 218
    .restart local v0    # "cfile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 222
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->findInstalledData()Ljava/lang/String;

    move-result-object v1

    .line 223
    .restart local v1    # "find":Ljava/lang/String;
    if-eqz v1, :cond_3

    .line 225
    sput-object v1, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    goto :goto_0

    .line 229
    :cond_3
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public deleteOldGameData(Ljava/lang/String;)V
    .locals 6
    .param p1, "destpath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 672
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 673
    .local v0, "dest":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_1

    .line 690
    :cond_0
    :goto_0
    return-void

    .line 674
    :cond_1
    const/4 v0, 0x0

    .line 675
    new-instance v3, Ljava/util/zip/ZipFile;

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->zipFile:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 677
    .local v3, "zipfile":Ljava/util/zip/ZipFile;
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-nez v4, :cond_3

    .line 689
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    goto :goto_0

    .line 678
    :cond_3
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    .line 680
    .local v2, "entry":Ljava/util/zip/ZipEntry;
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_2

    .line 682
    new-instance v0, Ljava/io/File;

    .end local v0    # "dest":Ljava/io/File;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 683
    .restart local v0    # "dest":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 684
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 685
    :cond_4
    const/4 v0, 0x0

    goto :goto_1
.end method

.method expansionFilesDelivered()I
    .locals 10

    .prologue
    const/4 v4, 0x0

    .line 244
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v0

    .line 245
    .local v0, "apkx":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 258
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 260
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    sget-object v5, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    aget-object v5, v5, v4

    iget-wide v8, v5, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileSize:J

    cmp-long v5, v6, v8

    if-nez v5, :cond_1

    .line 262
    sget-object v5, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    aget-object v4, v5, v4

    iget v4, v4, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileVersion:I

    sput v4, Lcom/softstar/swd3e/jnihelp;->InstalledAPKX:I

    .line 263
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    .line 264
    const/4 v4, 0x1

    .line 278
    :cond_0
    return v4

    .line 270
    :cond_1
    sget-object v6, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    array-length v7, v6

    move v5, v4

    :goto_0
    if-ge v5, v7, :cond_0

    aget-object v3, v6, v5

    .line 271
    .local v3, "xf":Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;
    iget-wide v8, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileSize:J

    iput-wide v8, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->apkxSize:J

    .line 272
    iget-boolean v8, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mIsMain:Z

    iget v9, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileVersion:I

    invoke-static {p0, v8, v9}, Lcom/google/android/vending/expansion/downloader/Helpers;->getExpansionAPKFileName(Landroid/content/Context;ZI)Ljava/lang/String;

    move-result-object v2

    .line 273
    .local v2, "fileName":Ljava/lang/String;
    iget-wide v8, v3, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileSize:J

    invoke-static {p0, v2, v8, v9, v4}, Lcom/google/android/vending/expansion/downloader/Helpers;->doesFileExist(Landroid/content/Context;Ljava/lang/String;JZ)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 270
    add-int/lit8 v5, v5, 0x1

    goto :goto_0
.end method

.method findInstalledData()Ljava/lang/String;
    .locals 7

    .prologue
    const/4 v4, 0x0

    .line 179
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static {v3, v5, v6}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v2

    .line 180
    .local v2, "paths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_0

    move-object v3, v4

    .line 190
    :goto_0
    return-object v3

    .line 184
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v1, v3, :cond_1

    move-object v3, v4

    .line 190
    goto :goto_0

    .line 186
    :cond_1
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/huge.lmf"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 187
    .local v0, "cfile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 188
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_0

    .line 184
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public getMutiItemDialog(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/AlertDialog;
    .locals 3
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "items"    # [Ljava/lang/String;

    .prologue
    .line 606
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 608
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;

    invoke-direct {v2, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$6;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    invoke-virtual {v1, p2, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 665
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    return-object v1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 24
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 788
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 789
    invoke-static/range {p0 .. p0}, Lcom/softstar/swd3e/ActivityStackControlUtil;->add(Landroid/app/Activity;)V

    .line 790
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getApplication()Landroid/app/Application;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/softstar/swd3e/swd3eDownloaderActivity;->context:Landroid/content/Context;

    .line 794
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Lcom/softstar/swd3e/jnihelp;->getSettings(Landroid/content/Context;)V

    .line 795
    invoke-direct/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->initializeDownloadUI()V

    .line 796
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v20

    const/16 v21, 0x80

    invoke-virtual/range {v20 .. v21}, Landroid/view/Window;->addFlags(I)V

    .line 802
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->expansionFilesDelivered()I

    move-result v10

    .line 803
    .local v10, "efd":I
    if-nez v10, :cond_9

    .line 806
    :try_start_0
    sget-boolean v20, Lcom/softstar/swd3e/StartActivity;->forAD360:Z

    if-eqz v20, :cond_5

    .line 808
    sget-object v20, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    const/16 v21, 0x0

    aget-object v20, v20, v21

    move-object/from16 v0, v20

    iget-boolean v0, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mIsMain:Z

    move/from16 v20, v0

    sget-object v21, Lcom/softstar/swd3e/swd3eDownloaderActivity;->xAPKS:[Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;

    const/16 v22, 0x0

    aget-object v21, v21, v22

    move-object/from16 v0, v21

    iget v0, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileVersion:I

    move/from16 v21, v0

    move-object/from16 v0, p0

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-static {v0, v1, v2}, Lcom/google/android/vending/expansion/downloader/Helpers;->getExpansionAPKFileName(Landroid/content/Context;ZI)Ljava/lang/String;

    move-result-object v12

    .line 809
    .local v12, "fn":Ljava/lang/String;
    new-instance v20, Ljava/lang/StringBuilder;

    sget-object v21, Lcom/softstar/swd3e/swd3eDownloaderActivity;->url360:Ljava/lang/String;

    invoke-static/range {v21 .. v21}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    invoke-direct/range {v20 .. v21}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    .line 810
    .local v19, "url":Ljava/lang/String;
    const-string v20, ""

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-static {v0, v1}, Lcom/google/android/vending/expansion/downloader/Helpers;->generateSaveFileName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 811
    .local v8, "dir":Ljava/lang/String;
    move-object/from16 v0, p0

    iput-object v8, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTarget:Ljava/lang/String;

    .line 812
    move-object/from16 v0, p0

    iput-object v12, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetname:Ljava/lang/String;

    .line 813
    new-instance v6, Ljava/io/File;

    new-instance v20, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    invoke-direct/range {v20 .. v21}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v21, "cache"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-direct {v6, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 815
    .local v6, "cache":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v20

    if-nez v20, :cond_2

    .line 818
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 819
    .local v11, "fld":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v20

    if-nez v20, :cond_0

    .line 821
    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    .line 823
    :cond_0
    invoke-static {v8}, Lcom/softstar/swd3e/jnihelp;->GetmegabytesAvailable(Ljava/lang/String;)F

    move-result v5

    .line 824
    .local v5, "avaM":F
    move-object/from16 v0, p0

    iput v5, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetavaM:F

    .line 827
    const/16 v20, 0x0

    cmpl-float v20, v5, v20

    if-eqz v20, :cond_2

    const/high16 v20, 0x44c80000    # 1600.0f

    cmpg-float v20, v5, v20

    if-gez v20, :cond_2

    .line 829
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v20

    const v21, 0x7f05007c

    invoke-virtual/range {v20 .. v21}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v18

    check-cast v18, Ljava/lang/String;

    .line 830
    .local v18, "str":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->showAleartDialog(Ljava/lang/String;)V

    .line 975
    .end local v5    # "avaM":F
    .end local v6    # "cache":Ljava/io/File;
    .end local v8    # "dir":Ljava/lang/String;
    .end local v11    # "fld":Ljava/io/File;
    .end local v12    # "fn":Ljava/lang/String;
    .end local v18    # "str":Ljava/lang/String;
    .end local v19    # "url":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void

    .line 835
    .restart local v6    # "cache":Ljava/io/File;
    .restart local v8    # "dir":Ljava/lang/String;
    .restart local v12    # "fn":Ljava/lang/String;
    .restart local v19    # "url":Ljava/lang/String;
    :cond_2
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v20

    if-eqz v20, :cond_4

    .line 837
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v20

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->apkxSize:J

    move-wide/from16 v22, v0

    cmp-long v20, v20, v22

    if-ltz v20, :cond_3

    .line 839
    new-instance v20, Ljava/io/File;

    new-instance v21, Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v22

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-direct/range {v20 .. v21}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 840
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 925
    .end local v6    # "cache":Ljava/io/File;
    .end local v8    # "dir":Ljava/lang/String;
    .end local v12    # "fn":Ljava/lang/String;
    .end local v19    # "url":Ljava/lang/String;
    :catch_0
    move-exception v9

    .line 926
    .local v9, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v20, "LVLDownloader"

    const-string v21, "Cannot find own package! MAYDAY!"

    invoke-static/range {v20 .. v21}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    invoke-virtual {v9}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto :goto_0

    .line 845
    .end local v9    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .restart local v6    # "cache":Ljava/io/File;
    .restart local v8    # "dir":Ljava/lang/String;
    .restart local v12    # "fn":Ljava/lang/String;
    .restart local v19    # "url":Ljava/lang/String;
    :cond_3
    :try_start_1
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->is360download:Z

    move/from16 v20, v0

    if-nez v20, :cond_1

    .line 847
    const/16 v20, 0x1

    move/from16 v0, v20

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/softstar/swd3e/swd3eDownloaderActivity;->is360download:Z

    .line 848
    new-instance v20, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    const/16 v21, 0x0

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V

    const/16 v21, 0x3

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aput-object v19, v21, v22

    const/16 v22, 0x1

    aput-object v12, v21, v22

    const/16 v22, 0x2

    aput-object v8, v21, v22

    invoke-virtual/range {v20 .. v21}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 854
    :cond_4
    new-instance v20, Landroid/app/AlertDialog$Builder;

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 855
    const v21, 0x7f05006b

    invoke-virtual/range {v20 .. v21}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v20

    .line 856
    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v20

    .line 857
    const v21, 0x7f050089

    invoke-virtual/range {v20 .. v21}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v20

    .line 858
    const v21, 0x104000a

    new-instance v22, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$7;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    invoke-virtual/range {v20 .. v22}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v20

    .line 866
    const/high16 v21, 0x1040000

    new-instance v22, Lcom/softstar/swd3e/swd3eDownloaderActivity$8;

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$8;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    invoke-virtual/range {v20 .. v22}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v20

    .line 872
    const v21, 0x1080027

    invoke-virtual/range {v20 .. v21}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v20

    .line 873
    invoke-virtual/range {v20 .. v20}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0

    .line 880
    .end local v6    # "cache":Ljava/io/File;
    .end local v8    # "dir":Ljava/lang/String;
    .end local v12    # "fn":Ljava/lang/String;
    .end local v19    # "url":Ljava/lang/String;
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v15

    .line 881
    .local v15, "launchIntent":Landroid/content/Intent;
    new-instance v14, Landroid/content/Intent;

    .line 883
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v20

    .line 881
    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-direct {v14, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 884
    .local v14, "intentToLaunchThisActivityFromNotification":Landroid/content/Intent;
    const/high16 v20, 0x14000000

    move/from16 v0, v20

    invoke-virtual {v14, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 886
    invoke-virtual {v15}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v14, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 888
    invoke-virtual {v15}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v20

    if-eqz v20, :cond_6

    .line 889
    invoke-virtual {v15}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v20

    invoke-interface/range {v20 .. v20}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_1
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-nez v21, :cond_7

    .line 898
    :cond_6
    const/16 v20, 0x0

    .line 899
    const/high16 v21, 0x8000000

    .line 896
    move-object/from16 v0, p0

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-static {v0, v1, v14, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v16

    .line 902
    .local v16, "pendingIntent":Landroid/app/PendingIntent;
    const-class v20, Lcom/softstar/swd3e/swd3eDownloaderService;

    .line 901
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v2, v20

    invoke-static {v0, v1, v2}, Lcom/google/android/vending/expansion/downloader/DownloaderClientMarshaller;->startDownloadServiceIfRequired(Landroid/content/Context;Landroid/app/PendingIntent;Ljava/lang/Class;)I

    move-result v17

    .line 904
    .local v17, "startResult":I
    if-eqz v17, :cond_8

    .line 907
    invoke-direct/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->initializeDownloadUI()V

    goto/16 :goto_0

    .line 889
    .end local v16    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v17    # "startResult":I
    :cond_7
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 890
    .local v7, "category":Ljava/lang/String;
    invoke-virtual {v14, v7}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_1

    .line 914
    .end local v7    # "category":Ljava/lang/String;
    .restart local v16    # "pendingIntent":Landroid/app/PendingIntent;
    .restart local v17    # "startResult":I
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->CheckAPKXisUnpack()Z

    move-result v20

    if-eqz v20, :cond_1

    .line 916
    new-instance v13, Landroid/content/Intent;

    invoke-direct {v13}, Landroid/content/Intent;-><init>()V

    .line 917
    .local v13, "intent":Landroid/content/Intent;
    const-class v20, Lcom/softstar/swd3e/SDLActivity;

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 918
    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 919
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 945
    .end local v13    # "intent":Landroid/content/Intent;
    .end local v14    # "intentToLaunchThisActivityFromNotification":Landroid/content/Intent;
    .end local v15    # "launchIntent":Landroid/content/Intent;
    .end local v16    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v17    # "startResult":I
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v4

    .line 948
    .local v4, "APKXfile":Ljava/lang/String;
    sget-object v20, Lcom/softstar/swd3e/jnihelp;->APKX:Ljava/lang/String;

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-nez v20, :cond_a

    .line 950
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->validateXAPKZipFiles()V

    goto/16 :goto_0

    .line 954
    :cond_a
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->APKX_Open()V

    .line 957
    new-instance v13, Landroid/content/Intent;

    invoke-direct {v13}, Landroid/content/Intent;-><init>()V

    .line 958
    .restart local v13    # "intent":Landroid/content/Intent;
    const-class v20, Lcom/softstar/swd3e/SDLActivity;

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 959
    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 960
    invoke-virtual/range {p0 .. p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->finish()V

    goto/16 :goto_0
.end method

.method protected onDestroy()V
    .locals 1

    .prologue
    .line 1294
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mCancelValidation:Z

    .line 1295
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1297
    invoke-static {p0}, Lcom/softstar/swd3e/ActivityStackControlUtil;->remove(Landroid/app/Activity;)V

    .line 1298
    return-void
.end method

.method public onDownloadProgress(Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;)V
    .locals 8
    .param p1, "progress"    # Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;

    .prologue
    const/16 v7, 0x8

    const/4 v4, 0x1

    const/4 v6, 0x0

    .line 1141
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mAverageSpeed:Landroid/widget/TextView;

    const v1, 0x7f050014

    new-array v2, v4, [Ljava/lang/Object;

    .line 1142
    iget v3, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mCurrentSpeed:F

    invoke-static {v3}, Lcom/google/android/vending/expansion/downloader/Helpers;->getSpeedString(F)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    .line 1141
    invoke-virtual {p0, v1, v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1143
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mTimeRemaining:Landroid/widget/TextView;

    const v1, 0x7f050015

    new-array v2, v4, [Ljava/lang/Object;

    .line 1144
    iget-wide v4, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mTimeRemaining:J

    invoke-static {v4, v5}, Lcom/google/android/vending/expansion/downloader/Helpers;->getTimeRemaining(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    .line 1143
    invoke-virtual {p0, v1, v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1146
    iget-wide v0, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallTotal:J

    iput-wide v0, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallTotal:J

    .line 1147
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPB:Landroid/widget/ProgressBar;

    iget-wide v2, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallTotal:J

    shr-long/2addr v2, v7

    long-to-int v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1148
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPB:Landroid/widget/ProgressBar;

    iget-wide v2, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallProgress:J

    shr-long/2addr v2, v7

    long-to-int v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1149
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mProgressPercent:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallProgress:J

    .line 1150
    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    .line 1151
    iget-wide v4, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallTotal:J

    div-long/2addr v2, v4

    .line 1149
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1151
    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1149
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1152
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mProgressFraction:Landroid/widget/TextView;

    .line 1153
    iget-wide v2, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallProgress:J

    .line 1154
    iget-wide v4, p1, Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;->mOverallTotal:J

    .line 1152
    invoke-static {v2, v3, v4, v5}, Lcom/google/android/vending/expansion/downloader/Helpers;->getDownloadProgressString(JJ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1155
    return-void
.end method

.method public onDownloadStateChanged(I)V
    .locals 10
    .param p1, "newState"    # I

    .prologue
    const/16 v7, 0x8

    const/4 v6, 0x0

    .line 1037
    invoke-direct {p0, p1}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->setState(I)V

    .line 1038
    const/4 v5, 0x1

    .line 1039
    .local v5, "showDashboard":Z
    const/4 v4, 0x0

    .line 1042
    .local v4, "showCellMessage":Z
    packed-switch p1, :pswitch_data_0

    .line 1118
    :pswitch_0
    const/4 v3, 0x1

    .line 1119
    .local v3, "paused":Z
    const/4 v1, 0x1

    .line 1120
    .local v1, "indeterminate":Z
    const/4 v5, 0x1

    .line 1122
    :goto_0
    if-eqz v5, :cond_2

    move v2, v6

    .line 1123
    .local v2, "newDashboardVisibility":I
    :goto_1
    iget-object v8, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDashboard:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eq v8, v2, :cond_0

    .line 1124
    iget-object v8, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDashboard:Landroid/view/View;

    invoke-virtual {v8, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1126
    :cond_0
    if-eqz v4, :cond_3

    move v0, v6

    .line 1127
    .local v0, "cellMessageVisibility":I
    :goto_2
    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mCellMessage:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eq v6, v0, :cond_1

    .line 1128
    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mCellMessage:Landroid/view/View;

    invoke-virtual {v6, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1131
    :cond_1
    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mPB:Landroid/widget/ProgressBar;

    invoke-virtual {v6, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1132
    invoke-direct {p0, v3}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->setButtonPausedState(Z)V

    .line 1133
    .end local v0    # "cellMessageVisibility":I
    .end local v2    # "newDashboardVisibility":I
    :goto_3
    return-void

    .line 1046
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_1
    const/4 v3, 0x0

    .line 1047
    .restart local v3    # "paused":Z
    const/4 v1, 0x1

    .line 1048
    .restart local v1    # "indeterminate":Z
    goto :goto_0

    .line 1051
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_2
    const/4 v5, 0x1

    .line 1052
    const/4 v3, 0x0

    .line 1053
    .restart local v3    # "paused":Z
    const/4 v1, 0x1

    .line 1054
    .restart local v1    # "indeterminate":Z
    goto :goto_0

    .line 1056
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_3
    const/4 v3, 0x0

    .line 1057
    .restart local v3    # "paused":Z
    const/4 v5, 0x1

    .line 1058
    const/4 v1, 0x0

    .line 1059
    .restart local v1    # "indeterminate":Z
    goto :goto_0

    .line 1062
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_4
    const-string v8, "LVLDownloader"

    const-string v9, "STATE FAILED CANCELED"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1063
    const/4 v3, 0x1

    .line 1064
    .restart local v3    # "paused":Z
    const/4 v5, 0x0

    .line 1065
    const/4 v1, 0x0

    .line 1066
    .restart local v1    # "indeterminate":Z
    goto :goto_0

    .line 1068
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_5
    const-string v8, "LVLDownloader"

    const-string v9, "STATE FAILED"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1069
    const/4 v3, 0x1

    .line 1070
    .restart local v3    # "paused":Z
    const/4 v5, 0x0

    .line 1071
    const/4 v1, 0x0

    .line 1072
    .restart local v1    # "indeterminate":Z
    const v8, 0x7f050072

    invoke-direct {p0, v8}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->setState(I)V

    goto :goto_0

    .line 1075
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_6
    const-string v8, "LVLDownloader"

    const-string v9, "STATE FAILED FETCHING URL"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1076
    const/4 v3, 0x1

    .line 1077
    .restart local v3    # "paused":Z
    const/4 v5, 0x0

    .line 1078
    const/4 v1, 0x0

    .line 1079
    .restart local v1    # "indeterminate":Z
    goto :goto_0

    .line 1081
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_7
    const-string v8, "LVLDownloader"

    const-string v9, "STATE FAILED UNLICENSED"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1082
    const/4 v3, 0x1

    .line 1083
    .restart local v3    # "paused":Z
    const/4 v5, 0x0

    .line 1084
    const/4 v1, 0x0

    .line 1085
    .restart local v1    # "indeterminate":Z
    goto :goto_0

    .line 1087
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_8
    const-string v8, "LVLDownloader"

    const-string v9, "STATE PAUSED NEED CELLULAR PERMISSION"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1088
    const/4 v5, 0x0

    .line 1089
    const/4 v3, 0x1

    .line 1090
    .restart local v3    # "paused":Z
    const/4 v1, 0x0

    .line 1091
    .restart local v1    # "indeterminate":Z
    const/4 v4, 0x1

    .line 1092
    goto :goto_0

    .line 1094
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_9
    const-string v8, "LVLDownloader"

    const-string v9, "STATE PAUSED WIFI DISABLED NEED CELLULAR PERMISSION"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1095
    const/4 v5, 0x0

    .line 1096
    const/4 v3, 0x1

    .line 1097
    .restart local v3    # "paused":Z
    const/4 v1, 0x0

    .line 1098
    .restart local v1    # "indeterminate":Z
    const/4 v4, 0x1

    .line 1099
    goto :goto_0

    .line 1102
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_a
    const/4 v3, 0x1

    .line 1103
    .restart local v3    # "paused":Z
    const/4 v1, 0x0

    .line 1104
    .restart local v1    # "indeterminate":Z
    goto :goto_0

    .line 1107
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_b
    const-string v8, "LVLDownloader"

    const-string v9, "STATE PAUSED SDCARD UNAVAILABLE"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1108
    const/4 v3, 0x1

    .line 1109
    .restart local v3    # "paused":Z
    const/4 v1, 0x0

    .line 1110
    .restart local v1    # "indeterminate":Z
    goto/16 :goto_0

    .line 1112
    .end local v1    # "indeterminate":Z
    .end local v3    # "paused":Z
    :pswitch_c
    const/4 v5, 0x0

    .line 1113
    const/4 v3, 0x0

    .line 1114
    .restart local v3    # "paused":Z
    const/4 v1, 0x0

    .line 1115
    .restart local v1    # "indeterminate":Z
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->validateXAPKZipFiles()V

    goto :goto_3

    :cond_2
    move v2, v7

    .line 1122
    goto/16 :goto_1

    .restart local v2    # "newDashboardVisibility":I
    :cond_3
    move v0, v7

    .line 1126
    goto/16 :goto_2

    .line 1042
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_c
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_b
        :pswitch_0
        :pswitch_b
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method protected onPause()V
    .locals 2

    .prologue
    .line 1011
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 1012
    const-string v0, "swd3edownload"

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1013
    iget-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->is360download:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->dTask:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->dTask:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    iget-boolean v0, v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->isInProgress:Z

    if-eqz v0, :cond_0

    .line 1014
    sget-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->dTask:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    invoke-virtual {v0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->closeDialog()V

    .line 1016
    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 5

    .prologue
    .line 1001
    const-string v0, "swd3edownload"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1002
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 1004
    iget-boolean v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->is360download:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->dTask:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    if-nez v0, :cond_0

    .line 1005
    new-instance v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;)V

    sput-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->dTask:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    .line 1006
    sget-object v0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->dTask:Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Lcom/softstar/swd3e/swd3eDownloaderActivity;->url360:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetname:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTargetname:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->ApkxTarget:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/softstar/swd3e/swd3eDownloaderActivity$DownloadFileAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1008
    :cond_0
    return-void
.end method

.method public onServiceConnected(Landroid/os/Messenger;)V
    .locals 2
    .param p1, "m"    # Landroid/os/Messenger;

    .prologue
    .line 1026
    invoke-static {p1}, Lcom/google/android/vending/expansion/downloader/DownloaderServiceMarshaller;->CreateProxy(Landroid/os/Messenger;)Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    move-result-object v0

    iput-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mRemoteService:Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    .line 1027
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mRemoteService:Lcom/google/android/vending/expansion/downloader/IDownloaderService;

    iget-object v1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDownloaderClientStub:Lcom/google/android/vending/expansion/downloader/IStub;

    invoke-interface {v1}, Lcom/google/android/vending/expansion/downloader/IStub;->getMessenger()Landroid/os/Messenger;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/android/vending/expansion/downloader/IDownloaderService;->onClientUpdated(Landroid/os/Messenger;)V

    .line 1028
    return-void
.end method

.method protected onStart()V
    .locals 1

    .prologue
    .line 982
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDownloaderClientStub:Lcom/google/android/vending/expansion/downloader/IStub;

    if-eqz v0, :cond_0

    .line 983
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDownloaderClientStub:Lcom/google/android/vending/expansion/downloader/IStub;

    invoke-interface {v0, p0}, Lcom/google/android/vending/expansion/downloader/IStub;->connect(Landroid/content/Context;)V

    .line 985
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 987
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 994
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDownloaderClientStub:Lcom/google/android/vending/expansion/downloader/IStub;

    if-eqz v0, :cond_0

    .line 995
    iget-object v0, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mDownloaderClientStub:Lcom/google/android/vending/expansion/downloader/IStub;

    invoke-interface {v0, p0}, Lcom/google/android/vending/expansion/downloader/IStub;->disconnect(Landroid/content/Context;)V

    .line 997
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 998
    return-void
.end method

.method public showAleartDialog(Ljava/lang/String;)V
    .locals 3
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 591
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 592
    const v1, 0x7f050081

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 593
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 594
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 595
    const v1, 0x104000a

    new-instance v2, Lcom/softstar/swd3e/swd3eDownloaderActivity$5;

    invoke-direct {v2, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$5;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 601
    const v1, 0x1080027

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 602
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 604
    return-void
.end method

.method public unzip()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x2

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 693
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->GetAPKXPath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->zipFile:Ljava/lang/String;

    .line 695
    sget v4, Lcom/softstar/swd3e/jnihelp;->InstalledAPKX:I

    if-lez v4, :cond_1

    .line 697
    sget-object v4, Lcom/softstar/swd3e/jnihelp;->dataLocation:Ljava/lang/String;

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    .line 698
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    const-string v5, ""

    if-ne v4, v5, :cond_0

    .line 700
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    .line 702
    :cond_0
    new-instance v4, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;

    invoke-direct {v4, p0, v10}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;)V

    new-array v5, v9, [Ljava/lang/String;

    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->zipFile:Ljava/lang/String;

    aput-object v6, v5, v8

    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    aput-object v6, v5, v7

    invoke-virtual {v4, v5}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 742
    :goto_0
    return-void

    .line 707
    :cond_1
    invoke-static {v6, v8, v7}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v3

    .line 708
    .local v3, "sdpaths":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v1, v4, :cond_2

    .line 713
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/softstar/swd3e/jnihelp;->megabytesAvailable(Ljava/io/File;)F

    move-result v0

    .line 714
    .local v0, "avaM":F
    invoke-static {v6, v7, v7}, Lcom/softstar/swd3e/jnihelp;->getTrueSDCardPath(FZZ)Ljava/util/ArrayList;

    move-result-object v3

    .line 715
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_4

    .line 718
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    new-array v2, v4, [Ljava/lang/String;

    .line 719
    .local v2, "mStringArray":[Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f05007b

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " ("

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "M)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v8

    .line 720
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v1, v4, :cond_3

    .line 724
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f050079

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, v4, v2}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getMutiItemDialog(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v4

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mutiItemDialog:Landroid/app/AlertDialog;

    .line 725
    iget-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->mutiItemDialog:Landroid/app/AlertDialog;

    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    goto :goto_0

    .line 710
    .end local v0    # "avaM":F
    .end local v2    # "mStringArray":[Ljava/lang/String;
    :cond_2
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->deleteOldGameData(Ljava/lang/String;)V

    .line 708
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 722
    .restart local v0    # "avaM":F
    .restart local v2    # "mStringArray":[Ljava/lang/String;
    :cond_3
    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v2, v5

    .line 720
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 730
    .end local v2    # "mStringArray":[Ljava/lang/String;
    :cond_4
    const v4, 0x44bb8000    # 1500.0f

    cmpl-float v4, v0, v4

    if-ltz v4, :cond_5

    .line 732
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    .line 733
    new-instance v4, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;

    invoke-direct {v4, p0, v10}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;)V

    new-array v5, v9, [Ljava/lang/String;

    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->zipFile:Ljava/lang/String;

    aput-object v6, v5, v8

    iget-object v6, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity;->unzipLocation:Ljava/lang/String;

    aput-object v6, v5, v7

    invoke-virtual {v4, v5}, Lcom/softstar/swd3e/swd3eDownloaderActivity$UnZipTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_0

    .line 737
    :cond_5
    invoke-virtual {p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f05007c

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/softstar/swd3e/swd3eDownloaderActivity;->showAleartDialog(Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method validateXAPKZipFiles()V
    .locals 4

    .prologue
    .line 360
    new-instance v0, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;

    invoke-direct {v0, p0}, Lcom/softstar/swd3e/swd3eDownloaderActivity$1;-><init>(Lcom/softstar/swd3e/swd3eDownloaderActivity;)V

    .line 525
    .local v0, "validationTask":Landroid/os/AsyncTask;, "Landroid/os/AsyncTask<Ljava/lang/Object;Lcom/google/android/vending/expansion/downloader/DownloadProgressInfo;Ljava/lang/Boolean;>;"
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 526
    return-void
.end method
