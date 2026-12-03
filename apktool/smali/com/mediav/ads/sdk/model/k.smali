.class public final Lcom/mediav/ads/sdk/model/k;
.super Ljava/lang/Object;


# static fields
.field private static ad:Lcom/mediav/ads/sdk/model/k;


# instance fields
.field public Y:Ljava/util/ArrayList;

.field private Z:Landroid/graphics/drawable/BitmapDrawable;

.field private aa:Landroid/graphics/drawable/BitmapDrawable;

.field private ab:Landroid/content/IntentFilter;

.field private ac:Lcom/mediav/ads/sdk/model/SystemReceiver;

.field private ae:Lcom/mediav/ads/sdk/model/i;

.field private af:Lcom/mediav/ads/sdk/model/d;

.field private ag:Lcom/mediav/ads/sdk/model/l;

.field private ah:Lcom/mediav/ads/sdk/model/p;

.field private ai:Lcom/mediav/ads/sdk/model/a;

.field private aj:Lcom/mediav/ads/sdk/d/q;

.field private ak:Ljava/lang/Boolean;

.field private j:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/mediav/ads/sdk/model/k;->ad:Lcom/mediav/ads/sdk/model/k;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->Y:Ljava/util/ArrayList;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->Z:Landroid/graphics/drawable/BitmapDrawable;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->aa:Landroid/graphics/drawable/BitmapDrawable;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->ac:Lcom/mediav/ads/sdk/model/SystemReceiver;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->ae:Lcom/mediav/ads/sdk/model/i;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->af:Lcom/mediav/ads/sdk/model/d;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->ag:Lcom/mediav/ads/sdk/model/l;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->ah:Lcom/mediav/ads/sdk/model/p;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->ai:Lcom/mediav/ads/sdk/model/a;

    iput-object v1, p0, Lcom/mediav/ads/sdk/model/k;->aj:Lcom/mediav/ads/sdk/d/q;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ak:Ljava/lang/Boolean;

    return-void
.end method

.method public static J()Lcom/mediav/ads/sdk/model/k;
    .locals 1

    sget-object v0, Lcom/mediav/ads/sdk/model/k;->ad:Lcom/mediav/ads/sdk/model/k;

    if-nez v0, :cond_0

    new-instance v0, Lcom/mediav/ads/sdk/model/k;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/model/k;-><init>()V

    sput-object v0, Lcom/mediav/ads/sdk/model/k;->ad:Lcom/mediav/ads/sdk/model/k;

    :cond_0
    sget-object v0, Lcom/mediav/ads/sdk/model/k;->ad:Lcom/mediav/ads/sdk/model/k;

    return-object v0
.end method


# virtual methods
.method public final D()Lcom/mediav/ads/sdk/model/SystemReceiver;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ac:Lcom/mediav/ads/sdk/model/SystemReceiver;

    return-object v0
.end method

.method public final E()Lcom/mediav/ads/sdk/model/p;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ah:Lcom/mediav/ads/sdk/model/p;

    return-object v0
.end method

.method public final F()Lcom/mediav/ads/sdk/model/a;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ai:Lcom/mediav/ads/sdk/model/a;

    return-object v0
.end method

.method public final G()V
    .locals 3

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->ac:Lcom/mediav/ads/sdk/model/SystemReceiver;

    iget-object v2, p0, Lcom/mediav/ads/sdk/model/k;->ab:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public final H()Landroid/graphics/drawable/BitmapDrawable;
    .locals 4

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->Z:Landroid/graphics/drawable/BitmapDrawable;

    if-nez v0, :cond_0

    :try_start_0
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "mediav_ad_close.png"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->Z:Landroid/graphics/drawable/BitmapDrawable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->Z:Landroid/graphics/drawable/BitmapDrawable;

    return-object v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public final I()Landroid/graphics/drawable/BitmapDrawable;
    .locals 4

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->aa:Landroid/graphics/drawable/BitmapDrawable;

    if-nez v0, :cond_0

    :try_start_0
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "mediav_ad_bg.jpg"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->aa:Landroid/graphics/drawable/BitmapDrawable;

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->aa:Landroid/graphics/drawable/BitmapDrawable;

    sget-object v1, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;->setTileModeXY(Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->aa:Landroid/graphics/drawable/BitmapDrawable;

    return-object v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public final b(Landroid/content/Context;)V
    .locals 2

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ak:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_7

    iput-object p1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/f;->d(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ae:Lcom/mediav/ads/sdk/model/i;

    if-nez v0, :cond_0

    new-instance v0, Lcom/mediav/ads/sdk/model/i;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mediav/ads/sdk/model/i;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ae:Lcom/mediav/ads/sdk/model/i;

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->af:Lcom/mediav/ads/sdk/model/d;

    if-nez v0, :cond_1

    new-instance v0, Lcom/mediav/ads/sdk/model/d;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mediav/ads/sdk/model/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->af:Lcom/mediav/ads/sdk/model/d;

    :cond_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ag:Lcom/mediav/ads/sdk/model/l;

    if-nez v0, :cond_2

    new-instance v0, Lcom/mediav/ads/sdk/model/l;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mediav/ads/sdk/model/l;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ag:Lcom/mediav/ads/sdk/model/l;

    :cond_2
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ac:Lcom/mediav/ads/sdk/model/SystemReceiver;

    if-nez v0, :cond_3

    new-instance v0, Lcom/mediav/ads/sdk/model/SystemReceiver;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/model/SystemReceiver;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ac:Lcom/mediav/ads/sdk/model/SystemReceiver;

    :cond_3
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ah:Lcom/mediav/ads/sdk/model/p;

    if-nez v0, :cond_4

    new-instance v0, Lcom/mediav/ads/sdk/model/p;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/model/p;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ah:Lcom/mediav/ads/sdk/model/p;

    :cond_4
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ai:Lcom/mediav/ads/sdk/model/a;

    if-nez v0, :cond_5

    new-instance v0, Lcom/mediav/ads/sdk/model/a;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mediav/ads/sdk/model/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ai:Lcom/mediav/ads/sdk/model/a;

    :cond_5
    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->aj:Lcom/mediav/ads/sdk/d/q;

    if-nez v0, :cond_6

    new-instance v0, Lcom/mediav/ads/sdk/d/q;

    iget-object v1, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mediav/ads/sdk/d/q;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->aj:Lcom/mediav/ads/sdk/d/q;

    :cond_6
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/model/k;->ak:Ljava/lang/Boolean;

    :cond_7
    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/model/k;->j:Landroid/content/Context;

    return-object v0
.end method
