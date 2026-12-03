.class public final Lcom/chartboost/sdk/Model/a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Model/a$1;,
        Lcom/chartboost/sdk/Model/a$a;,
        Lcom/chartboost/sdk/Model/a$c;,
        Lcom/chartboost/sdk/Model/a$b;
    }
.end annotation


# instance fields
.field public a:Lcom/chartboost/sdk/Libraries/e$a;

.field public b:Ljava/util/Date;

.field public c:Lcom/chartboost/sdk/Model/a$b;

.field public d:Lcom/chartboost/sdk/Model/a$c;

.field public e:Ljava/lang/String;

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Lcom/chartboost/sdk/impl/bn;

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Lcom/chartboost/sdk/impl/av;

.field public n:Z

.field public o:Z

.field private p:Lcom/chartboost/sdk/d;

.field private q:Lcom/chartboost/sdk/Model/a$a;

.field private r:Ljava/lang/Runnable;

.field private s:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->k:Z

    .line 96
    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->l:Z

    .line 101
    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->n:Z

    .line 103
    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->o:Z

    .line 108
    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->a:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 109
    iput-boolean p2, p0, Lcom/chartboost/sdk/Model/a;->f:Z

    .line 110
    iput-boolean p2, p0, Lcom/chartboost/sdk/Model/a;->g:Z

    .line 111
    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->h:Z

    .line 112
    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    .line 113
    iput-boolean p4, p0, Lcom/chartboost/sdk/Model/a;->j:Z

    .line 114
    sget-object v0, Lcom/chartboost/sdk/Libraries/e$a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    .line 116
    iput-object p3, p0, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    .line 117
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 118
    const-string v0, "Default"

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    .line 119
    :cond_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 152
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->b(Lcom/chartboost/sdk/Model/a;)V

    .line 154
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a$a;)V
    .locals 2

    .prologue
    .line 122
    if-nez p1, :cond_0

    .line 123
    invoke-static {}, Lcom/chartboost/sdk/Libraries/e$a;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    .line 124
    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    .line 125
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->b:Ljava/util/Date;

    .line 126
    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->a:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 127
    iput-object p2, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    .line 129
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "native"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 131
    if-eqz v0, :cond_1

    .line 132
    sget-object v0, Lcom/chartboost/sdk/Model/a$1;->a:[I

    iget-object v1, p0, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a$c;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 147
    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    .line 148
    return-void

    .line 134
    :pswitch_0
    new-instance v0, Lcom/chartboost/sdk/impl/ad;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ad;-><init>(Lcom/chartboost/sdk/Model/a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    goto :goto_0

    .line 137
    :pswitch_1
    new-instance v0, Lcom/chartboost/sdk/impl/ae;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ae;-><init>(Lcom/chartboost/sdk/Model/a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    goto :goto_0

    .line 140
    :pswitch_2
    new-instance v0, Lcom/chartboost/sdk/impl/at;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/at;-><init>(Lcom/chartboost/sdk/Model/a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    goto :goto_0

    .line 144
    :cond_1
    new-instance v0, Lcom/chartboost/sdk/impl/bq;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bq;-><init>(Lcom/chartboost/sdk/Model/a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    goto :goto_0

    .line 132
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 1

    .prologue
    .line 182
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    .line 183
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    invoke-interface {v0, p0, p1}, Lcom/chartboost/sdk/Model/a$a;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 184
    :cond_0
    return-void
.end method

.method public a(Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 262
    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->r:Ljava/lang/Runnable;

    .line 263
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 2

    .prologue
    .line 164
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->l:Z

    if-eqz v0, :cond_1

    .line 178
    :cond_0
    :goto_0
    return-void

    .line 167
    :cond_1
    if-eqz p1, :cond_3

    .line 168
    :goto_1
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "deep-link"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 169
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 171
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Model/a;->a(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-eqz v1, :cond_2

    move-object p1, v0

    .line 177
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    invoke-interface {v0, p0, p1, p2}, Lcom/chartboost/sdk/Model/a$a;->a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    goto :goto_0

    .line 167
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "link"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 173
    :catch_0
    move-exception v0

    goto :goto_2
.end method

.method public a(Ljava/lang/String;)Z
    .locals 3

    .prologue
    .line 329
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 330
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 331
    const/high16 v2, 0x10000

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 332
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()V
    .locals 1

    .prologue
    .line 158
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->a(Lcom/chartboost/sdk/Model/a;)V

    .line 160
    :cond_0
    return-void
.end method

.method public b(Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 266
    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->s:Ljava/lang/Runnable;

    .line 267
    return-void
.end method

.method public c()V
    .locals 1

    .prologue
    .line 188
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->c(Lcom/chartboost/sdk/Model/a;)V

    .line 190
    :cond_0
    return-void
.end method

.method public d()V
    .locals 1

    .prologue
    .line 194
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->q:Lcom/chartboost/sdk/Model/a$a;

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->d(Lcom/chartboost/sdk/Model/a;)V

    .line 197
    :cond_0
    return-void
.end method

.method public e()Z
    .locals 1

    .prologue
    .line 203
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->b()Z

    .line 204
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->e()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 205
    const/4 v0, 0x1

    .line 208
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public f()V
    .locals 1

    .prologue
    .line 213
    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->g()V

    .line 214
    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->g:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->h:Z

    if-nez v0, :cond_0

    .line 215
    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->d:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 221
    :goto_0
    return-void

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    if-eqz v0, :cond_1

    .line 219
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->d()V

    .line 220
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    goto :goto_0
.end method

.method public g()V
    .locals 3

    .prologue
    .line 225
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    if-eqz v0, :cond_1

    .line 226
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->d()V

    .line 228
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->e()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/d$a;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    iget-object v1, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v1}, Lcom/chartboost/sdk/d;->e()Lcom/chartboost/sdk/d$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bn;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 233
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    .line 235
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    if-eqz v0, :cond_2

    .line 236
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->f()V

    .line 237
    :cond_2
    return-void

    .line 230
    :catch_0
    move-exception v0

    .line 231
    const-string v1, "CBImpression"

    const-string v2, "Exception raised while cleaning up views"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public h()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;
    .locals 1

    .prologue
    .line 244
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->c()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object v0

    return-object v0
.end method

.method public i()Lcom/chartboost/sdk/impl/bn$a;
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->e()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    return-object v0
.end method

.method public j()V
    .locals 2

    .prologue
    .line 252
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->e()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->e()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/d$a;->setVisibility(I)V

    .line 255
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->r:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 256
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->r:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 257
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->r:Ljava/lang/Runnable;

    .line 259
    :cond_1
    return-void
.end method

.method public k()V
    .locals 1

    .prologue
    .line 270
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->l:Z

    .line 271
    return-void
.end method

.method public l()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 274
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->s:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->s:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 276
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->s:Ljava/lang/Runnable;

    .line 278
    :cond_0
    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->l:Z

    .line 279
    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->k:Z

    .line 280
    return-void
.end method

.method public m()Ljava/lang/String;
    .locals 2

    .prologue
    .line 283
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "ad_id"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public n()Lcom/chartboost/sdk/b;
    .locals 2

    .prologue
    .line 287
    sget-object v0, Lcom/chartboost/sdk/Model/a$1;->a:[I

    iget-object v1, p0, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a$c;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 294
    invoke-static {}, Lcom/chartboost/sdk/impl/ab;->e()Lcom/chartboost/sdk/impl/ab;

    move-result-object v0

    :goto_0
    return-object v0

    .line 289
    :pswitch_0
    invoke-static {}, Lcom/chartboost/sdk/impl/as;->e()Lcom/chartboost/sdk/impl/as;

    move-result-object v0

    goto :goto_0

    .line 291
    :pswitch_1
    invoke-static {}, Lcom/chartboost/sdk/impl/ac;->f()Lcom/chartboost/sdk/impl/ac;

    move-result-object v0

    goto :goto_0

    .line 287
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public o()V
    .locals 1

    .prologue
    .line 303
    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/b;->i(Lcom/chartboost/sdk/Model/a;)V

    .line 304
    return-void
.end method

.method public p()Z
    .locals 1

    .prologue
    .line 308
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    if-eqz v0, :cond_0

    .line 309
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->j()Z

    move-result v0

    .line 310
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public q()V
    .locals 1

    .prologue
    .line 314
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    if-eqz v0, :cond_0

    .line 315
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->k()V

    .line 316
    :cond_0
    return-void
.end method

.method public r()V
    .locals 1

    .prologue
    .line 319
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->p:Lcom/chartboost/sdk/d;

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->l()V

    .line 321
    :cond_0
    return-void
.end method
