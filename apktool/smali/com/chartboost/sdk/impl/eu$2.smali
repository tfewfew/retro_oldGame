.class Lcom/chartboost/sdk/impl/eu$2;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/eu;->a(IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:J

.field final synthetic c:Lcom/chartboost/sdk/impl/eu;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/sdk/impl/eu;Ljava/lang/String;[Ljava/lang/Object;IJ)V
    .locals 1

    .prologue
    .line 341
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$2;->c:Lcom/chartboost/sdk/impl/eu;

    iput p4, p0, Lcom/chartboost/sdk/impl/eu$2;->a:I

    iput-wide p5, p0, Lcom/chartboost/sdk/impl/eu$2;->b:J

    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    .prologue
    .line 344
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$2;->c:Lcom/chartboost/sdk/impl/eu;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/eu;->h:Lcom/chartboost/sdk/impl/ei;

    iget v1, p0, Lcom/chartboost/sdk/impl/eu$2;->a:I

    iget-wide v2, p0, Lcom/chartboost/sdk/impl/eu$2;->b:J

    invoke-interface {v0, v1, v2, v3}, Lcom/chartboost/sdk/impl/ei;->a(IJ)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 347
    :goto_0
    return-void

    .line 345
    :catch_0
    move-exception v0

    goto :goto_0
.end method
