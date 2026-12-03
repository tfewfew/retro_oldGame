.class final Lcom/chartboost/sdk/impl/er$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/er;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/er;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILcom/chartboost/sdk/impl/eg;)V
    .locals 0

    .prologue
    .line 83
    return-void
.end method

.method public a(ILcom/chartboost/sdk/impl/dr;IZ)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 78
    int-to-long v0, p3

    invoke-interface {p2, v0, v1}, Lcom/chartboost/sdk/impl/dr;->b(J)V

    .line 79
    const/4 v0, 0x1

    return v0
.end method

.method public a(ILjava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 69
    const/4 v0, 0x1

    return v0
.end method

.method public a(ILjava/util/List;Z)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;Z)Z"
        }
    .end annotation

    .prologue
    .line 73
    const/4 v0, 0x1

    return v0
.end method
