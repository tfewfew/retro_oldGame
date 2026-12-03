.class public Lcom/mediav/ads/sdk/model/SystemReceiver;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field private K:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/SystemReceiver;->K:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/SystemReceiver;->K:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Lcom/mediav/ads/sdk/f/b;)V
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/SystemReceiver;->K:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v2, v0, v1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/SystemReceiver;->K:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    :goto_1
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    return-void

    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/SystemReceiver;->K:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/f/b;

    iget-object v4, v0, Lcom/mediav/ads/sdk/f/b;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v2, p0, Lcom/mediav/ads/sdk/model/SystemReceiver;->K:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v1, v0, Lcom/mediav/ads/sdk/f/b;->k:Lcom/mediav/ads/sdk/f/a;

    iget-wide v2, v0, Lcom/mediav/ads/sdk/f/b;->cE:J

    iput-wide v2, v1, Lcom/mediav/ads/sdk/f/a;->cs:J

    iget-object v1, v0, Lcom/mediav/ads/sdk/f/b;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/mediav/ads/sdk/f/a;->ct:J

    iget-object v1, v0, Lcom/mediav/ads/sdk/f/b;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/mediav/ads/sdk/f/a;->cu:J

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/model/k;->F()Lcom/mediav/ads/sdk/model/a;

    move-result-object v1

    iget-object v2, v0, Lcom/mediav/ads/sdk/f/b;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-virtual {v1, v2}, Lcom/mediav/ads/sdk/model/a;->c(Lcom/mediav/ads/sdk/f/a;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v1

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/b;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->be:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v1, v0, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5b89\u88c5\u4fe1\u606f\u5904\u7406\u5931\u8d25 Error:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_0
.end method
