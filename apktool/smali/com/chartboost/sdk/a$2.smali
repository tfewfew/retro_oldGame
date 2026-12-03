.class Lcom/chartboost/sdk/a$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/Chartboost$CBAgeGateConfirmation;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/a;->b(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Model/a;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/chartboost/sdk/a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 88
    iput-object p1, p0, Lcom/chartboost/sdk/a$2;->c:Lcom/chartboost/sdk/a;

    iput-object p2, p0, Lcom/chartboost/sdk/a$2;->a:Lcom/chartboost/sdk/Model/a;

    iput-object p3, p0, Lcom/chartboost/sdk/a$2;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .locals 2
    .param p1, "confirm"    # Z

    .prologue
    .line 93
    new-instance v0, Lcom/chartboost/sdk/a$2$1;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/a$2$1;-><init>(Lcom/chartboost/sdk/a$2;Z)V

    .line 101
    iget-object v1, p0, Lcom/chartboost/sdk/a$2;->c:Lcom/chartboost/sdk/a;

    invoke-static {v1}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    .line 103
    return-void
.end method
