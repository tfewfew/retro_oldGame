.class Lcom/chartboost/sdk/impl/ba$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ba$1;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/chartboost/sdk/impl/ba$1;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ba$1;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 106
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$1$1;->b:Lcom/chartboost/sdk/impl/ba$1;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/ba$1$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 108
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$1$1;->b:Lcom/chartboost/sdk/impl/ba$1;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ba$1;->c:Lcom/chartboost/sdk/impl/ba;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$1$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$1$1;->b:Lcom/chartboost/sdk/impl/ba$1;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ba$1;->b:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/ba;Ljava/lang/String;Landroid/content/Context;)V

    .line 109
    return-void
.end method
