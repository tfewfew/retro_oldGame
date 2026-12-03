.class Lcom/chartboost/sdk/impl/bl$2;
.super Landroid/database/DataSetObserver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bl;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bl;)V
    .locals 0

    .prologue
    .line 151
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 9

    .prologue
    const/4 v8, -0x1

    const/4 v7, -0x2

    const/4 v4, 0x0

    .line 154
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    move v2, v4

    .line 155
    :goto_0
    if-ge v2, v3, :cond_0

    .line 156
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->c(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->b(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 157
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bl;->d(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v5

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bl;->b(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 158
    iget-object v5, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v5}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 159
    invoke-interface {v0, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 160
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->b(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 164
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 166
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->e(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->getCount()I

    move-result v5

    move v3, v4

    .line 167
    :goto_1
    if-ge v3, v5, :cond_4

    .line 168
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->e(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/BaseAdapter;->getItemViewType(I)I

    move-result v2

    .line 169
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->c(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 170
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bl;->d(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 171
    iget-object v6, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v6}, Lcom/chartboost/sdk/impl/bl;->b(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    const/4 v2, 0x0

    .line 174
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 175
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 176
    invoke-interface {v1, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 178
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bl;->e(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/BaseAdapter;

    move-result-object v1

    iget-object v6, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v6}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v1, v3, v2, v6}, Landroid/widget/BaseAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 179
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->f(Lcom/chartboost/sdk/impl/bl;)I

    move-result v0

    if-nez v0, :cond_3

    .line 184
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 189
    :goto_2
    add-int/lit8 v2, v5, -0x1

    if-ge v3, v2, :cond_2

    .line 190
    const/4 v2, 0x1

    invoke-virtual {v0, v4, v4, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 191
    :cond_2
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    .line 187
    :cond_3
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    goto :goto_2

    .line 194
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 195
    return-void
.end method
