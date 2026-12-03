.class Lcom/chartboost/sdk/impl/ae$a$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ae$a;->c(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ae$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ae$a;)V
    .locals 0

    .prologue
    .line 321
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ae$a$3;->a:Lcom/chartboost/sdk/impl/ae$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 323
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$3;->a:Lcom/chartboost/sdk/impl/ae$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae$a;->a(Lcom/chartboost/sdk/impl/ae$a;)Lcom/chartboost/sdk/impl/aj;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/aj;->a(Z)V

    .line 324
    return-void
.end method
