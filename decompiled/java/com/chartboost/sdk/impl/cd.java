package com.chartboost.sdk.impl;

import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Proxy;
import java.net.Socket;
import java.net.SocketTimeoutException;
import javax.net.ssl.SSLSocket;

/* JADX INFO: loaded from: classes.dex */
public final class cd implements Closeable {
    private final ce a;
    private final cl b;
    private Socket c;
    private InputStream d;
    private OutputStream e;
    private dr f;
    private dq g;
    private cy i;
    private eu j;
    private long l;
    private cf m;
    private int n;
    private boolean h = false;
    private int k = 1;

    public cd(ce ceVar, cl clVar) {
        this.a = ceVar;
        this.b = clVar;
    }

    public void a(int i, int i2, cn cnVar) throws IOException {
        if (this.h) {
            throw new IllegalStateException("already connected");
        }
        this.c = this.b.b.type() != Proxy.Type.HTTP ? new Socket(this.b.b) : new Socket();
        cr.a().a(this.c, this.b.c, i);
        this.c.setSoTimeout(i2);
        this.d = this.c.getInputStream();
        this.e = this.c.getOutputStream();
        if (this.b.a.d != null) {
            a(cnVar);
        } else {
            o();
            this.i = new cy(this.a, this, this.f, this.g);
        }
        this.h = true;
    }

    private void a(cn cnVar) throws IOException {
        ds dsVarB;
        cr crVarA = cr.a();
        if (l()) {
            b(cnVar);
        }
        this.c = this.b.a.d.createSocket(this.c, this.b.a.b, this.b.a.c, true);
        SSLSocket sSLSocket = (SSLSocket) this.c;
        if (this.b.d) {
            crVarA.a(sSLSocket, this.b.a.b);
        } else {
            crVarA.a(sSLSocket);
        }
        boolean z = this.b.d && (this.b.a.g.contains(cj.HTTP_2) || this.b.a.g.contains(cj.SPDY_3));
        if (z) {
            if (this.b.a.g.contains(cj.HTTP_2) && this.b.a.g.contains(cj.SPDY_3)) {
                crVarA.a(sSLSocket, cs.f);
            } else if (this.b.a.g.contains(cj.HTTP_2)) {
                crVarA.a(sSLSocket, cs.h);
            } else {
                crVarA.a(sSLSocket, cs.g);
            }
        }
        sSLSocket.startHandshake();
        if (!this.b.a.e.verify(this.b.a.b, sSLSocket.getSession())) {
            throw new IOException("Hostname '" + this.b.a.b + "' was not verified");
        }
        this.e = sSLSocket.getOutputStream();
        this.d = sSLSocket.getInputStream();
        this.m = cf.a(sSLSocket.getSession());
        o();
        cj cjVarA = cj.HTTP_11;
        if (z && (dsVarB = crVarA.b(sSLSocket)) != null) {
            cjVarA = cs.a(dsVarB);
        }
        if (cjVarA.e) {
            sSLSocket.setSoTimeout(0);
            this.j = new eu.a(this.b.a.a(), true, this.f, this.g).a(cjVarA).a();
            this.j.e();
            return;
        }
        this.i = new cy(this.a, this, this.f, this.g);
    }

    public boolean a() {
        return this.h;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.c.close();
    }

    public cl b() {
        return this.b;
    }

    public Socket c() {
        return this.c;
    }

    public boolean d() {
        return (this.c.isClosed() || this.c.isInputShutdown() || this.c.isOutputShutdown()) ? false : true;
    }

    public boolean e() {
        if (this.f == null || j()) {
            return true;
        }
        try {
            int soTimeout = this.c.getSoTimeout();
            try {
                this.c.setSoTimeout(1);
                if (this.f.e()) {
                    this.c.setSoTimeout(soTimeout);
                    return false;
                }
                this.c.setSoTimeout(soTimeout);
                return true;
            } catch (Throwable th) {
                this.c.setSoTimeout(soTimeout);
                throw th;
            }
        } catch (SocketTimeoutException e) {
            return true;
        } catch (IOException e2) {
            return false;
        }
    }

    public void f() {
        if (this.j != null) {
            throw new IllegalStateException("spdyConnection != null");
        }
        this.l = System.nanoTime();
    }

    public boolean g() {
        return this.j == null || this.j.b();
    }

    public boolean a(long j) {
        return h() < System.nanoTime() - j;
    }

    public long h() {
        return this.j == null ? this.l : this.j.c();
    }

    public cf i() {
        return this.m;
    }

    public Object a(da daVar) throws IOException {
        return this.j != null ? new dm(daVar, this.j) : new dc(daVar, this.i);
    }

    public boolean j() {
        return this.j != null;
    }

    public int k() {
        return this.k;
    }

    public void a(int i) {
        this.k = i;
    }

    public boolean l() {
        return this.b.a.d != null && this.b.b.type() == Proxy.Type.HTTP;
    }

    public void b(int i) throws IOException {
        if (!this.h) {
            throw new IllegalStateException("updateReadTimeout - not connected");
        }
        this.c.setSoTimeout(i);
    }

    public void m() {
        this.n++;
    }

    public int n() {
        return this.n;
    }

    /* JADX WARN: Switch 'out' block B:3:0x0023 for B:4:0x0040 already processed. Defaulting to fallback option. */
    private void b(cn cnVar) throws IOException {
        dr drVarA = dy.a(dy.a(this.d));
        cy cyVar = new cy(this.a, this, drVarA, dy.a(dy.a(this.e)));
        dg dgVarB = cnVar.b();
        String strA = cnVar.a();
        do {
            cyVar.a(dgVarB.d(), strA);
            cyVar.d();
            di diVarA = cyVar.e().a(dgVarB).a();
            cyVar.g();
            switch (diVarA.c()) {
                case 200:
                    if (drVarA.b().l() > 0) {
                        throw new IOException("TLS tunnel buffered too many bytes!");
                    }
                    return;
                case 407:
                    dgVarB = cx.a(this.b.a.f, diVarA, this.b.b);
                    break;
                default:
                    throw new IOException("Unexpected response code for CONNECT: " + diVarA.c());
            }
        } while (dgVarB != null);
        throw new IOException("Failed to authenticate with proxy");
    }

    private void o() throws IOException {
        this.f = dy.a(dy.a(this.d));
        this.g = dy.a(dy.a(this.e));
    }
}
