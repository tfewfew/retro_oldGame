.class public Lcom/mediav/ads/sdk/model/a;
.super Ljava/lang/Object;


# instance fields
.field private K:Ljava/util/ArrayList;

.field private L:Ljava/util/TimerTask;

.field private j:Landroid/content/Context;

.field private p:Ljava/util/Timer;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/a;->K:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/a;->p:Ljava/util/Timer;

    new-instance v0, Lcom/mediav/ads/sdk/model/b;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/model/b;-><init>(Lcom/mediav/ads/sdk/model/a;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/a;->L:Ljava/util/TimerTask;

    iput-object p1, p0, Lcom/mediav/ads/sdk/model/a;->j:Landroid/content/Context;

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/a;->K:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/a;->p:Ljava/util/Timer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_0
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/model/a;)Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/a;->K:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic b(Lcom/mediav/ads/sdk/model/a;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/a;->j:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic c(Lcom/mediav/ads/sdk/model/a;)Ljava/util/Timer;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/a;->p:Ljava/util/Timer;

    return-object v0
.end method

.method public static f(Ljava/lang/String;)Lcom/mediav/ads/sdk/f/a;
    .locals 8

    const/4 v6, 0x1

    const/4 v2, 0x0

    :try_start_0
    const-string v0, "-------------------\u89e3\u6790\u6570\u636e-------------------"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    const-string v0, "\u89e3\u6790\u6570\u636e:\u5f00\u59cb"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONTokener;

    invoke-direct {v0, p0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    new-instance v1, Lcom/mediav/ads/sdk/f/a;

    invoke-direct {v1}, Lcom/mediav/ads/sdk/f/a;-><init>()V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    iput-wide v4, v1, Lcom/mediav/ads/sdk/f/a;->cj:J

    const-string v3, "adspaceid"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cl:Ljava/lang/String;

    const-string v3, "bannerid"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->ck:Ljava/lang/String;

    const-string v3, "impid"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cm:Ljava/lang/String;

    const-string v3, "pkg"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    const-string v3, "ld_type"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    sget-object v3, Lcom/mediav/ads/sdk/c/a;->as:Lcom/mediav/ads/sdk/c/a;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cw:Lcom/mediav/ads/sdk/c/a;

    :goto_0
    const-string v3, "ld"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cx:Ljava/lang/String;

    const-string v3, "adm_type"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_3

    sget-object v3, Lcom/mediav/ads/sdk/c/c;->az:Lcom/mediav/ads/sdk/c/c;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cA:Lcom/mediav/ads/sdk/c/c;

    :goto_1
    const-string v3, "adm"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cB:Ljava/lang/String;

    const-string v3, "imp_tk"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    move v3, v2

    :goto_2
    if-lt v3, v5, :cond_5

    const-string v3, "click_tk"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    :goto_3
    if-lt v2, v4, :cond_6

    const-string v2, "other_tk"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "\u89e3\u6790\u6570\u636e:\u5b8c\u6210"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    move-object v0, v1

    :goto_5
    return-object v0

    :cond_0
    const-string v3, "ld_type"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v6, :cond_1

    sget-object v3, Lcom/mediav/ads/sdk/c/a;->au:Lcom/mediav/ads/sdk/c/a;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cw:Lcom/mediav/ads/sdk/c/a;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u89e3\u6790\u6570\u636e:\u9519\u8bef\uff0cError Catched\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",jsonData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_5

    :cond_1
    :try_start_1
    const-string v3, "ld_type"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2

    sget-object v3, Lcom/mediav/ads/sdk/c/a;->at:Lcom/mediav/ads/sdk/c/a;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cw:Lcom/mediav/ads/sdk/c/a;

    goto/16 :goto_0

    :cond_2
    sget-object v3, Lcom/mediav/ads/sdk/c/a;->ar:Lcom/mediav/ads/sdk/c/a;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cw:Lcom/mediav/ads/sdk/c/a;

    goto/16 :goto_0

    :cond_3
    const-string v3, "adm_type"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v6, :cond_4

    sget-object v3, Lcom/mediav/ads/sdk/c/c;->aA:Lcom/mediav/ads/sdk/c/c;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cA:Lcom/mediav/ads/sdk/c/c;

    goto/16 :goto_1

    :cond_4
    sget-object v3, Lcom/mediav/ads/sdk/c/c;->ay:Lcom/mediav/ads/sdk/c/c;

    iput-object v3, v1, Lcom/mediav/ads/sdk/f/a;->cA:Lcom/mediav/ads/sdk/c/c;

    goto/16 :goto_1

    :cond_5
    iget-object v6, v1, Lcom/mediav/ads/sdk/f/a;->co:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    :cond_6
    iget-object v5, v1, Lcom/mediav/ads/sdk/f/a;->cn:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3

    :cond_7
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/mediav/ads/sdk/f/a;->cp:Ljava/util/HashMap;

    invoke-virtual {v5, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_4
.end method

.method public static g(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    const-string v0, "utf-8"

    invoke-static {v1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u89e3\u6790HTML:\u9519\u8bef, Error Catched:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public final c(Lcom/mediav/ads/sdk/f/a;)V
    .locals 6

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/a;->K:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/a;->p:Ljava/util/Timer;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/a;->L:Ljava/util/TimerTask;

    const-wide/16 v2, 0x7d0

    const-wide/16 v4, 0x3e8

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method
