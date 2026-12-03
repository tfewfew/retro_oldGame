.class public Lcom/chartboost/sdk/impl/ap;
.super Lcom/chartboost/sdk/impl/an;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/at$b;


# instance fields
.field public b:Lcom/chartboost/sdk/impl/au;

.field private c:Lcom/chartboost/sdk/impl/ar;

.field private d:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    .line 27
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/an;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance v0, Lcom/chartboost/sdk/impl/ar;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/ar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ap;->c:Lcom/chartboost/sdk/impl/ar;

    .line 29
    new-instance v0, Lcom/chartboost/sdk/impl/au;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/au;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ap;->b:Lcom/chartboost/sdk/impl/au;

    .line 30
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    .line 32
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 33
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    const/4 v1, 0x2

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 34
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v3, v3, v3, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 35
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 36
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 37
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 39
    const v0, -0x333334

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ap;->setBackgroundColor(I)V

    .line 40
    invoke-virtual {p0, v4}, Lcom/chartboost/sdk/impl/ap;->setFocusable(Z)V

    .line 42
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->c:Lcom/chartboost/sdk/impl/ar;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ap;->addView(Landroid/view/View;)V

    .line 43
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ap;->addView(Landroid/view/View;)V

    .line 44
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->b:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ap;->addView(Landroid/view/View;)V

    .line 45
    return-void
.end method


# virtual methods
.method public a()I
    .locals 2

    .prologue
    .line 93
    const/16 v0, 0x46

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ap;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;I)V
    .locals 6

    .prologue
    .line 49
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    const-string v1, "name"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "Unknown App"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    const-string v0, "deep-text"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 51
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 52
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ap;->b:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/au;->setText(Ljava/lang/CharSequence;)V

    .line 58
    :goto_0
    const-string v0, "assets"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    .line 59
    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 61
    const-string v0, "index"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 62
    invoke-static {}, Lcom/chartboost/sdk/impl/bb;->a()Lcom/chartboost/sdk/impl/bb;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "checksum"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ap;->c:Lcom/chartboost/sdk/impl/ar;

    invoke-virtual/range {v0 .. v5}, Lcom/chartboost/sdk/impl/bb;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/impl/bb$b;Landroid/widget/ImageView;Landroid/os/Bundle;)V

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ap;->b()V

    .line 67
    return-void

    .line 54
    :cond_1
    const-string v0, "text"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "VIEW"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ap;->b:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/au;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method protected b()V
    .locals 6

    .prologue
    const/16 v5, 0x10

    const/4 v3, -0x2

    .line 71
    const/16 v0, 0x32

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ap;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    .line 72
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 73
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 74
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 76
    const/16 v3, 0xa

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ap;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v3

    .line 77
    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 78
    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 79
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 81
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 82
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 83
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 85
    iget-object v3, p0, Lcom/chartboost/sdk/impl/ap;->c:Lcom/chartboost/sdk/impl/ar;

    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/ar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ap;->c:Lcom/chartboost/sdk/impl/ar;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/impl/ar;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 87
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ap;->d:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ap;->b:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/au;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    return-void
.end method
