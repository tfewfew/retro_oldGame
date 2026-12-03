.class public Lcom/chartboost/sdk/impl/bg;
.super Landroid/widget/ImageView;
.source "SourceFile"


# instance fields
.field private a:Lcom/chartboost/sdk/Libraries/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 16
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 23
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bg;->a:Lcom/chartboost/sdk/Libraries/i;

    .line 17
    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/i;)V
    .locals 2

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bg;->a:Lcom/chartboost/sdk/Libraries/i;

    if-ne v0, p1, :cond_0

    .line 31
    :goto_0
    return-void

    .line 29
    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bg;->a:Lcom/chartboost/sdk/Libraries/i;

    .line 30
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/i;->f()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bg;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1
    .param p1, "adImage"    # Landroid/graphics/Bitmap;

    .prologue
    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bg;->a:Lcom/chartboost/sdk/Libraries/i;

    .line 38
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bg;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 39
    return-void
.end method
