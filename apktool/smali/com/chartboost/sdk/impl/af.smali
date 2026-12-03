.class public abstract Lcom/chartboost/sdk/impl/af;
.super Lcom/chartboost/sdk/d;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/af$a;
    }
.end annotation


# static fields
.field private static j:I


# instance fields
.field protected C:Ljava/lang/String;

.field protected D:Lcom/chartboost/sdk/Libraries/e$a;

.field public E:F

.field private k:Lcom/chartboost/sdk/Libraries/i;

.field private l:Lcom/chartboost/sdk/Libraries/i;

.field private m:Lcom/chartboost/sdk/Libraries/i;

.field private n:Lcom/chartboost/sdk/Libraries/i;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 28
    const/16 v0, 0x5400

    sput v0, Lcom/chartboost/sdk/impl/af;->j:I

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 146
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/d;-><init>(Lcom/chartboost/sdk/Model/a;)V

    .line 37
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chartboost/sdk/impl/af;->E:F

    .line 148
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/af;->k:Lcom/chartboost/sdk/Libraries/i;

    .line 149
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/af;->l:Lcom/chartboost/sdk/Libraries/i;

    .line 150
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/af;->m:Lcom/chartboost/sdk/Libraries/i;

    .line 151
    new-instance v0, Lcom/chartboost/sdk/Libraries/i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i;-><init>(Lcom/chartboost/sdk/d;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/af;->n:Lcom/chartboost/sdk/Libraries/i;

    .line 152
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->k:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->l:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->m:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/af;)Lcom/chartboost/sdk/Libraries/i;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->n:Lcom/chartboost/sdk/Libraries/i;

    return-object v0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/af;)V
    .locals 0

    .prologue
    .line 22
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/af;->h()V

    return-void
.end method

.method static synthetic q()I
    .locals 1

    .prologue
    .line 22
    sget v0, Lcom/chartboost/sdk/impl/af;->j:I

    return v0
.end method

.method static synthetic r()I
    .locals 2

    .prologue
    .line 22
    sget v0, Lcom/chartboost/sdk/impl/af;->j:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/chartboost/sdk/impl/af;->j:I

    return v0
.end method


# virtual methods
.method public a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/i;F)V
    .locals 2

    .prologue
    .line 186
    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/i;->b()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v1

    div-float/2addr v0, v1

    mul-float/2addr v0, p3

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 187
    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/i;->c()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/i;->g()F

    move-result v1

    div-float/2addr v0, v1

    mul-float/2addr v0, p3

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 188
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 156
    invoke-super {p0, p1}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 171
    :goto_0
    return v0

    .line 159
    :cond_0
    const-string v1, "ad_id"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/af;->C:Ljava/lang/String;

    .line 160
    const-string v1, "ux"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/af;->D:Lcom/chartboost/sdk/Libraries/e$a;

    .line 162
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "frame-portrait"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/af;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "close-portrait"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 163
    :cond_1
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/af;->h:Z

    .line 164
    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/af;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "frame-landscape"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/chartboost/sdk/impl/af;->d:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "close-landscape"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 165
    :cond_3
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/af;->i:Z

    .line 167
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->l:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "frame-landscape"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->k:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "frame-portrait"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 169
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->n:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "close-landscape"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 170
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->m:Lcom/chartboost/sdk/Libraries/i;

    const-string v1, "close-portrait"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/i;->a(Ljava/lang/String;)V

    .line 171
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected b(Ljava/lang/String;)Landroid/graphics/Point;
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 175
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->d:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "offset"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    .line 176
    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    new-instance v0, Landroid/graphics/Point;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v2

    const-string v3, "y"

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/graphics/Point;-><init>(II)V

    .line 178
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v2, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0
.end method

.method public d()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 192
    invoke-super {p0}, Lcom/chartboost/sdk/d;->d()V

    .line 193
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->l:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 194
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->k:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 195
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->n:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 196
    iget-object v0, p0, Lcom/chartboost/sdk/impl/af;->m:Lcom/chartboost/sdk/Libraries/i;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i;->d()V

    .line 197
    iput-object v1, p0, Lcom/chartboost/sdk/impl/af;->l:Lcom/chartboost/sdk/Libraries/i;

    .line 198
    iput-object v1, p0, Lcom/chartboost/sdk/impl/af;->k:Lcom/chartboost/sdk/Libraries/i;

    .line 199
    iput-object v1, p0, Lcom/chartboost/sdk/impl/af;->n:Lcom/chartboost/sdk/Libraries/i;

    .line 200
    iput-object v1, p0, Lcom/chartboost/sdk/impl/af;->m:Lcom/chartboost/sdk/Libraries/i;

    .line 201
    return-void
.end method
