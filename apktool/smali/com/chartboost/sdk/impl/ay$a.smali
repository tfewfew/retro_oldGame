.class public Lcom/chartboost/sdk/impl/ay$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ay$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ay$d;

.field private b:Lcom/chartboost/sdk/impl/ay$b;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ay$d;Lcom/chartboost/sdk/impl/ay$b;)V
    .locals 0

    .prologue
    .line 406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 407
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ay$a;->a:Lcom/chartboost/sdk/impl/ay$d;

    .line 408
    iput-object p2, p0, Lcom/chartboost/sdk/impl/ay$a;->b:Lcom/chartboost/sdk/impl/ay$b;

    .line 409
    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;)V
    .locals 1

    .prologue
    .line 411
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay$a;->a:Lcom/chartboost/sdk/impl/ay$d;

    if-eqz v0, :cond_0

    .line 412
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay$a;->a:Lcom/chartboost/sdk/impl/ay$d;

    invoke-virtual {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/ay$d;->a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/impl/i;)V

    .line 413
    :cond_0
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V
    .locals 1

    .prologue
    .line 415
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay$a;->b:Lcom/chartboost/sdk/impl/ay$b;

    if-eqz v0, :cond_0

    .line 416
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay$a;->b:Lcom/chartboost/sdk/impl/ay$b;

    invoke-virtual {v0, p1, p2, p3}, Lcom/chartboost/sdk/impl/ay$b;->a(Lcom/chartboost/sdk/impl/ay;Lcom/chartboost/sdk/Model/CBError;Lcom/chartboost/sdk/impl/i;)V

    .line 417
    :cond_0
    return-void
.end method
