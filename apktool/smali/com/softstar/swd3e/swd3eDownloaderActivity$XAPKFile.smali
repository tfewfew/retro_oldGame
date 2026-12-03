.class Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;
.super Ljava/lang/Object;
.source "swd3eDownloaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softstar/swd3e/swd3eDownloaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "XAPKFile"
.end annotation


# instance fields
.field public final mFileSize:J

.field public final mFileVersion:I

.field public final mIsMain:Z


# direct methods
.method constructor <init>(ZIJ)V
    .locals 1
    .param p1, "isMain"    # Z
    .param p2, "fileVersion"    # I
    .param p3, "fileSize"    # J

    .prologue
    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    iput-boolean p1, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mIsMain:Z

    .line 150
    iput p2, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileVersion:I

    .line 151
    iput-wide p3, p0, Lcom/softstar/swd3e/swd3eDownloaderActivity$XAPKFile;->mFileSize:J

    .line 152
    return-void
.end method
