.class public final Lcom/mediav/ads/sdk/view/f;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private ce:Landroid/widget/Button;

.field private cf:Lcom/mediav/ads/sdk/view/i;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/f;->cf:Lcom/mediav/ads/sdk/view/i;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 7

    const/4 v0, 0x0

    const/16 v6, 0x96

    const/16 v5, 0x1e

    const/4 v4, 0x0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/f;->cf:Lcom/mediav/ads/sdk/view/i;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/f;->setClickable(Z)V

    const/16 v0, 0xb2

    invoke-static {v0, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/f;->setBackgroundColor(I)V

    new-instance v0, Lcom/mediav/ads/sdk/view/g;

    invoke-direct {v0, p0}, Lcom/mediav/ads/sdk/view/g;-><init>(Lcom/mediav/ads/sdk/view/f;)V

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/f;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    const/16 v1, 0xff

    const/16 v2, 0xa0

    const/16 v3, 0xe8

    invoke-static {v1, v4, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundColor(I)V

    const/16 v0, 0x46

    const/16 v1, 0x4b

    if-ge p2, v1, :cond_0

    add-int/lit8 v0, p2, -0x5

    :cond_0
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iput v5, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    const/16 v0, 0xb

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    if-le p2, v6, :cond_1

    iput v5, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    :goto_0
    iget-object v0, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    new-instance v2, Lcom/mediav/ads/sdk/view/h;

    invoke-direct {v2, p0}, Lcom/mediav/ads/sdk/view/h;-><init>(Lcom/mediav/ads/sdk/view/f;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    invoke-virtual {p0, v0, v1}, Lcom/mediav/ads/sdk/view/f;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_1
    const/16 v0, 0xf

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0
.end method

.method static synthetic a(Lcom/mediav/ads/sdk/view/f;)Lcom/mediav/ads/sdk/view/i;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/f;->cf:Lcom/mediav/ads/sdk/view/i;

    return-object v0
.end method

.method private a(Lcom/mediav/ads/sdk/view/i;)V
    .locals 0

    iput-object p1, p0, Lcom/mediav/ads/sdk/view/f;->cf:Lcom/mediav/ads/sdk/view/i;

    return-void
.end method

.method private at()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/f;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public final au()V
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/mediav/ads/sdk/view/f;->setVisibility(I)V

    return-void
.end method

.method public final e(Lcom/mediav/ads/sdk/f/a;)V
    .locals 3

    const-string v0, "\u53bb\u770b\u770b"

    iget-object v1, p1, Lcom/mediav/ads/sdk/f/a;->cw:Lcom/mediav/ads/sdk/c/a;

    sget-object v2, Lcom/mediav/ads/sdk/c/a;->au:Lcom/mediav/ads/sdk/c/a;

    if-ne v1, v2, :cond_0

    const-string v0, "\u4e0b\u8f7d"

    :cond_0
    iget-object v1, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/mediav/ads/sdk/view/f;->ce:Landroid/widget/Button;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method
