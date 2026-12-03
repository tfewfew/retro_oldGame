.class public Lcom/mediav/ads/sdk/adcore/MediavAdView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# static fields
.field private static synthetic B:[I

.field private static synthetic C:[I

.field private static handler:Landroid/os/Handler;


# instance fields
.field private final A:F

.field private g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

.field private h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

.field private i:Lcom/mediav/ads/sdk/view/AdImageView;

.field private j:Landroid/content/Context;

.field private k:Lcom/mediav/ads/sdk/f/a;

.field private l:Ljava/lang/Boolean;

.field private m:Ljava/lang/String;

.field private n:Lcom/mediav/ads/sdk/view/b;

.field private o:Ljava/lang/Boolean;

.field private p:Ljava/util/Timer;

.field private q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

.field private r:Landroid/widget/ImageButton;

.field private s:Ljava/lang/String;

.field private final size:I

.field private t:Ljava/lang/Boolean;

.field private u:Lcom/mediav/ads/sdk/view/f;

.field private v:Ljava/lang/Boolean;

.field private w:Ljava/lang/Boolean;

.field private x:I

.field private y:I

.field private z:Ljava/util/TimerTask;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/mediav/ads/sdk/adcore/a;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/adcore/a;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->l:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->m:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->o:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->p:Ljava/util/Timer;

    sget-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    const-string v0, ""

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->t:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->v:Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->w:Ljava/lang/Boolean;

    new-instance v0, Lcom/mediav/ads/sdk/adcore/b;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/adcore/b;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->z:Ljava/util/TimerTask;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Lcom/mediav/ads/sdk/adcore/a;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/adcore/a;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->l:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->m:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->o:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->p:Ljava/util/Timer;

    sget-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    const-string v0, ""

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->t:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->v:Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->w:Ljava/lang/Boolean;

    new-instance v0, Lcom/mediav/ads/sdk/adcore/b;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/adcore/b;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->z:Ljava/util/TimerTask;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/mediav/ads/sdk/adcore/AD_TYPE;Ljava/lang/Boolean;Landroid/content/Context;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/mediav/ads/sdk/adcore/a;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/adcore/a;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->l:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->m:Ljava/lang/String;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->o:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->p:Ljava/util/Timer;

    sget-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    const-string v0, ""

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->t:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->v:Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->w:Ljava/lang/Boolean;

    new-instance v0, Lcom/mediav/ads/sdk/adcore/b;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/adcore/b;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->z:Ljava/util/TimerTask;

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0, p5}, Lcom/mediav/ads/sdk/model/k;->b(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->o:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    iput-object p2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->m:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    iput-object p0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object p3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    sget-object v0, Lcom/mediav/ads/sdk/c/e;->aS:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mediav/ads/sdk/c/e;->aX:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    if-ne p3, v0, :cond_0

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->p:Ljava/util/Timer;

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->p:Ljava/util/Timer;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->z:Ljava/util/TimerTask;

    sget-wide v2, Lcom/mediav/ads/sdk/c/d;->aC:J

    sget-wide v4, Lcom/mediav/ads/sdk/c/d;->aC:J

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/adcore/MediavAdView;Lcom/mediav/ads/sdk/f/a;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    return-void
.end method

.method private a(Lcom/mediav/ads/sdk/f/a;)V
    .locals 4

    const/4 v3, -0x1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/mediav/ads/sdk/view/f;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredWidth()I

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredHeight()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/mediav/ads/sdk/view/f;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    invoke-virtual {p0, v1, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    invoke-virtual {v0, p1}, Lcom/mediav/ads/sdk/view/f;->e(Lcom/mediav/ads/sdk/f/a;)V

    return-void
.end method

.method static synthetic b(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/AD_TYPE;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    return-object v0
.end method

.method private b()V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->w:Ljava/lang/Boolean;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setClickable(Z)V

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->closeAds()V

    return-void
.end method

.method static synthetic c(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->v:Ljava/lang/Boolean;

    return-object v0
.end method

.method private c()V
    .locals 3

    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j()[I

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    :cond_0
    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->d()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/mediav/ads/sdk/d/a;

    new-instance v2, Lcom/mediav/ads/sdk/adcore/d;

    invoke-direct {v2, p0}, Lcom/mediav/ads/sdk/adcore/d;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    invoke-direct {v1, v0, v2}, Lcom/mediav/ads/sdk/d/a;-><init>(Ljava/lang/String;Lcom/mediav/ads/sdk/d/c;)V

    :goto_0
    return-void

    :pswitch_0
    sget-object v0, Lcom/mediav/ads/sdk/c/e;->aX:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :pswitch_1
    sget-object v0, Lcom/mediav/ads/sdk/c/e;->aZ:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method static synthetic d(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-object v0
.end method

.method private d()Ljava/lang/String;
    .locals 10

    const-string v0, ""

    const-string v2, ""

    const-string v1, ""

    :try_start_0
    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ai()Ljava/lang/String;

    move-result-object v3

    const-string v4, "utf-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x40

    rem-long v6, v4, v6

    long-to-int v3, v6

    sget-object v6, Lcom/mediav/ads/sdk/e/d;->bA:[Ljava/lang/String;

    aget-object v3, v6, v3

    invoke-static {v3}, Lcom/mediav/ads/sdk/e/d;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/mediav/ads/sdk/e/d;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    move-object v3, v1

    move-object v4, v2

    :goto_0
    :try_start_1
    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j()[I

    move-result-object v1

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v2}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    :goto_1
    new-instance v1, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-direct {v1, v6, v7}, Ljava/util/Random;-><init>(J)V

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v1

    rem-int/lit8 v1, v1, 0xa

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    const-string v1, ""

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->ck:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v1, v1, Lcom/mediav/ads/sdk/f/a;->ck:Ljava/lang/String;

    move-object v2, v1

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "?adspaceid="

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->m:Ljava/lang/String;

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&os="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ae()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&imei="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ai()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&imsi="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->aj()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&mac="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ad()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&model="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ak()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "+"

    const-string v7, "%20"

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&channelid="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v5, Lcom/mediav/ads/sdk/c/d;->aN:Ljava/lang/String;

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&sdkv="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "1.3"

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&appv="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ac()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&screenwidth="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v5}, Lcom/mediav/ads/sdk/e/f;->b(Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&screenheight="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v5}, Lcom/mediav/ads/sdk/e/f;->b(Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&density="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ap()D

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&adsizewidth="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&adsizeheight="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&appname="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ab()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&apppkg="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->aa()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&istest="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->o:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "1"

    :goto_3
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&net="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->aq()Ljava/lang/String;

    move-result-object v5

    const-string v6, "utf-8"

    invoke-static {v5, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&adtype="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v5}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "&it="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "&ic="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&lastbannerid="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&loc="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/mediav/ads/sdk/c/d;->aO:Ljava/lang/String;

    const-string v3, "utf-8"

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v0

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "http://show.m.mediav.com/s"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v3

    move-object v3, v1

    move-object v4, v2

    goto/16 :goto_0

    :pswitch_0
    :try_start_2
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredWidth()I

    move-result v1

    const/16 v2, 0x2d0

    if-le v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredWidth()I

    move-result v1

    iput v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredWidth()I

    move-result v1

    int-to-double v6, v1

    const-wide v8, 0x4020333333333333L    # 8.1

    div-double/2addr v6, v8

    double-to-int v1, v6

    iput v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_1

    :catch_1
    move-exception v1

    const-string v1, "URL\u7f16\u7801\u5931\u8d25"

    invoke-static {v1}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    goto :goto_4

    :cond_0
    :try_start_3
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredWidth()I

    move-result v1

    iput v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredWidth()I

    move-result v1

    int-to-double v6, v1

    const-wide v8, 0x401999999999999aL    # 6.4

    div-double/2addr v6, v8

    double-to-int v1, v6

    iput v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    goto/16 :goto_1

    :pswitch_1
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredWidth()I

    move-result v1

    iput v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredHeight()I

    move-result v1

    iput v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    goto/16 :goto_1

    :cond_1
    const-string v1, "0"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_3

    :cond_2
    move-object v2, v1

    goto/16 :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private e()V
    .locals 6

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    if-nez v0, :cond_0

    new-instance v0, Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    :try_start_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/model/k;->H()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    sub-float/2addr v0, v3

    const/high16 v1, 0x41a00000    # 20.0f

    const/high16 v2, 0x41000000    # 8.0f

    div-float/2addr v0, v2

    add-float/2addr v0, v3

    mul-float/2addr v0, v1

    float-to-int v0, v0

    int-to-double v2, v0

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ap()D

    move-result-wide v4

    mul-double/2addr v2, v4

    double-to-int v1, v2

    int-to-double v2, v0

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ap()D

    move-result-wide v4

    mul-double/2addr v2, v4

    double-to-int v0, v2

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xb

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0, v2}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    new-instance v1, Lcom/mediav/ads/sdk/adcore/e;

    invoke-direct {v1, p0}, Lcom/mediav/ads/sdk/adcore/e;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static synthetic e(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0

    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->c()V

    return-void
.end method

.method private f()V
    .locals 8

    const-wide/high16 v6, 0x3fe8000000000000L    # 0.75

    const/4 v1, 0x0

    :try_start_0
    const-string v0, "-------------------\u6e32\u67d3\u5e7f\u544a-------------------"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->t:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x10

    if-lt v0, v2, :cond_5

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->I()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->removeView(Landroid/view/View;)V

    :cond_2
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->removeView(Landroid/view/View;)V

    :cond_3
    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k()[I

    move-result-object v0

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cA:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v2}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_0

    :cond_4
    :goto_2
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setClickable(Z)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->w:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_3
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->bringChildToFront(Landroid/view/View;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->bringChildToFront(Landroid/view/View;)V

    goto :goto_0

    :cond_5
    :try_start_1
    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->I()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6e32\u67d3\u5e7f\u544a:\u9519\u8bef\uff0cError Catched\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    const/16 v0, 0xb4

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_2
    invoke-static {v0, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setBackgroundColor(I)V

    goto :goto_1

    :pswitch_0
    const-string v0, "\u6e32\u67d3\u5e7f\u544a:\u9759\u6001\u56fe"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j()[I

    move-result-object v0

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v2}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_1

    :goto_4
    move v0, v1

    :goto_5
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xd

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/view/AdImageView;->as()V

    :cond_7
    new-instance v0, Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v4, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-direct {v0, v1, v3, p0, v4}, Lcom/mediav/ads/sdk/view/AdImageView;-><init>(Landroid/content/Context;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {p0, v0, v2}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/view/AdImageView;->d(Lcom/mediav/ads/sdk/f/a;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    if-ne v0, v1, :cond_8

    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->e()V

    :cond_8
    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->ba:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    goto/16 :goto_2

    :pswitch_1
    iget v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    iget v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    goto :goto_5

    :pswitch_2
    const/4 v1, -0x2

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ao()[I

    move-result-object v0

    const/4 v2, 0x0

    aget v2, v0, v2

    int-to-double v2, v2

    mul-double/2addr v2, v6

    double-to-int v2, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    int-to-double v4, v0

    mul-double/2addr v4, v6

    double-to-int v0, v4

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    iget-object v5, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v5, v5, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-le v5, v0, :cond_a

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-double v4, v3

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-double v6, v3

    div-double/2addr v4, v6

    int-to-double v6, v0

    mul-double/2addr v4, v6

    double-to-int v3, v4

    :goto_6
    if-le v3, v2, :cond_9

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-double v4, v0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-double v6, v0

    div-double/2addr v4, v6

    int-to-double v6, v2

    mul-double/2addr v4, v6

    double-to-int v0, v4

    move v3, v2

    move v2, v0

    :goto_7
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_4

    :pswitch_3
    const-string v0, "\u6e32\u67d3\u5e7f\u544a:MRAID"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    iget v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v1, Lcom/mediav/ads/sdk/view/b;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/mediav/ads/sdk/view/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v4, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p0, v4}, Lcom/mediav/ads/sdk/view/b;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-virtual {p0, v1, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->ba:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    goto/16 :goto_2

    :pswitch_4
    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->b()V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewGotAdFail(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_2

    :cond_9
    move v2, v0

    goto :goto_7

    :cond_a
    move v0, v3

    move v3, v4

    goto :goto_6

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_0
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method static synthetic f(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 8

    const-wide/high16 v6, 0x3fe8000000000000L    # 0.75

    const/4 v1, 0x0

    :try_start_0
    const-string v0, "-------------------\u6e32\u67d3\u5e7f\u544a-------------------"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->t:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x10

    if-lt v0, v2, :cond_5

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->I()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->removeView(Landroid/view/View;)V

    :cond_2
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->removeView(Landroid/view/View;)V

    :cond_3
    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k()[I

    move-result-object v0

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cA:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v2}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_0

    :cond_4
    :goto_2
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setClickable(Z)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->w:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_3
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->bringChildToFront(Landroid/view/View;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->u:Lcom/mediav/ads/sdk/view/f;

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->bringChildToFront(Landroid/view/View;)V

    goto :goto_0

    :cond_5
    :try_start_1
    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->I()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6e32\u67d3\u5e7f\u544a:\u9519\u8bef\uff0cError Catched\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    const/16 v0, 0xb4

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_2
    invoke-static {v0, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setBackgroundColor(I)V

    goto :goto_1

    :pswitch_0
    const-string v0, "\u6e32\u67d3\u5e7f\u544a:\u9759\u6001\u56fe"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j()[I

    move-result-object v0

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v2}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_1

    :goto_4
    move v0, v1

    :goto_5
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xd

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/view/AdImageView;->as()V

    :cond_7
    new-instance v0, Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v4, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-direct {v0, v1, v3, p0, v4}, Lcom/mediav/ads/sdk/view/AdImageView;-><init>(Landroid/content/Context;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {p0, v0, v2}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/view/AdImageView;->d(Lcom/mediav/ads/sdk/f/a;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    if-ne v0, v1, :cond_8

    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->e()V

    :cond_8
    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->ba:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    goto/16 :goto_2

    :pswitch_1
    iget v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    iget v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    goto :goto_5

    :pswitch_2
    const/4 v1, -0x2

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ao()[I

    move-result-object v0

    const/4 v2, 0x0

    aget v2, v0, v2

    int-to-double v2, v2

    mul-double/2addr v2, v6

    double-to-int v2, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    int-to-double v4, v0

    mul-double/2addr v4, v6

    double-to-int v0, v4

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    iget-object v5, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v5, v5, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-le v5, v0, :cond_a

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-double v4, v3

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, v3, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-double v6, v3

    div-double/2addr v4, v6

    int-to-double v6, v0

    mul-double/2addr v4, v6

    double-to-int v3, v4

    :goto_6
    if-le v3, v2, :cond_9

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-double v4, v0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-double v6, v0

    div-double/2addr v4, v6

    int-to-double v6, v2

    mul-double/2addr v4, v6

    double-to-int v0, v4

    move v3, v2

    move v2, v0

    :goto_7
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_4

    :pswitch_3
    const-string v0, "\u6e32\u67d3\u5e7f\u544a:MRAID"

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->o(Ljava/lang/String;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    iget v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v1, Lcom/mediav/ads/sdk/view/b;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/mediav/ads/sdk/view/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v4, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p0, v4}, Lcom/mediav/ads/sdk/view/b;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-virtual {p0, v1, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/model/k;->E()Lcom/mediav/ads/sdk/model/p;

    move-result-object v0

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/f;->ba:Lcom/mediav/ads/sdk/c/f;

    invoke-virtual {v0, v1, v2}, Lcom/mediav/ads/sdk/model/p;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/c/f;)V

    goto/16 :goto_2

    :pswitch_4
    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->b()V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewGotAdFail(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_2

    :cond_9
    move v2, v0

    goto :goto_7

    :cond_a
    move v0, v3

    move v3, v4

    goto :goto_6

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_0
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method static synthetic g(Lcom/mediav/ads/sdk/adcore/MediavAdView;)Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    return-object v0
.end method

.method private g()V
    .locals 5

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    iget v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v1, Lcom/mediav/ads/sdk/view/b;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/mediav/ads/sdk/view/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v4, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p0, v4}, Lcom/mediav/ads/sdk/view/b;->a(Lcom/mediav/ads/sdk/f/a;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->n:Lcom/mediav/ads/sdk/view/b;

    invoke-virtual {p0, v1, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private h()V
    .locals 9

    const/high16 v8, 0x3f800000    # 1.0f

    const-wide/high16 v6, 0x3fe8000000000000L    # 0.75

    const/4 v0, 0x0

    invoke-static {}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j()[I

    move-result-object v1

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v2}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    move v3, v0

    :goto_0
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v3, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xd

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {v0}, Lcom/mediav/ads/sdk/view/AdImageView;->as()V

    :cond_0
    new-instance v0, Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v4, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-direct {v0, v2, v3, p0, v4}, Lcom/mediav/ads/sdk/view/AdImageView;-><init>(Landroid/content/Context;Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    invoke-virtual {p0, v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->i:Lcom/mediav/ads/sdk/view/AdImageView;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    invoke-virtual {v0, v1}, Lcom/mediav/ads/sdk/view/AdImageView;->d(Lcom/mediav/ads/sdk/f/a;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->q:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    if-nez v0, :cond_1

    new-instance v0, Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->j:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    :try_start_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/model/k;->H()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    sub-float/2addr v0, v8

    const/high16 v1, 0x41a00000    # 20.0f

    const/high16 v2, 0x41000000    # 8.0f

    div-float/2addr v0, v2

    add-float/2addr v0, v8

    mul-float/2addr v0, v1

    float-to-int v0, v0

    int-to-double v2, v0

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ap()D

    move-result-wide v4

    mul-double/2addr v2, v4

    double-to-int v1, v2

    int-to-double v2, v0

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ap()D

    move-result-wide v4

    mul-double/2addr v2, v4

    double-to-int v0, v2

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xb

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0, v2}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->r:Landroid/widget/ImageButton;

    new-instance v1, Lcom/mediav/ads/sdk/adcore/e;

    invoke-direct {v1, p0}, Lcom/mediav/ads/sdk/adcore/e;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void

    :pswitch_0
    iget v3, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->x:I

    iget v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->y:I

    goto/16 :goto_0

    :pswitch_1
    const/4 v3, -0x2

    invoke-static {}, Lcom/mediav/ads/sdk/e/f;->ao()[I

    move-result-object v2

    aget v0, v2, v0

    int-to-double v0, v0

    mul-double/2addr v0, v6

    double-to-int v1, v0

    const/4 v0, 0x1

    aget v0, v2, v0

    int-to-double v4, v0

    mul-double/2addr v4, v6

    double-to-int v0, v4

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget-object v5, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v5, v5, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-le v5, v0, :cond_3

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-double v4, v2

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v2, v2, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-double v6, v2

    div-double/2addr v4, v6

    int-to-double v6, v0

    mul-double/2addr v4, v6

    double-to-int v2, v4

    :goto_2
    if-le v2, v1, :cond_2

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-double v4, v0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-double v6, v0

    div-double/2addr v4, v6

    int-to-double v6, v1

    mul-double/2addr v4, v6

    double-to-int v0, v4

    move v2, v1

    move v1, v0

    :goto_3
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move v0, v3

    goto/16 :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_1

    :cond_2
    move v1, v0

    goto :goto_3

    :cond_3
    move v0, v2

    move v2, v4

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method static synthetic h(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V
    .locals 0

    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->b()V

    return-void
.end method

.method static synthetic i()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method private static synthetic j()[I
    .locals 3

    sget-object v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->B:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->values()[Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->BANNER:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_1

    :goto_1
    :try_start_1
    sget-object v1, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->INTERSTITIAL:Lcom/mediav/ads/sdk/adcore/AD_TYPE;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/adcore/AD_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_0

    :goto_2
    sput-object v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->B:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_1
.end method

.method private static synthetic k()[I
    .locals 3

    sget-object v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->C:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/mediav/ads/sdk/c/c;->N()[Lcom/mediav/ads/sdk/c/c;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/mediav/ads/sdk/c/c;->az:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_1
    :try_start_1
    sget-object v1, Lcom/mediav/ads/sdk/c/c;->aA:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    sget-object v1, Lcom/mediav/ads/sdk/c/c;->ay:Lcom/mediav/ads/sdk/c/c;

    invoke-virtual {v1}, Lcom/mediav/ads/sdk/c/c;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    sput-object v0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->C:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    goto :goto_1
.end method


# virtual methods
.method public closeAds()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-interface {v0, v1}, Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;->onAdviewClosed(Lcom/mediav/ads/sdk/adcore/MediavAdView;)V

    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setVisibility(I)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->v:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5173\u95ed\u5e7f\u544a\u5931\u8d25: Error="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public forceRefresh()V
    .locals 0

    invoke-direct {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->c()V

    return-void
.end method

.method protected measureChild(Landroid/view/View;II)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;->measureChild(Landroid/view/View;II)V

    return-void
.end method

.method protected measureChildWithMargins(Landroid/view/View;IIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    return-void
.end method

.method public onActivityFinishing()V
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->removeAllViews()V

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->k:Lcom/mediav/ads/sdk/f/a;

    iget-object v0, v0, Lcom/mediav/ads/sdk/f/a;->cC:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onGlobalLayout()V
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->l:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/mediav/ads/sdk/c/e;->aS:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    invoke-direct {v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->c()V

    :cond_0
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->l:Ljava/lang/Boolean;

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public setAdEventListener(Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;)V
    .locals 3

    new-instance v0, Lcom/mediav/ads/sdk/b/a;

    iget-object v1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iget-object v2, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->s:Ljava/lang/String;

    invoke-direct {v0, p1, v1, v2}, Lcom/mediav/ads/sdk/b/a;-><init>(Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V

    invoke-static {}, Lcom/mediav/ads/sdk/model/k;->J()Lcom/mediav/ads/sdk/model/k;

    move-result-object v1

    iget-object v1, v1, Lcom/mediav/ads/sdk/model/k;->Y:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->g:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    :cond_0
    return-void
.end method

.method public setAdRepeatTime(I)V
    .locals 2

    const/16 v0, 0x3c

    const/16 v1, 0x14

    if-ge p1, v1, :cond_1

    :goto_0
    if-le v1, v0, :cond_0

    :goto_1
    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    sput-wide v0, Lcom/mediav/ads/sdk/c/d;->aC:J

    return-void

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    move v1, p1

    goto :goto_0
.end method

.method public showAds()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->w:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setVisibility(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/adcore/MediavAdView;->setClickable(Z)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/mediav/ads/sdk/adcore/MediavAdView;->v:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5173\u95ed\u5e7f\u544a\u5931\u8d25: Error="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediav/ads/sdk/e/c;->p(Ljava/lang/String;)V

    goto :goto_0
.end method
