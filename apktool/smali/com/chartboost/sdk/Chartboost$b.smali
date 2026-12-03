.class Lcom/chartboost/sdk/Chartboost$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Chartboost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Chartboost;

.field private b:I

.field private c:I

.field private d:I


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/Chartboost;)V
    .locals 3

    .prologue
    const/4 v1, -0x1

    .line 1008
    iput-object p1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1009
    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost$b;->a()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v2

    .line 1010
    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBImpressionActivity;

    move-result-object v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    iput v0, p0, Lcom/chartboost/sdk/Chartboost$b;->b:I

    .line 1011
    iget-object v0, p1, Lcom/chartboost/sdk/Chartboost;->a:Lcom/chartboost/sdk/Libraries/l;

    if-nez v0, :cond_1

    move v0, v1

    :goto_1
    iput v0, p0, Lcom/chartboost/sdk/Chartboost$b;->c:I

    .line 1012
    if-nez v2, :cond_2

    :goto_2
    iput v1, p0, Lcom/chartboost/sdk/Chartboost$b;->d:I

    .line 1013
    return-void

    .line 1010
    :cond_0
    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBImpressionActivity;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    .line 1011
    :cond_1
    iget-object v0, p1, Lcom/chartboost/sdk/Chartboost;->a:Lcom/chartboost/sdk/Libraries/l;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/l;->hashCode()I

    move-result v0

    goto :goto_1

    .line 1012
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_2
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/Chartboost$1;)V
    .locals 0

    .prologue
    .line 1001
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/Chartboost$b;-><init>(Lcom/chartboost/sdk/Chartboost;)V

    return-void
.end method

.method private a()Lcom/chartboost/sdk/ChartboostDelegate;
    .locals 1

    .prologue
    .line 1005
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1016
    invoke-direct {p0}, Lcom/chartboost/sdk/Chartboost$b;->a()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    .line 1017
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1018
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->clearCache()V

    .line 1019
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    iget-object v1, v1, Lcom/chartboost/sdk/Chartboost;->a:Lcom/chartboost/sdk/Libraries/l;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    iget-object v1, v1, Lcom/chartboost/sdk/Chartboost;->a:Lcom/chartboost/sdk/Libraries/l;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/l;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/chartboost/sdk/Chartboost$b;->c:I

    if-ne v1, v2, :cond_1

    .line 1020
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    iput-object v3, v1, Lcom/chartboost/sdk/Chartboost;->a:Lcom/chartboost/sdk/Libraries/l;

    .line 1021
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-static {v1}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBImpressionActivity;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-static {v1}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBImpressionActivity;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/chartboost/sdk/Chartboost$b;->b:I

    if-ne v1, v2, :cond_2

    .line 1022
    iget-object v1, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-static {v1, v3}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Chartboost;Lcom/chartboost/sdk/CBImpressionActivity;)Lcom/chartboost/sdk/CBImpressionActivity;

    .line 1023
    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget v1, p0, Lcom/chartboost/sdk/Chartboost$b;->d:I

    if-ne v0, v1, :cond_3

    .line 1024
    iget-object v0, p0, Lcom/chartboost/sdk/Chartboost$b;->a:Lcom/chartboost/sdk/Chartboost;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/CBPreferences;->setDelegate(Lcom/chartboost/sdk/ChartboostDelegate;)V

    .line 1025
    :cond_3
    return-void
.end method
