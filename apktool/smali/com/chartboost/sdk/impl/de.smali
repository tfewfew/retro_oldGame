.class public final Lcom/chartboost/sdk/impl/de;
.super Lcom/chartboost/sdk/impl/cu;
.source "SourceFile"


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/dd;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/dd;)V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/cu;-><init>(Ljava/net/HttpURLConnection;)V

    .line 34
    iput-object p1, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    .line 35
    return-void
.end method

.method public constructor <init>(Ljava/net/URL;Lcom/chartboost/sdk/impl/ch;)V
    .locals 1

    .prologue
    .line 29
    new-instance v0, Lcom/chartboost/sdk/impl/dd;

    invoke-direct {v0, p1, p2}, Lcom/chartboost/sdk/impl/dd;-><init>(Ljava/net/URL;Lcom/chartboost/sdk/impl/ch;)V

    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/de;-><init>(Lcom/chartboost/sdk/impl/dd;)V

    .line 30
    return-void
.end method


# virtual methods
.method protected a()Lcom/chartboost/sdk/impl/cf;
    .locals 2

    .prologue
    .line 38
    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->c:Lcom/chartboost/sdk/impl/da;

    if-nez v0, :cond_0

    .line 39
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Connection has not yet been established"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->c:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->f()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->c:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->h()Lcom/chartboost/sdk/impl/di;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/di;->f()Lcom/chartboost/sdk/impl/cf;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->d:Lcom/chartboost/sdk/impl/cf;

    goto :goto_0
.end method

.method public bridge synthetic addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/impl/cu;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic connect()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->connect()V

    return-void
.end method

.method public bridge synthetic disconnect()V
    .locals 0

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->disconnect()V

    return-void
.end method

.method public bridge synthetic getAllowUserInteraction()Z
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getAllowUserInteraction()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic getCipherSuite()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getCipherSuite()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getConnectTimeout()I
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getConnectTimeout()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getContent()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getContent()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getContent([Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->getContent([Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getContentEncoding()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getContentLength()I
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getContentLength()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getContentType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getContentType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getDate()J
    .locals 2

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getDate()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getDefaultUseCaches()Z
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getDefaultUseCaches()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic getDoInput()Z
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getDoInput()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic getDoOutput()Z
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getDoOutput()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic getErrorStream()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getExpiration()J
    .locals 2

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getExpiration()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getHeaderField(I)Ljava/lang/String;
    .locals 1
    .param p1, "x0"    # I

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->getHeaderField(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "x0"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getHeaderFieldDate(Ljava/lang/String;J)J
    .locals 2
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # J

    .prologue
    .line 25
    invoke-super {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/cu;->getHeaderFieldDate(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getHeaderFieldInt(Ljava/lang/String;I)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # I

    .prologue
    .line 25
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/impl/cu;->getHeaderFieldInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public bridge synthetic getHeaderFieldKey(I)Ljava/lang/String;
    .locals 1
    .param p1, "x0"    # I

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->getHeaderFieldKey(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getHeaderFields()Ljava/util/Map;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->h()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getIfModifiedSince()J
    .locals 2

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getIfModifiedSince()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getInstanceFollowRedirects()Z
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getInstanceFollowRedirects()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic getLastModified()J
    .locals 2

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getLastModified()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getLocalCertificates()[Ljava/security/cert/Certificate;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getLocalCertificates()[Ljava/security/cert/Certificate;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getLocalPrincipal()Ljava/security/Principal;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getLocalPrincipal()Ljava/security/Principal;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getOutputStream()Ljava/io/OutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPeerPrincipal()Ljava/security/Principal;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLPeerUnverifiedException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getPeerPrincipal()Ljava/security/Principal;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPermission()Ljava/security/Permission;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getPermission()Ljava/security/Permission;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getReadTimeout()I
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getReadTimeout()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getRequestMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getRequestProperties()Ljava/util/Map;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getRequestProperties()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getRequestProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "x0"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getResponseCode()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getResponseCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getResponseMessage()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getResponseMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ch;->g()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getServerCertificates()[Ljava/security/cert/Certificate;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLPeerUnverifiedException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getServerCertificates()[Ljava/security/cert/Certificate;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getURL()Ljava/net/URL;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getUseCaches()Z
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->getUseCaches()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic setAllowUserInteraction(Z)V
    .locals 0
    .param p1, "x0"    # Z

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setAllowUserInteraction(Z)V

    return-void
.end method

.method public bridge synthetic setChunkedStreamingMode(I)V
    .locals 0
    .param p1, "x0"    # I

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setChunkedStreamingMode(I)V

    return-void
.end method

.method public bridge synthetic setConnectTimeout(I)V
    .locals 0
    .param p1, "x0"    # I

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setConnectTimeout(I)V

    return-void
.end method

.method public bridge synthetic setDefaultUseCaches(Z)V
    .locals 0
    .param p1, "x0"    # Z

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setDefaultUseCaches(Z)V

    return-void
.end method

.method public bridge synthetic setDoInput(Z)V
    .locals 0
    .param p1, "x0"    # Z

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setDoInput(Z)V

    return-void
.end method

.method public bridge synthetic setDoOutput(Z)V
    .locals 0
    .param p1, "x0"    # Z

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setDoOutput(Z)V

    return-void
.end method

.method public bridge synthetic setFixedLengthStreamingMode(I)V
    .locals 0
    .param p1, "x0"    # I

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setFixedLengthStreamingMode(I)V

    return-void
.end method

.method public setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    .locals 1
    .param p1, "hostnameVerifier"    # Ljavax/net/ssl/HostnameVerifier;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/ch;->a(Ljavax/net/ssl/HostnameVerifier;)Lcom/chartboost/sdk/impl/ch;

    .line 52
    return-void
.end method

.method public bridge synthetic setIfModifiedSince(J)V
    .locals 1
    .param p1, "x0"    # J

    .prologue
    .line 25
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/impl/cu;->setIfModifiedSince(J)V

    return-void
.end method

.method public bridge synthetic setInstanceFollowRedirects(Z)V
    .locals 0
    .param p1, "x0"    # Z

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setInstanceFollowRedirects(Z)V

    return-void
.end method

.method public bridge synthetic setReadTimeout(I)V
    .locals 0
    .param p1, "x0"    # I

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setReadTimeout(I)V

    return-void
.end method

.method public bridge synthetic setRequestMethod(Ljava/lang/String;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/ProtocolException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setRequestMethod(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/impl/cu;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    .locals 1
    .param p1, "sslSocketFactory"    # Ljavax/net/ssl/SSLSocketFactory;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/chartboost/sdk/impl/de;->a:Lcom/chartboost/sdk/impl/dd;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/dd;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/ch;->a(Ljavax/net/ssl/SSLSocketFactory;)Lcom/chartboost/sdk/impl/ch;

    .line 60
    return-void
.end method

.method public bridge synthetic setUseCaches(Z)V
    .locals 0
    .param p1, "x0"    # Z

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/cu;->setUseCaches(Z)V

    return-void
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic usingProxy()Z
    .locals 1

    .prologue
    .line 25
    invoke-super {p0}, Lcom/chartboost/sdk/impl/cu;->usingProxy()Z

    move-result v0

    return v0
.end method
