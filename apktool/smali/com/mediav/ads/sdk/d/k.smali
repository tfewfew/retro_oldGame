.class final Lcom/mediav/ads/sdk/d/k;
.super Lcom/mediav/ads/sdk/d/d;


# instance fields
.field private synthetic bw:Lcom/mediav/ads/sdk/d/j;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/d/j;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-direct {p0}, Lcom/mediav/ads/sdk/d/d;-><init>()V

    return-void
.end method


# virtual methods
.method protected final a(Ljava/lang/Boolean;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    const/16 v1, 0x64

    invoke-static {v0, v1}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/d/j;I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/j;->b(Lcom/mediav/ads/sdk/d/j;)Landroid/app/NotificationManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v1}, Lcom/mediav/ads/sdk/d/j;->c(Lcom/mediav/ads/sdk/d/j;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/j;->d(Lcom/mediav/ads/sdk/d/j;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v1}, Lcom/mediav/ads/sdk/d/j;->e(Lcom/mediav/ads/sdk/d/j;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v2}, Lcom/mediav/ads/sdk/d/j;->e(Lcom/mediav/ads/sdk/d/j;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v2}, Lcom/mediav/ads/sdk/d/j;->d(Lcom/mediav/ads/sdk/d/j;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    new-instance v1, Lcom/mediav/ads/sdk/f/b;

    invoke-direct {v1}, Lcom/mediav/ads/sdk/f/b;-><init>()V

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v2}, Lcom/mediav/ads/sdk/d/j;->f(Lcom/mediav/ads/sdk/d/j;)Lcom/mediav/ads/sdk/f/a;

    move-result-object v2

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v3, v2, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v2}, Lcom/mediav/ads/sdk/d/j;->f(Lcom/mediav/ads/sdk/d/j;)Lcom/mediav/ads/sdk/f/a;

    move-result-object v2

    iput-object v2, v1, Lcom/mediav/ads/sdk/f/b;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v0, v1, Lcom/mediav/ads/sdk/f/b;->packageName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/mediav/ads/sdk/f/b;->cE:J

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->G()V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->D()Lcom/mediav/ads/sdk/model/SystemReceiver;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/model/SystemReceiver;->a(Lcom/mediav/ads/sdk/f/b;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v1}, Lcom/mediav/ads/sdk/d/j;->f(Lcom/mediav/ads/sdk/d/j;)Lcom/mediav/ads/sdk/f/a;

    move-result-object v1

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->bd:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    const-string v0, "\u4e0b\u8f7d\u5e94\u7528:\u8df3\u8f6c\u5b89\u88c5"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/d/j;)Lcom/mediav/ads/sdk/d/j;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/d/j;Ljava/lang/Boolean;)V

    invoke-super {p0, p1}, Lcom/mediav/ads/sdk/d/d;->a(Ljava/lang/Boolean;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/j;->b(Lcom/mediav/ads/sdk/d/j;)Landroid/app/NotificationManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v1}, Lcom/mediav/ads/sdk/d/j;->c(Lcom/mediav/ads/sdk/d/j;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    const-string v0, "\u4e0b\u8f7d\u5e94\u7528:\u5931\u8d25"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected final varargs a([Ljava/lang/Integer;)V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/j;->g(Lcom/mediav/ads/sdk/d/j;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/d/j;Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/j;->g(Lcom/mediav/ads/sdk/d/j;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    rem-int/lit16 v0, v0, 0x190

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/d/j;I)V

    :cond_0
    invoke-super {p0, p1}, Lcom/mediav/ads/sdk/d/d;->a([Ljava/lang/Integer;)V

    return-void
.end method

.method protected final onCancelled()V
    .locals 0

    invoke-super {p0}, Lcom/mediav/ads/sdk/d/d;->onCancelled()V

    return-void
.end method

.method protected final onPreExecute()V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/k;->bw:Lcom/mediav/ads/sdk/d/j;

    invoke-static {v0}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/d/j;)Lcom/mediav/ads/sdk/d/j;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/d/j;Ljava/lang/Boolean;)V

    invoke-super {p0}, Lcom/mediav/ads/sdk/d/d;->onPreExecute()V

    return-void
.end method
