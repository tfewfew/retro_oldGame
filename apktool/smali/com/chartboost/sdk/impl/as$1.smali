.class Lcom/chartboost/sdk/impl/as$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/as;->c()Lcom/chartboost/sdk/b$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/as;

.field private b:Lcom/chartboost/sdk/CBPreferences;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/as;)V
    .locals 1

    .prologue
    .line 122
    iput-object p1, p0, Lcom/chartboost/sdk/impl/as$1;->a:Lcom/chartboost/sdk/impl/as;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 127
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->didClickMoreApps()V

    .line 129
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 1

    .prologue
    .line 151
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/chartboost/sdk/ChartboostDelegate;->didFailToLoadMoreApps(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    .line 153
    :cond_0
    return-void
.end method

.method public b(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 133
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->didCloseMoreApps()V

    .line 135
    :cond_0
    return-void
.end method

.method public c(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 139
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->didDismissMoreApps()V

    .line 141
    :cond_0
    return-void
.end method

.method public d(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 145
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->didCacheMoreApps()V

    .line 147
    :cond_0
    return-void
.end method

.method public e(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    .prologue
    .line 157
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->didShowMoreApps()V

    .line 159
    :cond_0
    return-void
.end method

.method public f(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 163
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldDisplayMoreApps()Z

    move-result v0

    .line 165
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public g(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 177
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 178
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldDisplayLoadingViewForMoreApps()Z

    move-result v0

    .line 179
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public h(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 170
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 171
    iget-object v0, p0, Lcom/chartboost/sdk/impl/as$1;->b:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldRequestMoreApps()Z

    move-result v0

    .line 172
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public i(Lcom/chartboost/sdk/Model/a;)Z
    .locals 1

    .prologue
    .line 184
    const/4 v0, 0x1

    return v0
.end method
