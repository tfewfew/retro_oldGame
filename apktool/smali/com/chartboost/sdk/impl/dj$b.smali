.class final Lcom/chartboost/sdk/impl/dj$b;
.super Lcom/chartboost/sdk/impl/cu;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/dj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/dj$a;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/dj$a;)V
    .locals 0

    .prologue
    .line 502
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/cu;-><init>(Ljava/net/HttpURLConnection;)V

    .line 503
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dj$b;->a:Lcom/chartboost/sdk/impl/dj$a;

    .line 504
    return-void
.end method


# virtual methods
.method protected a()Lcom/chartboost/sdk/impl/cf;
    .locals 1

    .prologue
    .line 507
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dj$b;->a:Lcom/chartboost/sdk/impl/dj$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dj$a;->a(Lcom/chartboost/sdk/impl/dj$a;)Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->f()Lcom/chartboost/sdk/impl/cf;

    move-result-object v0

    return-object v0
.end method

.method public getHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    .prologue
    .line 515
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->e()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public getSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    .prologue
    .line 523
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->e()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    .locals 1
    .param p1, "hostnameVerifier"    # Ljavax/net/ssl/HostnameVerifier;

    .prologue
    .line 511
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->b()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    .locals 1
    .param p1, "socketFactory"    # Ljavax/net/ssl/SSLSocketFactory;

    .prologue
    .line 519
    invoke-static {}, Lcom/chartboost/sdk/impl/dj;->b()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method
