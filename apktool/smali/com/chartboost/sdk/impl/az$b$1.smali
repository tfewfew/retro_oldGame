.class Lcom/chartboost/sdk/impl/az$b$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/az$b;->a(ZLcom/chartboost/sdk/Model/CBError;Lorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/impl/ay;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lorg/json/JSONObject;

.field final synthetic c:Lcom/chartboost/sdk/impl/i;

.field final synthetic d:Lcom/chartboost/sdk/Model/CBError;

.field final synthetic e:Lcom/chartboost/sdk/impl/az$b;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/az$b;ZLorg/json/JSONObject;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;)V
    .locals 0

    .prologue
    .line 268
    iput-object p1, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iput-boolean p2, p0, Lcom/chartboost/sdk/impl/az$b$1;->a:Z

    iput-object p3, p0, Lcom/chartboost/sdk/impl/az$b$1;->b:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/chartboost/sdk/impl/az$b$1;->c:Lcom/chartboost/sdk/impl/i;

    iput-object p5, p0, Lcom/chartboost/sdk/impl/az$b$1;->d:Lcom/chartboost/sdk/Model/CBError;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v3, 0x0

    .line 270
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az$b;->a(Lcom/chartboost/sdk/impl/az$b;)Lcom/chartboost/sdk/impl/ay;

    move-result-object v1

    .line 271
    iget-object v0, v1, Lcom/chartboost/sdk/impl/ay;->a:Ljava/lang/String;

    const-string v2, "/api/track"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 272
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->a:Z

    if-eqz v0, :cond_3

    .line 273
    iget-object v0, v1, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->b:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 274
    iget-object v0, v1, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/az$b$1;->b:Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    iget-object v3, p0, Lcom/chartboost/sdk/impl/az$b$1;->c:Lcom/chartboost/sdk/impl/i;

    invoke-interface {v0, v2, v1, v3}, Lcom/chartboost/sdk/impl/ay$c;->a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;)V

    .line 276
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->c(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/Libraries/g;

    move-result-object v2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->b(Lcom/chartboost/sdk/impl/az;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v2, v0}, Lcom/chartboost/sdk/Libraries/g;->c(Ljava/io/File;)V

    .line 277
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->b(Lcom/chartboost/sdk/impl/az;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/az$b$1;->c:Lcom/chartboost/sdk/impl/i;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/az$b$1;->d:Lcom/chartboost/sdk/Model/CBError;

    iget-boolean v4, p0, Lcom/chartboost/sdk/impl/az$b$1;->a:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    .line 297
    :cond_2
    :goto_1
    return-void

    .line 279
    :cond_3
    iput-boolean v3, v1, Lcom/chartboost/sdk/impl/ay;->k:Z

    .line 280
    iget-object v0, v1, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    if-eqz v0, :cond_1

    .line 281
    iget-object v0, v1, Lcom/chartboost/sdk/impl/ay;->i:Lcom/chartboost/sdk/impl/ay$c;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/az$b$1;->d:Lcom/chartboost/sdk/Model/CBError;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/az$b$1;->c:Lcom/chartboost/sdk/impl/i;

    invoke-interface {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/ay$c;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V

    goto :goto_0

    .line 286
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->d(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/Tracking/a;

    move-result-object v0

    if-nez v0, :cond_5

    .line 287
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Tracking/a;)Lcom/chartboost/sdk/Tracking/a;

    .line 288
    :cond_5
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->a:Z

    if-eqz v0, :cond_6

    .line 289
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->d(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/Tracking/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Tracking/a;->m()Lcom/chartboost/sdk/Libraries/g;

    move-result-object v2

    .line 290
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->e(Lcom/chartboost/sdk/impl/az;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v2, v0}, Lcom/chartboost/sdk/Libraries/g;->c(Ljava/io/File;)V

    .line 291
    const-string v0, "CBRequestManager"

    const-string v2, "### Removing track events sent to server..."

    invoke-static {v0, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 293
    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->e(Lcom/chartboost/sdk/impl/az;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/az;->e(Lcom/chartboost/sdk/impl/az;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 295
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$b$1;->e:Lcom/chartboost/sdk/impl/az$b;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/az$b;->a:Lcom/chartboost/sdk/impl/az;

    invoke-static {v0, v3}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az;Z)Z

    goto :goto_1
.end method
