package com.chartboost.sdk.impl;

import java.io.IOException;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.SocketAddress;
import java.net.URI;
import java.net.UnknownHostException;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.NoSuchElementException;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.SSLProtocolException;

/* JADX INFO: loaded from: classes.dex */
public final class dl {
    private final cb a;
    private final URI b;
    private final ProxySelector c;
    private final ce d;
    private final cp e;
    private final cm f;
    private Proxy g;
    private InetSocketAddress h;
    private boolean i;
    private Proxy j;
    private Iterator<Proxy> k;
    private InetAddress[] l;
    private int m;
    private int n;
    private int o = -1;
    private final List<cl> p = new LinkedList();

    public dl(cb cbVar, URI uri, ProxySelector proxySelector, ce ceVar, cp cpVar, cm cmVar) {
        this.a = cbVar;
        this.b = uri;
        this.c = proxySelector;
        this.d = ceVar;
        this.e = cpVar;
        this.f = cmVar;
        a(uri, cbVar.c());
    }

    public boolean a() {
        return g() || d() || b() || i();
    }

    public cd a(String str) throws IOException {
        while (true) {
            cd cdVarA = this.d.a(this.a);
            if (cdVarA != null) {
                if (str.equals("GET") || cdVarA.e()) {
                    return cdVarA;
                }
                cdVarA.close();
            } else {
                if (!g()) {
                    if (!d()) {
                        if (!b()) {
                            if (!i()) {
                                throw new NoSuchElementException();
                            }
                            return new cd(this.d, j());
                        }
                        this.g = c();
                        a(this.g);
                    }
                    this.h = e();
                    f();
                }
                cl clVar = new cl(this.a, this.g, this.h, h() == 1);
                if (this.f.c(clVar)) {
                    this.p.add(clVar);
                    return a(str);
                }
                return new cd(this.d, clVar);
            }
        }
    }

    public void a(cd cdVar, IOException iOException) {
        if (cdVar.n() <= 0) {
            cl clVarB = cdVar.b();
            if (clVarB.b().type() != Proxy.Type.DIRECT && this.c != null) {
                this.c.connectFailed(this.b, clVarB.b().address(), iOException);
            }
            this.f.a(clVarB);
            if (g() && !(iOException instanceof SSLHandshakeException) && !(iOException instanceof SSLProtocolException)) {
                this.f.a(new cl(this.a, this.g, this.h, h() == 1));
            }
        }
    }

    private void a(URI uri, Proxy proxy) {
        this.i = true;
        if (proxy != null) {
            this.j = proxy;
            return;
        }
        List<Proxy> listSelect = this.c.select(uri);
        if (listSelect != null) {
            this.k = listSelect.iterator();
        }
    }

    private boolean b() {
        return this.i;
    }

    private Proxy c() {
        if (this.j != null) {
            this.i = false;
            return this.j;
        }
        if (this.k != null) {
            while (this.k.hasNext()) {
                Proxy next = this.k.next();
                if (next.type() != Proxy.Type.DIRECT) {
                    return next;
                }
            }
        }
        this.i = false;
        return Proxy.NO_PROXY;
    }

    private void a(Proxy proxy) throws UnknownHostException {
        String host;
        this.l = null;
        if (proxy.type() == Proxy.Type.DIRECT) {
            host = this.b.getHost();
            this.n = cs.a(this.b);
        } else {
            SocketAddress socketAddressAddress = proxy.address();
            if (!(socketAddressAddress instanceof InetSocketAddress)) {
                throw new IllegalArgumentException("Proxy.address() is not an InetSocketAddress: " + socketAddressAddress.getClass());
            }
            InetSocketAddress inetSocketAddress = (InetSocketAddress) socketAddressAddress;
            String hostName = inetSocketAddress.getHostName();
            this.n = inetSocketAddress.getPort();
            host = hostName;
        }
        this.l = this.e.a(host);
        this.m = 0;
    }

    private boolean d() {
        return this.l != null;
    }

    private InetSocketAddress e() throws UnknownHostException {
        InetAddress[] inetAddressArr = this.l;
        int i = this.m;
        this.m = i + 1;
        InetSocketAddress inetSocketAddress = new InetSocketAddress(inetAddressArr[i], this.n);
        if (this.m == this.l.length) {
            this.l = null;
            this.m = 0;
        }
        return inetSocketAddress;
    }

    private void f() {
        this.o = this.a.b() != null ? 1 : 0;
    }

    private boolean g() {
        return this.o != -1;
    }

    private int h() {
        if (this.o == 1) {
            this.o = 0;
            return 1;
        }
        if (this.o == 0) {
            this.o = -1;
            return 0;
        }
        throw new AssertionError();
    }

    private boolean i() {
        return !this.p.isEmpty();
    }

    private cl j() {
        return this.p.remove(0);
    }
}
