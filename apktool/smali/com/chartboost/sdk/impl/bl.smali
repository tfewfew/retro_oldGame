.class public final Lcom/chartboost/sdk/impl/bl;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Landroid/widget/ScrollView;

.field private b:Landroid/widget/HorizontalScrollView;

.field private c:Landroid/view/ViewGroup;

.field private d:Landroid/widget/LinearLayout;

.field private e:Landroid/widget/BaseAdapter;

.field private f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private i:I

.field private j:Landroid/database/DataSetObserver;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    new-instance v0, Lcom/chartboost/sdk/impl/bl$2;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bl$2;-><init>(Lcom/chartboost/sdk/impl/bl;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->j:Landroid/database/DataSetObserver;

    .line 54
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    .line 55
    iput p2, p0, Lcom/chartboost/sdk/impl/bl;->i:I

    .line 56
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 57
    if-nez p2, :cond_0

    .line 58
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bl;->a(Landroid/content/Context;)Landroid/widget/HorizontalScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    .line 62
    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->f:Ljava/util/List;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->g:Ljava/util/List;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->h:Ljava/util/List;

    .line 67
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/chartboost/sdk/impl/bl$1;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/bl$1;-><init>(Lcom/chartboost/sdk/impl/bl;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 83
    return-void

    .line 60
    :cond_0
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bl;->b(Landroid/content/Context;)Landroid/widget/ScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    goto :goto_0
.end method

.method private a(Landroid/content/Context;)Landroid/widget/HorizontalScrollView;
    .locals 2

    .prologue
    .line 86
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->b:Landroid/widget/HorizontalScrollView;

    if-nez v0, :cond_0

    .line 87
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->b:Landroid/widget/HorizontalScrollView;

    .line 88
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->b:Landroid/widget/HorizontalScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->b:Landroid/widget/HorizontalScrollView;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method private b(Landroid/content/Context;)Landroid/widget/ScrollView;
    .locals 2

    .prologue
    .line 94
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->a:Landroid/widget/ScrollView;

    if-nez v0, :cond_0

    .line 95
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->a:Landroid/widget/ScrollView;

    .line 96
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->a:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->a:Landroid/widget/ScrollView;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->h:Ljava/util/List;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->g:Ljava/util/List;

    return-object v0
.end method

.method private d()Landroid/content/Context;
    .locals 1

    .prologue
    .line 148
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/bl;)Ljava/util/List;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->f:Ljava/util/List;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/BaseAdapter;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->e:Landroid/widget/BaseAdapter;

    return-object v0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/bl;)I
    .locals 1

    .prologue
    .line 41
    iget v0, p0, Lcom/chartboost/sdk/impl/bl;->i:I

    return v0
.end method


# virtual methods
.method public a()Landroid/view/ViewGroup;
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public a(I)V
    .locals 2

    .prologue
    .line 134
    iget v0, p0, Lcom/chartboost/sdk/impl/bl;->i:I

    if-eq p1, v0, :cond_0

    .line 135
    iput p1, p0, Lcom/chartboost/sdk/impl/bl;->i:I

    .line 136
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 137
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 138
    if-nez p1, :cond_1

    .line 139
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bl;->d()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/bl;->a(Landroid/content/Context;)Landroid/widget/HorizontalScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    .line 143
    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 145
    :cond_0
    return-void

    .line 141
    :cond_1
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bl;->d()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/bl;->b(Landroid/content/Context;)Landroid/widget/ScrollView;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    goto :goto_0
.end method

.method public a(Landroid/widget/BaseAdapter;)V
    .locals 3

    .prologue
    .line 107
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->e:Landroid/widget/BaseAdapter;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->e:Landroid/widget/BaseAdapter;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->j:Landroid/database/DataSetObserver;

    invoke-virtual {v0, v1}, Landroid/widget/BaseAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 109
    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bl;->e:Landroid/widget/BaseAdapter;

    .line 110
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->e:Landroid/widget/BaseAdapter;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->j:Landroid/database/DataSetObserver;

    invoke-virtual {v0, v1}, Landroid/widget/BaseAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 112
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 113
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 114
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 115
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->e:Landroid/widget/BaseAdapter;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->getViewTypeCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 116
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->f:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->g:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 119
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 121
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->e:Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 122
    return-void
.end method

.method public b()Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 199
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->d:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public c()V
    .locals 2

    .prologue
    .line 203
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->a:Landroid/widget/ScrollView;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->a:Landroid/widget/ScrollView;

    if-eqz v0, :cond_1

    .line 204
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->a:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    .line 207
    :cond_0
    :goto_0
    return-void

    .line 205
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->c:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl;->b:Landroid/widget/HorizontalScrollView;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->b:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    .line 206
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl;->b:Landroid/widget/HorizontalScrollView;

    const/16 v1, 0x42

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->fullScroll(I)Z

    goto :goto_0
.end method
