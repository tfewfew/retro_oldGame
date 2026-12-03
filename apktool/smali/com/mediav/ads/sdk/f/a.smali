.class public final Lcom/mediav/ads/sdk/f/a;
.super Ljava/lang/Object;


# instance fields
.field public cA:Lcom/mediav/ads/sdk/c/c;

.field public cB:Ljava/lang/String;

.field public cC:Landroid/graphics/Bitmap;

.field public cD:Ljava/lang/String;

.field public cj:J

.field public ck:Ljava/lang/String;

.field public cl:Ljava/lang/String;

.field public cm:Ljava/lang/String;

.field public cn:Ljava/util/ArrayList;

.field public co:Ljava/util/ArrayList;

.field public cp:Ljava/util/HashMap;

.field public cq:Ljava/lang/String;

.field public cr:Ljava/lang/String;

.field public cs:J

.field public ct:J

.field public cu:J

.field public cv:J

.field public cw:Lcom/mediav/ads/sdk/c/a;

.field public cx:Ljava/lang/String;

.field public cy:Ljava/lang/String;

.field public cz:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->ck:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->cl:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->cm:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/f/a;->cn:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/f/a;->co:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/f/a;->cp:Ljava/util/HashMap;

    const-string v0, ""

    iput-object v0, p0, Lcom/mediav/ads/sdk/f/a;->cq:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->cr:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->cx:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->cz:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/f/a;->cB:Ljava/lang/String;

    return-void
.end method

.method private static a(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-static {v0, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v4, v3, -0x1

    if-eq v1, v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ","

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1
.end method

.method private ax()Landroid/content/ContentValues;
    .locals 4

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "mid"

    iget-wide v2, p0, Lcom/mediav/ads/sdk/f/a;->cj:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v1, "adspaceid"

    iget-object v2, p0, Lcom/mediav/ads/sdk/f/a;->cl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "bannerid"

    iget-object v2, p0, Lcom/mediav/ads/sdk/f/a;->ck:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "impid"

    iget-object v2, p0, Lcom/mediav/ads/sdk/f/a;->cm:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "imp"

    iget-object v2, p0, Lcom/mediav/ads/sdk/f/a;->co:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/mediav/ads/sdk/f/a;->a(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "click_tk"

    iget-object v2, p0, Lcom/mediav/ads/sdk/f/a;->cn:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/mediav/ads/sdk/f/a;->a(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
