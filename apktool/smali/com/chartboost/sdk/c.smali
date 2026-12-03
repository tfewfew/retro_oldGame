.class public final Lcom/chartboost/sdk/c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/c$3;
    }
.end annotation


# static fields
.field private static e:Lcom/chartboost/sdk/c;


# instance fields
.field protected a:Z

.field private b:Lcom/chartboost/sdk/Chartboost;

.field private c:Lcom/chartboost/sdk/CBPreferences;

.field private d:Lcom/chartboost/sdk/impl/bn;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/Chartboost;)V
    .locals 1

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/c;->a:Z

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    .line 40
    iput-object p1, p0, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/Chartboost;

    .line 41
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/c;->c:Lcom/chartboost/sdk/CBPreferences;

    .line 42
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/c;)Lcom/chartboost/sdk/CBPreferences;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/chartboost/sdk/c;->c:Lcom/chartboost/sdk/CBPreferences;

    return-object v0
.end method

.method protected static a(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/c;
    .locals 1

    .prologue
    .line 45
    sget-object v0, Lcom/chartboost/sdk/c;->e:Lcom/chartboost/sdk/c;

    if-nez v0, :cond_0

    .line 46
    new-instance v0, Lcom/chartboost/sdk/c;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/c;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    sput-object v0, Lcom/chartboost/sdk/c;->e:Lcom/chartboost/sdk/c;

    .line 48
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/c;->e:Lcom/chartboost/sdk/c;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/c;)Lcom/chartboost/sdk/Chartboost;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/Chartboost;

    return-object v0
.end method

.method private d()V
    .locals 2

    .prologue
    .line 244
    const-string v0, "CBViewController"

    const-string v1, "###### Closeingimpression "

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 245
    iget-object v0, p0, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->c()Landroid/app/Activity;

    move-result-object v0

    .line 246
    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/chartboost/sdk/CBImpressionActivity;

    if-eqz v1, :cond_0

    .line 247
    iget-object v1, p0, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->d()V

    .line 248
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 250
    :cond_0
    return-void
.end method

.method private d(Lcom/chartboost/sdk/Model/a;)V
    .locals 5

    .prologue
    const/4 v4, -0x1

    .line 73
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    if-eq v0, p1, :cond_1

    .line 75
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->IMPRESSION_ALREADY_VISIBLE:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 122
    :cond_0
    :goto_0
    return-void

    .line 79
    :cond_1
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-eq v0, v1, :cond_3

    const/4 v0, 0x1

    .line 80
    :goto_1
    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    iput-object v1, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 82
    iget-object v1, p0, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->c()Landroid/app/Activity;

    move-result-object v2

    .line 83
    if-nez v2, :cond_4

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_HOST_ACTIVITY:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    .line 84
    :goto_2
    if-nez v1, :cond_2

    .line 85
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->h()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object v1

    .line 86
    :cond_2
    if-eqz v1, :cond_5

    .line 87
    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_0

    .line 79
    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    .line 83
    :cond_4
    const/4 v1, 0x0

    goto :goto_2

    .line 91
    :cond_5
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    if-nez v1, :cond_6

    .line 92
    new-instance v1, Lcom/chartboost/sdk/impl/bn;

    invoke-direct {v1, v2, p1}, Lcom/chartboost/sdk/impl/bn;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/Model/a;)V

    iput-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    .line 93
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    :cond_6
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bn;->a()V

    .line 98
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    iput-object v1, p1, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    .line 99
    if-eqz v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->e()Lcom/chartboost/sdk/impl/bf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bf;->a()V

    .line 103
    sget-object v0, Lcom/chartboost/sdk/impl/be$b;->a:Lcom/chartboost/sdk/impl/be$b;

    .line 104
    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v2, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v1, v2, :cond_7

    .line 105
    sget-object v0, Lcom/chartboost/sdk/impl/be$b;->c:Lcom/chartboost/sdk/impl/be$b;

    .line 106
    :cond_7
    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "animation"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/chartboost/sdk/impl/be$b;->a(I)Lcom/chartboost/sdk/impl/be$b;

    move-result-object v1

    .line 107
    if-eqz v1, :cond_8

    move-object v0, v1

    .line 109
    :cond_8
    iget-object v1, p0, Lcom/chartboost/sdk/c;->c:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v1}, Lcom/chartboost/sdk/CBPreferences;->getAnimationsOff()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 110
    sget-object v0, Lcom/chartboost/sdk/impl/be$b;->g:Lcom/chartboost/sdk/impl/be$b;

    .line 112
    :cond_9
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->k()V

    .line 113
    new-instance v1, Lcom/chartboost/sdk/c$1;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/c$1;-><init>(Lcom/chartboost/sdk/c;)V

    invoke-static {v0, p1, v1}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;)V

    .line 120
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/b$a;->e(Lcom/chartboost/sdk/Model/a;)V

    goto/16 :goto_0
.end method

.method private e(Lcom/chartboost/sdk/Model/a;)V
    .locals 4

    .prologue
    const/4 v3, -0x1

    .line 173
    iget-object v0, p0, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->c()Landroid/app/Activity;

    move-result-object v0

    .line 174
    if-nez v0, :cond_0

    .line 175
    const-string v0, "No host activity to display loading view"

    invoke-static {p0, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    :goto_0
    return-void

    .line 179
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    if-nez v1, :cond_1

    .line 180
    new-instance v1, Lcom/chartboost/sdk/impl/bn;

    invoke-direct {v1, v0, p1}, Lcom/chartboost/sdk/impl/bn;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/Model/a;)V

    iput-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    .line 181
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->b()V

    goto :goto_0
.end method


# virtual methods
.method protected a(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    .prologue
    .line 54
    sget-object v0, Lcom/chartboost/sdk/c$3;->a:[I

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a$b;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 66
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/c;->d(Lcom/chartboost/sdk/Model/a;)V

    .line 69
    :goto_0
    return-void

    .line 57
    :pswitch_0
    iget-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->j:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->k:Z

    if-nez v0, :cond_0

    .line 58
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/c;->e(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    .line 60
    :cond_0
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/c;->d(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    .line 63
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/c;->e(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    .line 54
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Z)V
    .locals 2

    .prologue
    .line 130
    const-string v0, "CBViewController"

    const-string v1, "###### dismiss impressiony"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    new-instance v0, Lcom/chartboost/sdk/c$2;

    invoke-direct {v0, p0, p2, p1}, Lcom/chartboost/sdk/c$2;-><init>(Lcom/chartboost/sdk/c;ZLcom/chartboost/sdk/Model/a;)V

    .line 165
    iget-boolean v1, p1, Lcom/chartboost/sdk/Model/a;->l:Z

    if-eqz v1, :cond_0

    .line 166
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Model/a;->b(Ljava/lang/Runnable;)V

    .line 170
    :goto_0
    return-void

    .line 168
    :cond_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0
.end method

.method public a(Z)V
    .locals 2

    .prologue
    .line 192
    const-string v0, "CBViewController"

    const-string v1, "###### dismiss loading view"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    invoke-virtual {p0}, Lcom/chartboost/sdk/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->c()V

    .line 196
    if-eqz p1, :cond_0

    .line 197
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/c;->c(Lcom/chartboost/sdk/Model/a;)V

    .line 201
    :cond_0
    return-void
.end method

.method public a()Z
    .locals 1

    .prologue
    .line 254
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    .prologue
    .line 205
    const-string v0, "CBViewController"

    const-string v1, "###### removing impression silently"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    invoke-virtual {p0}, Lcom/chartboost/sdk/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/c;->a(Z)V

    .line 209
    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->g()V

    .line 212
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    check-cast v0, Landroid/view/ViewGroup;

    .line 213
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 217
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    .line 218
    return-void

    .line 214
    :catch_0
    move-exception v0

    .line 215
    const-string v1, "CBViewController"

    const-string v2, "Exception removing impression silently"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public b()Z
    .locals 1

    .prologue
    .line 259
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c()Lcom/chartboost/sdk/impl/bn;
    .locals 1

    .prologue
    .line 264
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    return-object v0
.end method

.method public c(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    .prologue
    .line 221
    const-string v0, "CBViewController"

    const-string v1, "###### removing impression "

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->g:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 224
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    if-nez v0, :cond_1

    .line 225
    iget-object v0, p0, Lcom/chartboost/sdk/c;->c:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getImpressionsUseActivities()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    invoke-direct {p0}, Lcom/chartboost/sdk/c;->d()V

    .line 241
    :cond_0
    :goto_0
    return-void

    .line 230
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    check-cast v0, Landroid/view/ViewGroup;

    .line 231
    iget-object v1, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 235
    :goto_1
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->f()V

    .line 236
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/c;->d:Lcom/chartboost/sdk/impl/bn;

    .line 237
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/c;->a:Z

    .line 239
    iget-object v0, p0, Lcom/chartboost/sdk/c;->c:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getImpressionsUseActivities()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    invoke-direct {p0}, Lcom/chartboost/sdk/c;->d()V

    goto :goto_0

    .line 232
    :catch_0
    move-exception v0

    .line 233
    const-string v1, "CBViewController"

    const-string v2, "Exception removing impression "

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1
.end method
