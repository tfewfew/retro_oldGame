.class Lcom/chartboost/sdk/impl/ac$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ac;->c()Lcom/chartboost/sdk/b$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ac;

.field private b:Lcom/chartboost/sdk/CBPreferences;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ac;)V
    .locals 1

    .prologue
    .line 118
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ac$3;->a:Lcom/chartboost/sdk/impl/ac;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ac$3;->b:Lcom/chartboost/sdk/CBPreferences;

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 127
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    .prologue
    .line 159
    return-void
.end method

.method public b(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 135
    return-void
.end method

.method public c(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 143
    return-void
.end method

.method public d(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 151
    return-void
.end method

.method public e(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 165
    return-void
.end method

.method public f(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 173
    const/4 v0, 0x1

    return v0
.end method

.method public g(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 185
    const/4 v0, 0x0

    return v0
.end method

.method public h(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 180
    const/4 v0, 0x1

    return v0
.end method

.method public i(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ac$3;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 191
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ac$3;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldRequestInterstitialsInFirstSession()Z

    move-result v0

    .line 192
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method
