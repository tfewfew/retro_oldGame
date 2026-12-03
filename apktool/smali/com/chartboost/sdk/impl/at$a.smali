.class public Lcom/chartboost/sdk/impl/at$a;
.super Lcom/chartboost/sdk/d$a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/at;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/at$a$a;
    }
.end annotation


# instance fields
.field final synthetic c:Lcom/chartboost/sdk/impl/at;

.field private d:Landroid/widget/ImageView;

.field private e:Landroid/widget/ImageView;

.field private f:Landroid/widget/FrameLayout;

.field private g:Lcom/chartboost/sdk/impl/bl;

.field private h:Lcom/chartboost/sdk/impl/bp;

.field private i:Lcom/chartboost/sdk/impl/bp;

.field private j:Lcom/chartboost/sdk/impl/at$a$a;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/at;Landroid/content/Context;)V
    .locals 5

    .prologue
    const/4 v2, 0x1

    const v4, -0x1c1c1d

    const/4 v1, 0x0

    .line 66
    iput-object p1, p0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/d$a;-><init>(Lcom/chartboost/sdk/d;Landroid/content/Context;)V

    .line 69
    invoke-virtual {p0, v4}, Lcom/chartboost/sdk/impl/at$a;->setBackgroundColor(I)V

    .line 71
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->f:Landroid/widget/FrameLayout;

    .line 72
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    .line 73
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    .line 75
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v0

    .line 76
    new-instance v3, Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    invoke-direct {v3, p2, v0}, Lcom/chartboost/sdk/impl/bl;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    .line 77
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->b()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 79
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->f:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 80
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 81
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 83
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 85
    new-instance v0, Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    invoke-direct {v0, p2, v1}, Lcom/chartboost/sdk/impl/bp;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->h:Lcom/chartboost/sdk/impl/bp;

    .line 86
    new-instance v0, Lcom/chartboost/sdk/impl/bp;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->f:Landroid/widget/FrameLayout;

    invoke-direct {v0, p2, v1}, Lcom/chartboost/sdk/impl/bp;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    .line 88
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->addView(Landroid/view/View;)V

    .line 89
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->f:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 90
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->h:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->addView(Landroid/view/View;)V

    .line 92
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->a(Landroid/view/View;)V

    .line 93
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->f:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->a(Landroid/view/View;)V

    .line 94
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->a(Landroid/view/View;)V

    .line 95
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->a(Landroid/view/View;)V

    .line 96
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->h:Lcom/chartboost/sdk/impl/bp;

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->a(Landroid/view/View;)V

    .line 98
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    new-instance v1, Lcom/chartboost/sdk/impl/at$a$1;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/sdk/impl/at$a$1;-><init>(Lcom/chartboost/sdk/impl/at$a;Lcom/chartboost/sdk/impl/at;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    new-instance v0, Lcom/chartboost/sdk/impl/at$a$a;

    invoke-direct {v0, p0, p2}, Lcom/chartboost/sdk/impl/at$a$a;-><init>(Lcom/chartboost/sdk/impl/at$a;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->j:Lcom/chartboost/sdk/impl/at$a$a;

    .line 106
    return-void

    :cond_0
    move v0, v2

    .line 76
    goto :goto_0
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/at;Landroid/content/Context;Lcom/chartboost/sdk/impl/at$1;)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/at$a;-><init>(Lcom/chartboost/sdk/impl/at;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/at$a;)Lcom/chartboost/sdk/impl/bl;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    return-object v0
.end method

.method private a(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 111
    const/16 v0, 0xc8

    .line 112
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getId()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 113
    const/16 v0, 0xc9

    .line 114
    :cond_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v2, v1

    move v1, v0

    move-object v0, v2

    .line 115
    :goto_0
    if-eqz v0, :cond_1

    .line 116
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/at$a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    .line 118
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setId(I)V

    .line 119
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setSaveEnabled(Z)V

    .line 120
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/at$a;Z)Z
    .locals 0

    .prologue
    .line 55
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/at$a;->a:Z

    return p1
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/at$a;Z)Z
    .locals 0

    .prologue
    .line 55
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/at$a;->a:Z

    return p1
.end method


# virtual methods
.method protected a(II)V
    .locals 11

    .prologue
    const/4 v3, 0x0

    const/4 v1, -0x1

    const/16 v2, 0x32

    const/16 v10, 0xa

    const/4 v8, -0x2

    .line 125
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->a()Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->a()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->removeView(Landroid/view/View;)V

    .line 128
    :cond_0
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x11

    invoke-direct {v4, v8, v8, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 130
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v8, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 132
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 134
    new-instance v7, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 137
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v8

    .line 139
    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    :goto_0
    iput v0, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 140
    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v1

    :goto_1
    iput v0, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 141
    sget-object v0, Lcom/chartboost/sdk/impl/at$1;->a:[I

    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v9

    aget v0, v0, v9

    packed-switch v0, :pswitch_data_0

    .line 157
    :goto_2
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v9, p0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v9}, Lcom/chartboost/sdk/impl/at;->b(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v9

    invoke-virtual {v9}, Lcom/chartboost/sdk/Libraries/i;->f()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct {v0, v9}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    .line 158
    sget-object v9, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-virtual {v0, v9}, Landroid/graphics/drawable/BitmapDrawable;->setTileModeX(Landroid/graphics/Shader$TileMode;)V

    .line 159
    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-virtual {v0, v9}, Landroid/graphics/drawable/BitmapDrawable;->setTileModeY(Landroid/graphics/Shader$TileMode;)V

    .line 160
    iget-object v9, p0, Lcom/chartboost/sdk/impl/at$a;->f:Landroid/widget/FrameLayout;

    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 162
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at;->c(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 163
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    iget-object v9, p0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v9}, Lcom/chartboost/sdk/impl/at;->c(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v9

    invoke-virtual {v9}, Lcom/chartboost/sdk/Libraries/i;->f()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 164
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at;->c(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->b()I

    move-result v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 165
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at;->c(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->c()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 169
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    iget-object v9, p0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v9}, Lcom/chartboost/sdk/impl/at;->d(Lcom/chartboost/sdk/impl/at;)Lcom/chartboost/sdk/Libraries/i;

    move-result-object v9

    invoke-virtual {v9}, Lcom/chartboost/sdk/Libraries/i;->f()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 171
    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x1e

    :goto_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 173
    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_4
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 175
    sget-object v0, Lcom/chartboost/sdk/impl/at$1;->a:[I

    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_1

    .line 196
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 197
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 199
    const/16 v0, 0xb

    invoke-virtual {v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 203
    :goto_5
    iput v1, v7, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 204
    iput v1, v7, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 205
    sget-object v0, Lcom/chartboost/sdk/impl/at$1;->a:[I

    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_2

    .line 217
    const/4 v0, 0x3

    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bp;->getId()I

    move-result v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 220
    :goto_6
    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v8}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v0

    if-eqz v0, :cond_6

    move v0, v3

    :goto_7
    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/bl;->a(I)V

    .line 221
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->a()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->a(Landroid/view/View;)V

    .line 222
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->j:Lcom/chartboost/sdk/impl/at$a$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bl;->a(Landroid/widget/BaseAdapter;)V

    .line 223
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->a()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {p0, v0, v7}, Lcom/chartboost/sdk/impl/at$a;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_180:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    if-ne v8, v0, :cond_7

    .line 225
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->b()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 232
    :goto_8
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v0, v5}, Lcom/chartboost/sdk/impl/bp;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 235
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->h:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v0, v6}, Lcom/chartboost/sdk/impl/bp;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 240
    new-instance v0, Lcom/chartboost/sdk/impl/at$a$2;

    invoke-direct {v0, p0, v8}, Lcom/chartboost/sdk/impl/at$a$2;-><init>(Lcom/chartboost/sdk/impl/at$a;Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/at$a;->post(Ljava/lang/Runnable;)Z

    .line 254
    return-void

    :cond_2
    move v0, v1

    .line 139
    goto/16 :goto_0

    .line 140
    :cond_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    goto/16 :goto_1

    .line 143
    :pswitch_0
    const/16 v0, 0xb

    invoke-virtual {v5, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto/16 :goto_2

    .line 146
    :pswitch_1
    const/16 v0, 0xc

    invoke-virtual {v5, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto/16 :goto_2

    :cond_4
    move v0, v2

    .line 171
    goto/16 :goto_3

    .line 173
    :cond_5
    const/16 v2, 0x1e

    goto/16 :goto_4

    .line 177
    :pswitch_2
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 178
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 180
    const/16 v0, 0xb

    invoke-virtual {v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 181
    const/16 v0, 0xc

    invoke-virtual {v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto/16 :goto_5

    .line 184
    :pswitch_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 185
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 187
    const/16 v0, 0xc

    invoke-virtual {v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto/16 :goto_5

    .line 190
    :pswitch_4
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 191
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iput v0, v6, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    goto/16 :goto_5

    .line 207
    :pswitch_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bp;->getId()I

    move-result v0

    invoke-virtual {v7, v3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto/16 :goto_6

    .line 210
    :pswitch_6
    const/4 v0, 0x2

    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bp;->getId()I

    move-result v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto/16 :goto_6

    .line 213
    :pswitch_7
    const/4 v0, 0x1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a;->i:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bp;->getId()I

    move-result v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto/16 :goto_6

    .line 220
    :cond_6
    const/4 v0, 0x1

    goto/16 :goto_7

    .line 226
    :cond_7
    sget-object v0, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_90:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    if-ne v8, v0, :cond_8

    .line 227
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->b()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto/16 :goto_8

    .line 229
    :cond_8
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->b()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto/16 :goto_8

    .line 141
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 175
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch

    .line 205
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method

.method public c()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 258
    invoke-super {p0}, Lcom/chartboost/sdk/d$a;->c()V

    .line 259
    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->d:Landroid/widget/ImageView;

    .line 260
    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->e:Landroid/widget/ImageView;

    .line 261
    iput-object v0, p0, Lcom/chartboost/sdk/impl/at$a;->g:Lcom/chartboost/sdk/impl/bl;

    .line 262
    return-void
.end method
