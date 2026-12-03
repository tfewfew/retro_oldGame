.class public final Lcom/mediav/ads/sdk/d/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private by:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/p;->by:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/p;->by:Ljava/util/ArrayList;

    return-void
.end method

.method private V()V
    .locals 3

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/p;->by:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/p;->by:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x7d0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v1, "GET"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_2

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_2

    const-string v1, "\u76d1\u6d4b\u4e0a\u62a5:\u6210\u529f"

    invoke-static {v1}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    :goto_0
    iget-object v1, p0, Lcom/mediav/ads/sdk/d/p;->by:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/p;->by:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/mediav/ads/sdk/d/p;->V()V

    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    :goto_1
    return-void

    :cond_2
    const-string v1, "\u76d1\u6d4b\u4e0a\u62a5:\u5931\u8d25"

    invoke-static {v1}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u76d1\u6d4b\u4e0a\u62a5:\u9519\u8bef Error Code="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_1
.end method


# virtual methods
.method public final run()V
    .locals 0

    invoke-direct {p0}, Lcom/mediav/ads/sdk/d/p;->V()V

    return-void
.end method
