.class Lcom/chartboost/sdk/impl/ae$a$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ae$a;->g()V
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
    .line 416
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ae$a$4;->a:Lcom/chartboost/sdk/impl/ae$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 418
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ae$a$4;->a:Lcom/chartboost/sdk/impl/ae$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ae$a;->e:Lcom/chartboost/sdk/impl/ae;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ae;->i(Lcom/chartboost/sdk/impl/ae;)V

    .line 419
    return-void
.end method
