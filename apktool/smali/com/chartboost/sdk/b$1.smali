.class Lcom/chartboost/sdk/b$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/b;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/chartboost/sdk/Model/a;

.field final synthetic c:Lcom/chartboost/sdk/b;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/b;Ljava/lang/String;Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 70
    iput-object p1, p0, Lcom/chartboost/sdk/b$1;->c:Lcom/chartboost/sdk/b;

    iput-object p2, p0, Lcom/chartboost/sdk/b$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/chartboost/sdk/b$1;->b:Lcom/chartboost/sdk/Model/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 72
    iget-object v0, p0, Lcom/chartboost/sdk/b$1;->c:Lcom/chartboost/sdk/b;

    iget-object v1, p0, Lcom/chartboost/sdk/b$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/b;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/chartboost/sdk/b$1;->c:Lcom/chartboost/sdk/b;

    iget-object v1, p0, Lcom/chartboost/sdk/b$1;->c:Lcom/chartboost/sdk/b;

    iget-object v2, p0, Lcom/chartboost/sdk/b$1;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/b;->d(Ljava/lang/String;)Lcom/chartboost/sdk/Model/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/b;->f(Lcom/chartboost/sdk/Model/a;)V

    .line 77
    :goto_0
    return-void

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/b$1;->c:Lcom/chartboost/sdk/b;

    iget-object v1, p0, Lcom/chartboost/sdk/b$1;->b:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/b;->c(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0
.end method
