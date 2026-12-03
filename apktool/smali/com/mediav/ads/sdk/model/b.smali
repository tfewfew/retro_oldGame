.class final Lcom/mediav/ads/sdk/model/b;
.super Ljava/util/TimerTask;


# instance fields
.field private synthetic M:Lcom/mediav/ads/sdk/model/a;


# direct methods
.method constructor <init>(Lcom/mediav/ads/sdk/model/a;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/model/b;->M:Lcom/mediav/ads/sdk/model/a;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/b;->M:Lcom/mediav/ads/sdk/model/a;

    invoke-static {v0}, Lcom/mediav/ads/sdk/model/a;->a(Lcom/mediav/ads/sdk/model/a;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/b;->M:Lcom/mediav/ads/sdk/model/a;

    invoke-static {v0}, Lcom/mediav/ads/sdk/model/a;->a(Lcom/mediav/ads/sdk/model/a;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    :goto_1
    return-void

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediav/ads/sdk/f/a;

    iget-object v2, p0, Lcom/mediav/ads/sdk/model/b;->M:Lcom/mediav/ads/sdk/model/a;

    invoke-static {v2}, Lcom/mediav/ads/sdk/model/a;->b(Lcom/mediav/ads/sdk/model/a;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/mediav/ads/sdk/model/i;->a(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v2, v1

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    move-object v1, v2

    goto :goto_0

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediav/ads/sdk/f/c;

    iget-object v6, v1, Lcom/mediav/ads/sdk/f/c;->cG:[Ljava/lang/String;

    array-length v7, v6

    move v1, v3

    :goto_3
    if-lt v1, v7, :cond_3

    move-object v1, v2

    :goto_4
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_0

    move-object v2, v1

    goto :goto_2

    :cond_3
    aget-object v8, v6, v1

    iget-object v9, v0, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v0, Lcom/mediav/ads/sdk/f/a;->cv:J

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v1

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->bf:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v1, v0, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/b;->M:Lcom/mediav/ads/sdk/model/a;

    invoke-static {v1}, Lcom/mediav/ads/sdk/model/a;->a(Lcom/mediav/ads/sdk/model/a;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    goto :goto_4

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/b;->M:Lcom/mediav/ads/sdk/model/a;

    invoke-static {v0}, Lcom/mediav/ads/sdk/model/a;->c(Lcom/mediav/ads/sdk/model/a;)Ljava/util/Timer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    goto :goto_1
.end method
