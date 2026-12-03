package com.chartboost.sdk.impl;

import java.net.Proxy;
import java.net.UnknownHostException;
import java.util.List;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: loaded from: classes.dex */
public final class cb {
    final Proxy a;
    final String b;
    final int c;
    final SSLSocketFactory d;
    final HostnameVerifier e;
    final cg f;
    final List<cj> g;

    public cb(String str, int i, SSLSocketFactory sSLSocketFactory, HostnameVerifier hostnameVerifier, cg cgVar, Proxy proxy, List<cj> list) throws UnknownHostException {
        if (str == null) {
            throw new NullPointerException("uriHost == null");
        }
        if (i <= 0) {
            throw new IllegalArgumentException("uriPort <= 0: " + i);
        }
        if (cgVar == null) {
            throw new IllegalArgumentException("authenticator == null");
        }
        if (list == null) {
            throw new IllegalArgumentException("protocols == null");
        }
        this.a = proxy;
        this.b = str;
        this.c = i;
        this.d = sSLSocketFactory;
        this.e = hostnameVerifier;
        this.f = cgVar;
        this.g = cs.a(list);
    }

    public String a() {
        return this.b;
    }

    public SSLSocketFactory b() {
        return this.d;
    }

    public Proxy c() {
        return this.a;
    }

    public boolean equals(Object other) {
        if (!(other instanceof cb)) {
            return false;
        }
        cb cbVar = (cb) other;
        return cs.a(this.a, cbVar.a) && this.b.equals(cbVar.b) && this.c == cbVar.c && cs.a(this.d, cbVar.d) && cs.a(this.e, cbVar.e) && cs.a(this.f, cbVar.f) && cs.a(this.g, cbVar.g);
    }

    public int hashCode() {
        return (((((this.f != null ? this.f.hashCode() : 0) + (((this.e != null ? this.e.hashCode() : 0) + (((this.d != null ? this.d.hashCode() : 0) + ((((this.b.hashCode() + 527) * 31) + this.c) * 31)) * 31)) * 31)) * 31) + (this.a != null ? this.a.hashCode() : 0)) * 31) + this.g.hashCode();
    }
}
