.class public Lcom/mediav/ads/sdk/view/AdImageView;
.super Landroid/widget/ImageView;


# instance fields
.field private bW:Lcom/mediav/ads/sdk/d/f;

.field private bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

.field private h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

.field private j:Landroid/content/Context;

.field private k:Lcom/mediav/ads/sdk/f/a;

.field private s:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->j:Landroid/content/Context;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->s:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bW:Lcom/mediav/ads/sdk/d/f;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->j:Landroid/content/Context;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->s:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bW:Lcom/mediav/ads/sdk/d/f;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->j:Landroid/content/Context;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->s:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bW:Lcom/mediav/ads/sdk/d/f;

    iput-object p2, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/AdImageView;->j:Landroid/content/Context;

    iput-object p3, p0, Lcom/mediav/ads/sdk/view/AdImageView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object p4, p0, Lcom/mediav/ads/sdk/view/AdImageView;->s:Ljava/lang/String;

    new-instance v0, Lcom/mediav/ads/sdk/view/a;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/view/a;-><init>(Lcom/mediav/ads/sdk/view/AdImageView;)V

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/AdImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/d/f;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bW:Lcom/mediav/ads/sdk/d/f;

    return-object v0
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/view/AdImageView;Lcom/mediav/ads/sdk/d/f;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bW:Lcom/mediav/ads/sdk/d/f;

    return-void
.end method

.method static synthetic b(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/f/a;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    return-object v0
.end method

.method static synthetic c(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->bk:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    return-object v0
.end method

.method static synthetic d(Lcom/mediav/ads/sdk/view/AdImageView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-object v0
.end method

.method static synthetic e(Lcom/mediav/ads/sdk/view/AdImageView;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->j:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic f(Lcom/mediav/ads/sdk/view/AdImageView;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->s:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final as()V
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-void
.end method

.method public final d(Lcom/mediav/ads/sdk/f/a;)V
    .locals 1

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/AdImageView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/AdImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
