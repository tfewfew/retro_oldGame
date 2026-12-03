.class public final Lcom/mediav/ads/sdk/d/j;
.super Ljava/lang/Object;


# instance fields
.field private bo:Ljava/lang/Boolean;

.field private bp:Lcom/mediav/ads/sdk/d/j;

.field private bq:Landroid/app/NotificationManager;

.field private br:Landroid/support/v4/app/NotificationCompat$Builder;

.field private bs:Ljava/lang/Integer;

.field private bt:Ljava/io/File;

.field private bu:Ljava/lang/String;

.field private bv:I

.field private j:Landroid/content/Context;

.field private k:Lcom/mediav/ads/sdk/f/a;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bo:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/d/j;->bp:Lcom/mediav/ads/sdk/d/j;

    iput-object v1, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    iput-object v1, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bs:Ljava/lang/Integer;

    iput-object v1, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    iput-object v1, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object v1, p0, Lcom/mediav/ads/sdk/d/j;->bt:Ljava/io/File;

    const-string v0, ""

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bu:Ljava/lang/String;

    iput v2, p0, Lcom/mediav/ads/sdk/d/j;->bv:I

    return-void
.end method

.method private static a(ILandroid/content/Context;I)Landroid/app/PendingIntent;
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x8000000

    invoke-static {p1, p2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/d/j;)Lcom/mediav/ads/sdk/d/j;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bp:Lcom/mediav/ads/sdk/d/j;

    return-object v0
.end method

.method private a(I)V
    .locals 3

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const/16 v1, 0x64

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/support/v4/app/NotificationCompat$Builder;->setProgress(IIZ)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v1, "\u4e0b\u8f7d\u8fdb\u5ea6:"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    iget v1, p0, Lcom/mediav/ads/sdk/d/j;->bv:I

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-virtual {v2}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/d/j;I)V
    .locals 3

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const/16 v1, 0x64

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/support/v4/app/NotificationCompat$Builder;->setProgress(IIZ)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v1, "\u4e0b\u8f7d\u8fdb\u5ea6:"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    iget v1, p0, Lcom/mediav/ads/sdk/d/j;->bv:I

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-virtual {v2}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/d/j;Ljava/lang/Boolean;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/j;->bo:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/d/j;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/j;->bs:Ljava/lang/Integer;

    return-void
.end method

.method static synthetic b(Lcom/mediav/ads/sdk/d/j;)Landroid/app/NotificationManager;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    return-object v0
.end method

.method static synthetic c(Lcom/mediav/ads/sdk/d/j;)I
    .locals 1

    iget v0, p0, Lcom/mediav/ads/sdk/d/j;->bv:I

    return v0
.end method

.method private c(Landroid/content/Context;)V
    .locals 5

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    if-nez v0, :cond_0

    const-string v0, "notification"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    new-instance v0, Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-direct {v0, p1}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v1, "\u5e94\u7528\u4e0b\u8f7d"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/support/v4/app/NotificationCompat$Builder;->setWhen(J)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    long-to-int v1, v2

    add-int/lit8 v1, v1, 0xa

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const/high16 v3, 0x8000000

    invoke-static {p1, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const v1, 0x1080081

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v1, "\u4e0b\u8f7d\u8fdb\u5ea6"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const/16 v1, 0x64

    invoke-virtual {v0, v1, v4, v4}, Landroid/support/v4/app/NotificationCompat$Builder;->setProgress(IIZ)Landroid/support/v4/app/NotificationCompat$Builder;

    :cond_0
    return-void
.end method

.method static synthetic d(Lcom/mediav/ads/sdk/d/j;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic e(Lcom/mediav/ads/sdk/d/j;)Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bt:Ljava/io/File;

    return-object v0
.end method

.method static synthetic f(Lcom/mediav/ads/sdk/d/j;)Lcom/mediav/ads/sdk/f/a;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    return-object v0
.end method

.method static synthetic g(Lcom/mediav/ads/sdk/d/j;)Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bs:Ljava/lang/Integer;

    return-object v0
.end method


# virtual methods
.method public final U()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bo:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final a(Lcom/mediav/ads/sdk/f/a;Landroid/content/Context;)Ljava/lang/Boolean;
    .locals 7

    const/4 v2, 0x0

    const-string v0, "-------------------\u4e0b\u8f7d\u5e94\u7528-------------------"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    :try_start_0
    iput-object p1, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object p2, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    if-nez v0, :cond_0

    const-string v0, "notification"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    new-instance v0, Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-direct {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v3, "\u5e94\u7528\u4e0b\u8f7d"

    invoke-virtual {v0, v3}, Landroid/support/v4/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Landroid/support/v4/app/NotificationCompat$Builder;->setWhen(J)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    long-to-int v3, v4

    add-int/lit8 v3, v3, 0xa

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const/high16 v5, 0x8000000

    invoke-static {v1, v3, v4, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const v1, 0x1080081

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v1, "\u4e0b\u8f7d\u8fdb\u5ea6"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const/16 v1, 0x64

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v4}, Landroid/support/v4/app/NotificationCompat$Builder;->setProgress(IIZ)Landroid/support/v4/app/NotificationCompat$Builder;

    :cond_0
    iput-object p0, p0, Lcom/mediav/ads/sdk/d/j;->bp:Lcom/mediav/ads/sdk/d/j;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-lt v1, v0, :cond_4

    const-string v0, "\u4e0b\u8f7d\u5e94\u7528:\u9a8c\u8bc1\u6587\u4ef6\u662f\u5426\u5b58\u5728"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v1, v1, Lcom/mediav/ads/sdk/f/a;->cx:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    aget-object v1, v1, v3

    iput-object v1, p0, Lcom/mediav/ads/sdk/d/j;->bu:Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v5

    const-string v6, "mounted"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/Download/"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/mediav/ads/sdk/d/j;->bu:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v4, v4, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v4, v4, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :cond_2
    :goto_1
    iput-object v3, p0, Lcom/mediav/ads/sdk/d/j;->bt:Ljava/io/File;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4e0b\u8f7d\u5e94\u7528:\u5e94\u7528\u5b58\u5728:URI="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/j;->bt:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Lcom/mediav/ads/sdk/f/b;

    invoke-direct {v1}, Lcom/mediav/ads/sdk/f/b;-><init>()V

    iget-object v3, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/b;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v0, v1, Lcom/mediav/ads/sdk/f/b;->packageName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v1, Lcom/mediav/ads/sdk/f/b;->cE:J

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->D()Lcom/mediav/ads/sdk/model/SystemReceiver;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/model/SystemReceiver;->a(Lcom/mediav/ads/sdk/f/b;)V

    :cond_3
    :goto_2
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_3
    return-object v0

    :cond_4
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v4, v4, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v4, v4, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v4, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.LAUNCHER"

    invoke-virtual {v4, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    invoke-virtual {v4, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v5, Landroid/content/ComponentName;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v5, v6, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    invoke-virtual {v0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v3, Lcom/mediav/ads/sdk/c/f;->bc:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v3}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_3

    :cond_5
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediav/ads/sdk/d/q;->m(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u4e0b\u8f7d\u5e94\u7528:Error :"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_3

    :cond_7
    :try_start_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mediav/ads/sdk/f/a;->cr:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/mediav/ads/sdk/f/a;

    const/4 v1, 0x0

    iget-object v3, p0, Lcom/mediav/ads/sdk/d/j;->k:Lcom/mediav/ads/sdk/f/a;

    aput-object v3, v0, v1

    new-instance v1, Lcom/mediav/ads/sdk/d/k;

    invoke-direct {v1, p0}, Lcom/mediav/ads/sdk/d/k;-><init>(Lcom/mediav/ads/sdk/d/j;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0xb

    if-lt v3, v4, :cond_8

    sget-object v3, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-virtual {v1, v3, v0}, Lcom/mediav/ads/sdk/d/d;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lcom/mediav/ads/sdk/d/j;->bv:I

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v1, "\u7b49\u5f85\u4e0b\u8f7d"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->bq:Landroid/app/NotificationManager;

    iget v1, p0, Lcom/mediav/ads/sdk/d/j;->bv:I

    iget-object v3, p0, Lcom/mediav/ads/sdk/d/j;->br:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-virtual {v3}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/j;->j:Landroid/content/Context;

    const-string v1, "\u5e94\u7528\u5f00\u59cb\u4e0b\u8f7d"

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    const/16 v1, 0x11

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v4}, Landroid/widget/Toast;->setGravity(III)V

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_2

    :cond_8
    invoke-virtual {v1, v0}, Lcom/mediav/ads/sdk/d/d;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4
.end method
