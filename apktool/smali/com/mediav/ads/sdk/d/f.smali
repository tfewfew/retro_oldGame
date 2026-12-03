.class public Lcom/mediav/ads/sdk/d/f;
.super Ljava/lang/Object;


# static fields
.field private static synthetic bl:[I


# instance fields
.field private bj:Lcom/mediav/ads/sdk/d/j;

.field private bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

.field private h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

.field private j:Landroid/content/Context;

.field private k:Lcom/mediav/ads/sdk/f/a;

.field private s:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bj:Lcom/mediav/ads/sdk/d/j;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/f;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/f;->s:Ljava/lang/String;

    iput-object p1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object p2, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object p4, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    iput-object p3, p0, Lcom/mediav/ads/sdk/d/f;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object p5, p0, Lcom/mediav/ads/sdk/d/f;->s:Ljava/lang/String;

    return-void
.end method

.method private R()V
    .locals 3

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->bb:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    const-class v2, Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "click"

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "hash"

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/f;->s:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewIntoLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    return-void
.end method

.method private S()V
    .locals 3

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->bb:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v1, v1, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string v1, "com.android.browser"

    const-string v2, "com.android.browser.BrowserActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewIntoLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    return-void
.end method

.method private static synthetic T()[I
    .locals 3

    sget-object v0, Lcom/mediav/ads/sdk/d/f;->bl:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/mediav/ads/sdk/c/a;->M()[Lcom/mediav/ads/sdk/c/a;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/mediav/ads/sdk/c/a;->au:Lcom/mediav/ads/sdk/c/a;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/a;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lcom/mediav/ads/sdk/c/a;->as:Lcom/mediav/ads/sdk/c/a;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/a;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lcom/mediav/ads/sdk/c/a;->at:Lcom/mediav/ads/sdk/c/a;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/a;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lcom/mediav/ads/sdk/c/a;->ar:Lcom/mediav/ads/sdk/c/a;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/a;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lcom/mediav/ads/sdk/d/f;->bl:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v1

    goto :goto_2

    :catch_3
    move-exception v1

    goto :goto_1
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/d/f;)Lcom/mediav/ads/sdk/f/a;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    return-object v0
.end method

.method private static declared-synchronized a(Landroid/graphics/drawable/Drawable;)Ljava/lang/String;
    .locals 7

    const-class v1, Lcom/mediav/ads/sdk/d/f;

    monitor-enter v1

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_0

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_0
    invoke-static {v2, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    invoke-virtual {p0, v3, v4, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int/2addr v2, v3

    shl-int/lit8 v2, v2, 0x2

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x64

    invoke-virtual {v0, v2, v4, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    :goto_1
    monitor-exit v1

    return-object v0

    :cond_0
    :try_start_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static synthetic b(Lcom/mediav/ads/sdk/d/f;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    return-object v0
.end method

.method static synthetic c(Lcom/mediav/ads/sdk/d/f;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-object v0
.end method

.method private static declared-synchronized k(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    const-class v1, Lcom/mediav/ads/sdk/d/f;

    monitor-enter v1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    array-length v3, v0

    invoke-static {v0, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v0, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v1

    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public final Q()V
    .locals 3

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bj:Lcom/mediav/ads/sdk/d/j;

    if-nez v0, :cond_0

    new-instance v0, Lcom/mediav/ads/sdk/d/j;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/d/j;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bj:Lcom/mediav/ads/sdk/d/j;

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bj:Lcom/mediav/ads/sdk/d/j;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/d/j;->U()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bj:Lcom/mediav/ads/sdk/d/j;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/d/j;->a(Lcom/mediav/ads/sdk/f/a;Landroid/content/Context;)Ljava/lang/Boolean;

    :goto_0
    return-void

    :cond_1
    const-string v0, "\u4e0b\u8f7d\u5e94\u7528:\u5df2\u7ecf\u5728\u4e0b\u8f7d"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public final a([Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    const-string v1, ""

    iput-object v1, v0, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    :try_start_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cx:Ljava/lang/String;

    const-string v1, "&url="

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "&x="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&y="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&url="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    invoke-static {}, Lcom/mediav/ads/sdk/d/f;->T()[I

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v1, v1, Lcom/mediav/ads/sdk/f/a;->cw:Lcom/mediav/ads/sdk/c/a;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/a;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_1
    return-void

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v1, v1, Lcom/mediav/ads/sdk/f/a;->cx:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    const-string v0, "\u70b9\u51fb\u4e8b\u4ef6:\u62fc\u63a5URL\u5931\u8d25"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u4e0b\u8f7d\u63d0\u9192"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u662f\u5426\u8981\u4e0b\u8f7d\u8be5\u5e94\u7528\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u4e0b\u8f7d"

    new-instance v2, Lcom/mediav/ads/sdk/d/g;

    invoke-direct {v2, p0}, Lcom/mediav/ads/sdk/d/g;-><init>(Lcom/mediav/ads/sdk/d/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    new-instance v2, Lcom/mediav/ads/sdk/d/h;

    invoke-direct {v2, p0}, Lcom/mediav/ads/sdk/d/h;-><init>(Lcom/mediav/ads/sdk/d/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_1

    :pswitch_1
    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->bb:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    const-class v2, Lcom/mediav/ads/sdk/act/MVLandingPage;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "click"

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "hash"

    iget-object v2, p0, Lcom/mediav/ads/sdk/d/f;->s:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewIntoLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    goto :goto_1

    :pswitch_2
    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->bb:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v1, v1, Lcom/mediav/ads/sdk/f/a;->cy:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string v1, "com.android.browser"

    const-string v2, "com.android.browser.BrowserActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->j:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/d/f;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v1, p0, Lcom/mediav/ads/sdk/d/f;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewIntoLandpage(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method
