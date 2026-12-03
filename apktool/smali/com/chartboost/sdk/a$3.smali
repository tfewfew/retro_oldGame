.class Lcom/chartboost/sdk/a$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/Model/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/a;)V
    .locals 0

    .prologue
    .line 123
    iput-object p1, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    .prologue
    .line 130
    .line 131
    iget-object v1, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    monitor-enter v1

    .line 132
    :try_start_0
    iget-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    .line 133
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v2, Lcom/chartboost/sdk/Model/a$b;->a:Lcom/chartboost/sdk/Model/a$b;

    if-ne v1, v2, :cond_0

    .line 136
    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->b:Lcom/chartboost/sdk/Model/a$b;

    iput-object v1, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 137
    if-eqz v0, :cond_0

    .line 138
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;)V

    .line 142
    :cond_0
    if-nez v0, :cond_1

    .line 143
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/b;->f(Lcom/chartboost/sdk/Model/a;)V

    .line 144
    :cond_1
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/b;->m(Lcom/chartboost/sdk/Model/a;)V

    .line 145
    return-void

    .line 133
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 1

    .prologue
    .line 231
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 232
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 175
    .line 176
    if-eqz p2, :cond_4

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "null"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    move v0, v1

    .line 178
    :goto_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/chartboost/sdk/b$a;->a(Lcom/chartboost/sdk/Model/a;)V

    .line 180
    iget-object v3, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v4, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-eq v3, v4, :cond_0

    .line 181
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/chartboost/sdk/b$a;->c(Lcom/chartboost/sdk/Model/a;)V

    .line 183
    iget-object v3, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v4, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-ne v3, v4, :cond_0

    .line 184
    iget-object v3, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v3}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v3

    .line 185
    if-eqz v3, :cond_0

    .line 186
    if-nez v0, :cond_5

    :goto_1
    invoke-virtual {v3, p1, v1}, Lcom/chartboost/sdk/c;->a(Lcom/chartboost/sdk/Model/a;Z)V

    .line 189
    :cond_0
    if-eqz v0, :cond_6

    .line 191
    new-instance v1, Lcom/chartboost/sdk/impl/av;

    const-string v0, "api/click"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v1, v0, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->c()Landroid/app/Activity;

    move-result-object v0

    .line 193
    if-nez v0, :cond_1

    .line 194
    iget-object v0, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getValidContext()Landroid/content/Context;

    move-result-object v0

    .line 195
    :cond_1
    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/av;->b(Landroid/content/Context;)V

    .line 197
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "to"

    invoke-virtual {v1, v0, v2}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 198
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "cgn"

    invoke-virtual {v1, v0, v2}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 199
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "creative"

    invoke-virtual {v1, v0, v2}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 200
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "ad_id"

    invoke-virtual {v1, v0, v2}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 201
    const-string v0, "cgn"

    invoke-virtual {v1, p3, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 202
    const-string v0, "creative"

    invoke-virtual {v1, p3, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 203
    const-string v0, "type"

    invoke-virtual {v1, p3, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 204
    const-string v0, "more_type"

    invoke-virtual {v1, p3, v0}, Lcom/chartboost/sdk/impl/av;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;)V

    .line 206
    iput-object v1, p1, Lcom/chartboost/sdk/Model/a;->m:Lcom/chartboost/sdk/impl/av;

    .line 208
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-eq v0, v1, :cond_2

    .line 209
    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->f:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 210
    iget-object v0, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Model/a;)V

    .line 212
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0, p1, p2}, Lcom/chartboost/sdk/a;->b(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V

    .line 218
    :goto_2
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->a:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_7

    .line 219
    const-string v0, "interstitial"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    :cond_3
    :goto_3
    return-void

    :cond_4
    move v0, v2

    .line 176
    goto/16 :goto_0

    :cond_5
    move v1, v2

    .line 186
    goto/16 :goto_1

    .line 214
    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->c(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/impl/ba$a;

    move-result-object v0

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_INVALID:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    invoke-interface {v0, p1, v2, p2, v1}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    goto :goto_2

    .line 220
    :cond_7
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_8

    .line 221
    const-string v0, "more-apps"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 222
    :cond_8
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_3

    .line 223
    const-string v0, "rewarded-video"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3
.end method

.method public b(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    .prologue
    .line 152
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/b$a;->c(Lcom/chartboost/sdk/Model/a;)V

    .line 153
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/b;->b()Lcom/chartboost/sdk/b$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/b$a;->b(Lcom/chartboost/sdk/Model/a;)V

    .line 155
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-ne v0, v1, :cond_0

    .line 156
    iget-object v0, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v0

    .line 157
    if-eqz v0, :cond_0

    .line 158
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/chartboost/sdk/c;->a(Lcom/chartboost/sdk/Model/a;Z)V

    .line 161
    :cond_0
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->a:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_2

    .line 162
    const-string v0, "interstitial"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    :cond_1
    :goto_0
    return-void

    .line 163
    :cond_2
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_3

    .line 164
    const-string v0, "more-apps"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 165
    :cond_3
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_1

    .line 166
    const-string v0, "rewarded-video"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public c(Lcom/chartboost/sdk/Model/a;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 236
    iput-boolean v4, p1, Lcom/chartboost/sdk/Model/a;->n:Z

    .line 237
    iget-object v0, p0, Lcom/chartboost/sdk/a$3;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->d(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 244
    :cond_0
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "/api/video-complete"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    const-string v1, "location"

    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 246
    const-string v1, "reward"

    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "reward"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 247
    const-string v1, "currency-name"

    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "currency-name"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 248
    const-string v1, "ad_id"

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 249
    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 250
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/av;->j()V

    .line 251
    return-void
.end method

.method public d(Lcom/chartboost/sdk/Model/a;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 255
    iput-boolean v4, p1, Lcom/chartboost/sdk/Model/a;->o:Z

    .line 257
    new-instance v0, Lcom/chartboost/sdk/impl/av;

    const-string v1, "/reward/show"

    const/4 v2, 0x0

    const-string v3, "main"

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/av;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    const-string v1, "cached"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 259
    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 260
    const-string v1, "ad_id"

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/av;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 261
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/av;->j()V

    .line 262
    const-string v0, "rewarded-video"

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->m()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->n()Lcom/chartboost/sdk/b;

    move-result-object v0

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/b;->e(Ljava/lang/String;)V

    .line 265
    return-void
.end method
