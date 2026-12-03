.class public interface abstract Lcom/chartboost/sdk/impl/er;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/chartboost/sdk/impl/er;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 66
    new-instance v0, Lcom/chartboost/sdk/impl/er$1;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/er$1;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/er;->a:Lcom/chartboost/sdk/impl/er;

    return-void
.end method


# virtual methods
.method public abstract a(ILcom/chartboost/sdk/impl/eg;)V
.end method

.method public abstract a(ILcom/chartboost/sdk/impl/dr;IZ)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract a(ILjava/util/List;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract a(ILjava/util/List;Z)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;Z)Z"
        }
    .end annotation
.end method
