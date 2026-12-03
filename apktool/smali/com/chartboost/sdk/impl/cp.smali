.class public interface abstract Lcom/chartboost/sdk/impl/cp;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/chartboost/sdk/impl/cp;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 26
    new-instance v0, Lcom/chartboost/sdk/impl/cp$1;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cp$1;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/cp;->a:Lcom/chartboost/sdk/impl/cp;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;)[Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/UnknownHostException;
        }
    .end annotation
.end method
