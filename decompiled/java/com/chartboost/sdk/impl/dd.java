package com.chartboost.sdk.impl;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpRetryException;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.ProtocolException;
import java.net.Proxy;
import java.net.SocketPermission;
import java.net.URL;
import java.security.Permission;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class dd extends HttpURLConnection {
    final ch a;
    protected IOException b;
    protected da c;
    cf d;
    private cw.a e;
    private long f;
    private int g;
    private cl h;

    enum a {
        NONE,
        SAME_CONNECTION,
        DIFFERENT_CONNECTION
    }

    public dd(URL url, ch chVar) {
        super(url);
        this.e = new cw.a();
        this.f = -1L;
        this.a = chVar;
    }

    @Override // java.net.URLConnection
    public final void connect() throws IOException {
        a();
        while (!a(false)) {
        }
    }

    @Override // java.net.HttpURLConnection
    public final void disconnect() {
        if (this.c != null) {
            this.c.n();
        }
    }

    @Override // java.net.HttpURLConnection
    public final InputStream getErrorStream() {
        try {
            da daVarB = b();
            if (!daVarB.o() || daVarB.h().c() < 400) {
                return null;
            }
            return daVarB.j();
        } catch (IOException e) {
            return null;
        }
    }

    @Override // java.net.HttpURLConnection, java.net.URLConnection
    public final String getHeaderField(int position) {
        try {
            return b().h().g().b(position);
        } catch (IOException e) {
            return null;
        }
    }

    @Override // java.net.URLConnection
    public final String getHeaderField(String fieldName) {
        try {
            di diVarH = b().h();
            return fieldName == null ? diVarH.b() : diVarH.g().a(fieldName);
        } catch (IOException e) {
            return null;
        }
    }

    @Override // java.net.HttpURLConnection, java.net.URLConnection
    public final String getHeaderFieldKey(int position) {
        try {
            return b().h().g().a(position);
        } catch (IOException e) {
            return null;
        }
    }

    @Override // java.net.URLConnection
    public final Map<String, List<String>> getHeaderFields() {
        try {
            di diVarH = b().h();
            return df.a(diVarH.g(), diVarH.b());
        } catch (IOException e) {
            return Collections.emptyMap();
        }
    }

    @Override // java.net.URLConnection
    public final Map<String, List<String>> getRequestProperties() {
        if (this.connected) {
            throw new IllegalStateException("Cannot access request header fields after connection is set");
        }
        return df.a(this.e.a(), (String) null);
    }

    @Override // java.net.URLConnection
    public final InputStream getInputStream() throws IOException {
        if (!this.doInput) {
            throw new ProtocolException("This protocol does not support input");
        }
        da daVarB = b();
        if (getResponseCode() >= 400) {
            throw new FileNotFoundException(this.url.toString());
        }
        InputStream inputStreamJ = daVarB.j();
        if (inputStreamJ == null) {
            throw new ProtocolException("No response body exists; responseCode=" + getResponseCode());
        }
        return inputStreamJ;
    }

    @Override // java.net.URLConnection
    public final OutputStream getOutputStream() throws IOException {
        connect();
        dq dqVarE = this.c.e();
        if (dqVarE == null) {
            throw new ProtocolException("method does not support a request body: " + this.method);
        }
        if (this.c.f()) {
            throw new ProtocolException("cannot write request body after response has been read");
        }
        return dqVarE.d();
    }

    @Override // java.net.HttpURLConnection, java.net.URLConnection
    public final Permission getPermission() throws IOException {
        String host = getURL().getHost();
        int iA = cs.a(getURL());
        if (usingProxy()) {
            InetSocketAddress inetSocketAddress = (InetSocketAddress) this.a.c().address();
            host = inetSocketAddress.getHostName();
            iA = inetSocketAddress.getPort();
        }
        return new SocketPermission(host + ":" + iA, "connect, resolve");
    }

    @Override // java.net.URLConnection
    public final String getRequestProperty(String field) {
        if (field == null) {
            return null;
        }
        return this.e.c(field);
    }

    @Override // java.net.URLConnection
    public void setConnectTimeout(int timeoutMillis) {
        this.a.a(timeoutMillis, TimeUnit.MILLISECONDS);
    }

    @Override // java.net.URLConnection
    public int getConnectTimeout() {
        return this.a.a();
    }

    @Override // java.net.URLConnection
    public void setReadTimeout(int timeoutMillis) {
        this.a.b(timeoutMillis, TimeUnit.MILLISECONDS);
    }

    @Override // java.net.URLConnection
    public int getReadTimeout() {
        return this.a.b();
    }

    private void a() throws IOException {
        if (this.b != null) {
            throw this.b;
        }
        if (this.c == null) {
            this.connected = true;
            try {
                if (this.doOutput) {
                    if (this.method.equals("GET")) {
                        this.method = "POST";
                    } else if (!db.a(this.method)) {
                        throw new ProtocolException(this.method + " does not support writing");
                    }
                }
                this.c = a(this.method, null, null);
            } catch (IOException e) {
                this.b = e;
                throw e;
            }
        }
    }

    private da a(String str, cd cdVar, dk dkVar) {
        boolean z;
        dg.b bVarA = new dg.b().a(getURL()).a(str, (dg.a) null);
        cw cwVarA = this.e.a();
        for (int i = 0; i < cwVarA.a(); i++) {
            bVarA.b(cwVarA.a(i), cwVarA.b(i));
        }
        if (!db.a(str)) {
            z = false;
        } else if (this.f != -1) {
            bVarA.a("Content-Length", Long.toString(this.f));
            z = false;
        } else if (this.chunkLength > 0) {
            bVarA.a("Transfer-Encoding", "chunked");
            z = false;
        } else {
            z = true;
        }
        dg dgVarA = bVarA.a();
        ch chVarA = this.a;
        if (chVarA.f() != null && !getUseCaches()) {
            chVarA = this.a.clone().a((ci) null);
        }
        return new da(chVarA, dgVarA, z, cdVar, null, dkVar);
    }

    private da b() throws IOException {
        a();
        if (this.c.f()) {
            return this.c;
        }
        while (true) {
            if (a(true)) {
                a aVarC = c();
                if (aVarC == a.NONE) {
                    this.c.m();
                    return this.c;
                }
                String str = this.method;
                ed edVarD = this.c.d();
                int iC = this.c.h().c();
                if (iC == 300 || iC == 301 || iC == 302 || iC == 303) {
                    str = "GET";
                    this.e.b("Content-Length");
                    edVarD = null;
                }
                if (edVarD != null && !(edVarD instanceof dk)) {
                    throw new HttpRetryException("Cannot retry streamed HTTP body", iC);
                }
                if (aVarC == a.DIFFERENT_CONNECTION) {
                    this.c.m();
                }
                this.c = a(str, this.c.n(), (dk) edVarD);
            }
        }
    }

    private boolean a(boolean z) throws IOException {
        try {
            this.c.a();
            this.h = this.c.l();
            this.d = this.c.k() != null ? this.c.k().i() : null;
            if (z) {
                this.c.q();
            }
            return true;
        } catch (IOException e) {
            da daVarA = this.c.a(e);
            if (daVarA != null) {
                this.c = daVarA;
                return false;
            }
            this.b = e;
            throw e;
        }
    }

    private a c() throws IOException {
        cd cdVarK = this.c.k();
        Proxy proxyB = cdVarK != null ? cdVarK.b().b() : this.a.c();
        int responseCode = getResponseCode();
        switch (responseCode) {
            case 300:
            case 301:
            case 302:
            case 303:
            case 307:
                if (!getInstanceFollowRedirects()) {
                    return a.NONE;
                }
                int i = this.g + 1;
                this.g = i;
                if (i > 20) {
                    throw new ProtocolException("Too many redirects: " + this.g);
                }
                if (responseCode == 307 && !this.method.equals("GET") && !this.method.equals("HEAD")) {
                    return a.NONE;
                }
                String headerField = getHeaderField("Location");
                if (headerField == null) {
                    return a.NONE;
                }
                URL url = this.url;
                this.url = new URL(url, headerField);
                if (!this.url.getProtocol().equals("https") && !this.url.getProtocol().equals("http")) {
                    return a.NONE;
                }
                boolean zEquals = url.getProtocol().equals(this.url.getProtocol());
                if (!zEquals && !this.a.k()) {
                    return a.NONE;
                }
                boolean zEquals2 = url.getHost().equals(this.url.getHost());
                boolean z = cs.a(url) == cs.a(this.url);
                if (zEquals2 && z && zEquals) {
                    return a.SAME_CONNECTION;
                }
                return a.DIFFERENT_CONNECTION;
            case 401:
                break;
            case 407:
                if (proxyB.type() != Proxy.Type.HTTP) {
                    throw new ProtocolException("Received HTTP_PROXY_AUTH (407) code while not using proxy");
                }
                break;
            default:
                return a.NONE;
        }
        dg dgVarA = cx.a(this.a.i(), this.c.h(), proxyB);
        if (dgVarA == null) {
            return a.NONE;
        }
        this.e = dgVarA.g().b();
        return a.SAME_CONNECTION;
    }

    @Override // java.net.HttpURLConnection
    public final boolean usingProxy() {
        Proxy proxyB = this.h != null ? this.h.b() : this.a.c();
        return (proxyB == null || proxyB.type() == Proxy.Type.DIRECT) ? false : true;
    }

    @Override // java.net.HttpURLConnection
    public String getResponseMessage() throws IOException {
        return b().h().d();
    }

    @Override // java.net.HttpURLConnection
    public final int getResponseCode() throws IOException {
        return b().h().c();
    }

    @Override // java.net.URLConnection
    public final void setRequestProperty(String field, String newValue) {
        if (this.connected) {
            throw new IllegalStateException("Cannot set request property after connection is made");
        }
        if (field == null) {
            throw new NullPointerException("field == null");
        }
        if (newValue == null) {
            cr.a().a("Ignoring header " + field + " because its value was null.");
        } else if ("X-Android-Transports".equals(field) || "X-Android-Protocols".equals(field)) {
            a(newValue, false);
        } else {
            this.e.b(field, newValue);
        }
    }

    @Override // java.net.URLConnection
    public void setIfModifiedSince(long newValue) {
        super.setIfModifiedSince(newValue);
        if (this.ifModifiedSince != 0) {
            this.e.b("If-Modified-Since", cz.a(new Date(this.ifModifiedSince)));
        } else {
            this.e.b("If-Modified-Since");
        }
    }

    @Override // java.net.URLConnection
    public final void addRequestProperty(String field, String value) {
        if (this.connected) {
            throw new IllegalStateException("Cannot add request property after connection is made");
        }
        if (field == null) {
            throw new NullPointerException("field == null");
        }
        if (value == null) {
            cr.a().a("Ignoring header " + field + " because its value was null.");
        } else if ("X-Android-Transports".equals(field) || "X-Android-Protocols".equals(field)) {
            a(value, true);
        } else {
            this.e.a(field, value);
        }
    }

    private void a(String str, boolean z) {
        ArrayList arrayList = new ArrayList();
        if (z) {
            arrayList.addAll(this.a.m());
        }
        for (String str2 : str.split(",", -1)) {
            try {
                arrayList.add(cs.a(ds.a(str2)));
            } catch (IOException e) {
                throw new IllegalStateException(e);
            }
        }
        this.a.a(arrayList);
    }

    @Override // java.net.HttpURLConnection
    public void setRequestMethod(String method) throws ProtocolException {
        if (!db.a.contains(method)) {
            throw new ProtocolException("Expected one of " + db.a + " but was " + method);
        }
        this.method = method;
    }

    @Override // java.net.HttpURLConnection
    public void setFixedLengthStreamingMode(int contentLength) {
        a(contentLength);
    }

    public void a(long j) {
        if (((HttpURLConnection) this).connected) {
            throw new IllegalStateException("Already connected");
        }
        if (this.chunkLength > 0) {
            throw new IllegalStateException("Already in chunked mode");
        }
        if (j < 0) {
            throw new IllegalArgumentException("contentLength < 0");
        }
        this.f = j;
        ((HttpURLConnection) this).fixedContentLength = (int) Math.min(j, 2147483647L);
    }
}
