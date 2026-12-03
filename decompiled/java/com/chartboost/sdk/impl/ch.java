package com.chartboost.sdk.impl;

import java.net.CookieHandler;
import java.net.HttpURLConnection;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.ResponseCache;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLStreamHandler;
import java.net.URLStreamHandlerFactory;
import java.security.GeneralSecurityException;
import java.util.List;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: loaded from: classes.dex */
public final class ch implements Cloneable, URLStreamHandlerFactory {
    private Proxy b;
    private List<cj> c;
    private ProxySelector d;
    private CookieHandler e;
    private ci f;
    private SSLSocketFactory g;
    private HostnameVerifier h;
    private cg i;
    private ce j;
    private int l;
    private int m;
    private boolean k = true;
    private final cm a = new cm();

    public void a(long j, TimeUnit timeUnit) {
        if (j < 0) {
            throw new IllegalArgumentException("timeout < 0");
        }
        if (timeUnit == null) {
            throw new IllegalArgumentException("unit == null");
        }
        long millis = timeUnit.toMillis(j);
        if (millis > 2147483647L) {
            throw new IllegalArgumentException("Timeout too large.");
        }
        this.l = (int) millis;
    }

    public int a() {
        return this.l;
    }

    public void b(long j, TimeUnit timeUnit) {
        if (j < 0) {
            throw new IllegalArgumentException("timeout < 0");
        }
        if (timeUnit == null) {
            throw new IllegalArgumentException("unit == null");
        }
        long millis = timeUnit.toMillis(j);
        if (millis > 2147483647L) {
            throw new IllegalArgumentException("Timeout too large.");
        }
        this.m = (int) millis;
    }

    public int b() {
        return this.m;
    }

    public Proxy c() {
        return this.b;
    }

    public ProxySelector d() {
        return this.d;
    }

    public CookieHandler e() {
        return this.e;
    }

    public ch a(ci ciVar) {
        this.f = ciVar;
        return this;
    }

    public ci f() {
        return this.f;
    }

    public ch a(SSLSocketFactory sSLSocketFactory) {
        this.g = sSLSocketFactory;
        return this;
    }

    public SSLSocketFactory g() {
        return this.g;
    }

    public ch a(HostnameVerifier hostnameVerifier) {
        this.h = hostnameVerifier;
        return this;
    }

    public HostnameVerifier h() {
        return this.h;
    }

    public cg i() {
        return this.i;
    }

    public ce j() {
        return this.j;
    }

    public boolean k() {
        return this.k;
    }

    public cm l() {
        return this.a;
    }

    public ch a(List<cj> list) {
        List listA = cs.a(list);
        if (!listA.contains(cj.HTTP_11)) {
            throw new IllegalArgumentException("protocols doesn't contain http/1.1: " + listA);
        }
        if (listA.contains(null)) {
            throw new IllegalArgumentException("protocols must not contain null");
        }
        this.c = cs.a(listA);
        return this;
    }

    public List<cj> m() {
        return this.c;
    }

    public HttpURLConnection a(URL url) {
        return a(url, this.b);
    }

    HttpURLConnection a(URL url, Proxy proxy) {
        String protocol = url.getProtocol();
        ch chVarN = n();
        chVarN.b = proxy;
        if (protocol.equals("http")) {
            return new dd(url, chVarN);
        }
        if (protocol.equals("https")) {
            return new de(url, chVarN);
        }
        throw new IllegalArgumentException("Unexpected protocol: " + protocol);
    }

    ch n() {
        ch chVarClone = clone();
        if (chVarClone.d == null) {
            chVarClone.d = ProxySelector.getDefault();
        }
        if (chVarClone.e == null) {
            chVarClone.e = CookieHandler.getDefault();
        }
        if (chVarClone.f == null) {
            chVarClone.f = a(ResponseCache.getDefault());
        }
        if (chVarClone.g == null) {
            chVarClone.g = p();
        }
        if (chVarClone.h == null) {
            chVarClone.h = ey.a;
        }
        if (chVarClone.i == null) {
            chVarClone.i = cx.a;
        }
        if (chVarClone.j == null) {
            chVarClone.j = ce.a();
        }
        if (chVarClone.c == null) {
            chVarClone.c = cs.f;
        }
        return chVarClone;
    }

    private synchronized SSLSocketFactory p() {
        if (this.g == null) {
            try {
                SSLContext sSLContext = SSLContext.getInstance("TLS");
                sSLContext.init(null, null, null);
                this.g = sSLContext.getSocketFactory();
            } catch (GeneralSecurityException e) {
                throw new AssertionError();
            }
        }
        return this.g;
    }

    /* JADX INFO: renamed from: o, reason: merged with bridge method [inline-methods] */
    public ch clone() {
        try {
            return (ch) super.clone();
        } catch (CloneNotSupportedException e) {
            throw new AssertionError();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private ci a(ResponseCache responseCache) {
        return (responseCache == 0 || (responseCache instanceof ci)) ? (ci) responseCache : new dj(responseCache);
    }

    @Override // java.net.URLStreamHandlerFactory
    public URLStreamHandler createURLStreamHandler(final String protocol) {
        if (protocol.equals("http") || protocol.equals("https")) {
            return new URLStreamHandler() { // from class: com.chartboost.sdk.impl.ch.1
                @Override // java.net.URLStreamHandler
                protected URLConnection openConnection(URL url) {
                    return ch.this.a(url);
                }

                @Override // java.net.URLStreamHandler
                protected URLConnection openConnection(URL url, Proxy proxy) {
                    return ch.this.a(url, proxy);
                }

                @Override // java.net.URLStreamHandler
                protected int getDefaultPort() {
                    if (protocol.equals("http")) {
                        return 80;
                    }
                    if (protocol.equals("https")) {
                        return 443;
                    }
                    throw new AssertionError();
                }
            };
        }
        return null;
    }
}
