.class Lcom/chartboost/sdk/a$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ba$a;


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
    .line 274
    iput-object p1, p0, Lcom/chartboost/sdk/a$4;->a:Lcom/chartboost/sdk/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 278
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-eq v0, v1, :cond_0

    .line 279
    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->e:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 281
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/a$4;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v0

    .line 282
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/c;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 283
    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/c;->a(Z)V

    .line 285
    :cond_1
    if-nez p2, :cond_3

    .line 286
    iget-object v0, p0, Lcom/chartboost/sdk/a$4;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->d(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 287
    iget-object v0, p0, Lcom/chartboost/sdk/a$4;->a:Lcom/chartboost/sdk/a;

    invoke-static {v0}, Lcom/chartboost/sdk/a;->d(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0, p3, p4}, Lcom/chartboost/sdk/ChartboostDelegate;->didFailToRecordClick(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    .line 295
    :cond_2
    :goto_0
    return-void

    .line 289
    :cond_3
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->m:Lcom/chartboost/sdk/impl/av;

    if-eqz v0, :cond_2

    .line 290
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->m:Lcom/chartboost/sdk/impl/av;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/av;->b(Z)V

    .line 291
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->m:Lcom/chartboost/sdk/impl/av;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/av;->a(Z)V

    .line 292
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->m:Lcom/chartboost/sdk/impl/av;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/av;->j()V

    goto :goto_0
.end method
