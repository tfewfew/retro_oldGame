.class public interface abstract Lcom/chartboost/sdk/impl/eo;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/chartboost/sdk/impl/eo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    new-instance v0, Lcom/chartboost/sdk/impl/eo$1;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/eo$1;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/eo;->a:Lcom/chartboost/sdk/impl/eo;

    return-void
.end method


# virtual methods
.method public abstract a(Lcom/chartboost/sdk/impl/ev;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
