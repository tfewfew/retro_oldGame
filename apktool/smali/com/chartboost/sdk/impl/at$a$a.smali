.class public Lcom/chartboost/sdk/impl/at$a$a;
.super Landroid/widget/ArrayAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/at$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lcom/chartboost/sdk/Libraries/e$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/at$a;

.field private b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/at$a;Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 268
    iput-object p1, p0, Lcom/chartboost/sdk/impl/at$a$a;->a:Lcom/chartboost/sdk/impl/at$a;

    .line 269
    const/4 v0, 0x0

    iget-object v1, p1, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/at;->e(Lcom/chartboost/sdk/impl/at;)Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, p2, v0, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 270
    iput-object p2, p0, Lcom/chartboost/sdk/impl/at$a$a;->b:Landroid/content/Context;

    .line 271
    return-void
.end method


# virtual methods
.method public a(I)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    .prologue
    .line 336
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$a;->a:Lcom/chartboost/sdk/impl/at$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at;->e(Lcom/chartboost/sdk/impl/at;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Libraries/e$a;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .prologue
    .line 330
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$a;->a:Lcom/chartboost/sdk/impl/at$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at;->e(Lcom/chartboost/sdk/impl/at;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 331
    return v0
.end method

.method public synthetic getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # I

    .prologue
    .line 264
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/at$a$a;->a(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v5, -0x1

    .line 275
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v2

    .line 276
    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isReverse()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 277
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/at$a$a;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int p1, v0, p1

    .line 279
    :cond_0
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/at$a$a;->a(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v3

    .line 280
    const-string v0, "type"

    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 281
    const/4 v1, 0x0

    .line 284
    if-nez p2, :cond_5

    .line 285
    const-string v4, "featured"

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 286
    new-instance v1, Lcom/chartboost/sdk/impl/ao;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$a;->b:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/chartboost/sdk/impl/ao;-><init>(Landroid/content/Context;)V

    .line 292
    :cond_1
    :goto_0
    new-instance p2, Lcom/chartboost/sdk/impl/bp;

    .end local p2    # "convertView":Landroid/view/View;
    iget-object v4, p0, Lcom/chartboost/sdk/impl/at$a$a;->b:Landroid/content/Context;

    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-direct {p2, v4, v0}, Lcom/chartboost/sdk/impl/bp;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 298
    :goto_1
    invoke-interface {v1, v3, p1}, Lcom/chartboost/sdk/impl/at$b;->a(Lcom/chartboost/sdk/Libraries/e$a;I)V

    move-object v0, v1

    .line 299
    check-cast v0, Lcom/chartboost/sdk/impl/an;

    .line 301
    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->isOdd()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 302
    new-instance v2, Landroid/widget/AbsListView$LayoutParams;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/at$b;->a()I

    move-result v4

    invoke-direct {v2, v4, v5}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v2}, Lcom/chartboost/sdk/impl/bp;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    :goto_2
    new-instance v2, Lcom/chartboost/sdk/impl/at$a$a$1;

    invoke-direct {v2, p0, v3, p1}, Lcom/chartboost/sdk/impl/at$a$a$1;-><init>(Lcom/chartboost/sdk/impl/at$a$a;Lcom/chartboost/sdk/Libraries/e$a;I)V

    .line 318
    iput-object v2, v0, Lcom/chartboost/sdk/impl/an;->a:Landroid/view/View$OnClickListener;

    .line 320
    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/an;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 321
    instance-of v0, v1, Lcom/chartboost/sdk/impl/ap;

    if-eqz v0, :cond_2

    .line 322
    check-cast v1, Lcom/chartboost/sdk/impl/ap;

    iget-object v0, v1, Lcom/chartboost/sdk/impl/ap;->b:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/au;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 325
    :cond_2
    return-object p2

    .line 287
    .restart local p2    # "convertView":Landroid/view/View;
    :cond_3
    const-string v4, "regular"

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 288
    new-instance v1, Lcom/chartboost/sdk/impl/ap;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$a;->b:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/chartboost/sdk/impl/ap;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 289
    :cond_4
    const-string v4, "webview"

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 290
    new-instance v1, Lcom/chartboost/sdk/impl/aq;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$a;->b:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/chartboost/sdk/impl/aq;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 294
    :cond_5
    check-cast p2, Lcom/chartboost/sdk/impl/bp;

    .line 295
    .end local p2    # "convertView":Landroid/view/View;
    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/bp;->a()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/at$b;

    move-object v1, v0

    goto :goto_1

    .line 305
    :cond_6
    new-instance v2, Landroid/widget/AbsListView$LayoutParams;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/at$b;->a()I

    move-result v4

    invoke-direct {v2, v5, v4}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v2}, Lcom/chartboost/sdk/impl/bp;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2
.end method
