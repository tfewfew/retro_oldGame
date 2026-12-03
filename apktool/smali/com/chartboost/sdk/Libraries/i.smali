.class public final Lcom/chartboost/sdk/Libraries/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/d$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Libraries/i$a;
    }
.end annotation


# static fields
.field private static a:Landroid/os/Handler;


# instance fields
.field private b:Lcom/chartboost/sdk/Libraries/i$a;

.field private c:Lcom/chartboost/sdk/d;

.field private d:F

.field private e:Lcom/chartboost/sdk/impl/bb$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 154
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/Libraries/i;->a:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/d;)V
    .locals 1

    .prologue
    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chartboost/sdk/Libraries/i;->d:F

    .line 162
    new-instance v0, Lcom/chartboost/sdk/Libraries/i$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/i$1;-><init>(Lcom/chartboost/sdk/Libraries/i;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->e:Lcom/chartboost/sdk/impl/bb$b;

    .line 171
    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/i;->c:Lcom/chartboost/sdk/d;

    .line 172
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/i;Lcom/chartboost/sdk/Libraries/i$a;)Lcom/chartboost/sdk/Libraries/i$a;
    .locals 0

    .prologue
    .line 16
    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    return-object p1
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/i;)Lcom/chartboost/sdk/d;
    .locals 1

    .prologue
    .line 16
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->c:Lcom/chartboost/sdk/d;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/Libraries/i;)Lcom/chartboost/sdk/impl/bb$b;
    .locals 1

    .prologue
    .line 16
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->e:Lcom/chartboost/sdk/impl/bb$b;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 4

    .prologue
    .line 192
    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 210
    :goto_0
    return-void

    .line 195
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/Libraries/i;->c:Lcom/chartboost/sdk/d;

    invoke-virtual {v1, p0}, Lcom/chartboost/sdk/d;->b(Lcom/chartboost/sdk/d$b;)V

    .line 197
    const-string v1, "url"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 198
    const-string v2, "checksum"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 199
    const-string v3, "scale"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->a(F)F

    move-result v0

    iput v0, p0, Lcom/chartboost/sdk/Libraries/i;->d:F

    .line 204
    sget-object v0, Lcom/chartboost/sdk/Libraries/i;->a:Landroid/os/Handler;

    new-instance v3, Lcom/chartboost/sdk/Libraries/i$2;

    invoke-direct {v3, p0, v1, v2, p3}, Lcom/chartboost/sdk/Libraries/i$2;-><init>(Lcom/chartboost/sdk/Libraries/i;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 185
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 186
    iget-object v1, p0, Lcom/chartboost/sdk/Libraries/i;->c:Lcom/chartboost/sdk/d;

    invoke-virtual {v1}, Lcom/chartboost/sdk/d;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {p0, v1, p1, v0}, Lcom/chartboost/sdk/Libraries/i;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 187
    return-void
.end method

.method public a()Z
    .locals 1

    .prologue
    .line 214
    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/i;->e()Z

    move-result v0

    return v0
.end method

.method public b()I
    .locals 2

    .prologue
    .line 175
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i$a;->d()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/i$a;->a(Lcom/chartboost/sdk/Libraries/i$a;)I

    move-result v1

    mul-int/2addr v0, v1

    return v0
.end method

.method public c()I
    .locals 2

    .prologue
    .line 179
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i$a;->e()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/i$a;->a(Lcom/chartboost/sdk/Libraries/i$a;)I

    move-result v1

    mul-int/2addr v0, v1

    return v0
.end method

.method public d()V
    .locals 1

    .prologue
    .line 218
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    if-eqz v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i$a;->c()V

    .line 220
    :cond_0
    return-void
.end method

.method public e()Z
    .locals 1

    .prologue
    .line 223
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public f()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 227
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/i;->b:Lcom/chartboost/sdk/Libraries/i$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/i$a;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public g()F
    .locals 1

    .prologue
    .line 231
    iget v0, p0, Lcom/chartboost/sdk/Libraries/i;->d:F

    return v0
.end method
