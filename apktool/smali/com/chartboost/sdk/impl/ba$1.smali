.class Lcom/chartboost/sdk/impl/ba$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/app/Activity;

.field final synthetic c:Lcom/chartboost/sdk/impl/ba;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ba;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 77
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$1;->c:Lcom/chartboost/sdk/impl/ba;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/ba$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/chartboost/sdk/impl/ba$1;->b:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 106
    new-instance v0, Lcom/chartboost/sdk/impl/ba$1$1;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/ba$1$1;-><init>(Lcom/chartboost/sdk/impl/ba$1;Ljava/lang/String;)V

    .line 111
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$1;->b:Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 112
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$1;->b:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 115
    :goto_0
    return-void

    .line 114
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method public run()V
    .locals 6

    .prologue
    .line 80
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$1;->a:Ljava/lang/String;

    .line 82
    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Lcom/chartboost/sdk/impl/ax;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ax;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 83
    const/4 v2, 0x0

    .line 85
    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v3

    .line 86
    new-instance v0, Ljava/net/URL;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ba$1;->a:Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 87
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    const/4 v2, 0x0

    :try_start_1
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 89
    invoke-virtual {v3}, Lcom/chartboost/sdk/CBPreferences;->getTimeout()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 90
    invoke-virtual {v3}, Lcom/chartboost/sdk/CBPreferences;->getTimeout()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 91
    const-string v2, "Location"

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v2

    .line 92
    if-eqz v2, :cond_0

    move-object v1, v2

    .line 97
    :cond_0
    if-eqz v0, :cond_2

    .line 98
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object v0, v1

    .line 102
    :goto_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ba$1;->a(Ljava/lang/String;)V

    .line 103
    return-void

    .line 94
    :catch_0
    move-exception v0

    .line 95
    :goto_1
    :try_start_2
    const-string v3, "CBURLOpener"

    const-string v4, "Exception raised while opening a HTTP Conection"

    invoke-static {v3, v4, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 97
    if-eqz v2, :cond_2

    .line 98
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object v0, v1

    goto :goto_0

    .line 97
    :catchall_0
    move-exception v0

    :goto_2
    if-eqz v2, :cond_1

    .line 98
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    throw v0

    .line 97
    :catchall_1
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    goto :goto_2

    .line 94
    :catch_1
    move-exception v2

    move-object v5, v2

    move-object v2, v0

    move-object v0, v5

    goto :goto_1

    :cond_2
    move-object v0, v1

    goto :goto_0
.end method
