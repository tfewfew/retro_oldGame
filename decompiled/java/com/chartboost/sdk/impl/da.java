package com.chartboost.sdk.impl;

import java.io.IOException;
import java.io.InputStream;
import java.net.CacheRequest;
import java.net.CookieHandler;
import java.net.ProtocolException;
import java.net.URL;
import java.net.UnknownHostException;
import java.security.cert.CertificateException;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: loaded from: classes.dex */
public class da {
    final ch a;
    long b = -1;
    public final boolean c;
    private cd d;
    private dl e;
    private cl f;
    private Cdo g;
    private boolean h;
    private dg i;
    private dg j;
    private ed k;
    private dq l;
    private ck m;
    private di n;
    private ee o;
    private ee p;
    private InputStream q;
    private di r;
    private CacheRequest s;

    public da(ch chVar, dg dgVar, boolean z, cd cdVar, dl dlVar, dk dkVar) {
        this.a = chVar;
        this.i = dgVar;
        this.j = dgVar;
        this.c = z;
        this.d = cdVar;
        this.e = dlVar;
        this.f = cdVar != null ? cdVar.b() : null;
        this.k = dkVar;
    }

    public final void a() throws IOException {
        if (this.m == null) {
            if (this.g != null) {
                throw new IllegalStateException();
            }
            u();
            ci ciVarF = this.a.f();
            di diVarA = ciVarF != null ? ciVarF.a(this.j) : null;
            ct ctVarA = new ct.a(System.currentTimeMillis(), this.j, diVarA).a();
            this.m = ctVarA.c;
            this.j = ctVarA.a;
            if (ciVarF != null) {
                ciVarF.a(this.m);
            }
            if (this.m != ck.NETWORK) {
                this.r = ctVarA.b;
            }
            if (diVarA != null && !this.m.b()) {
                cs.a(diVarA.h());
            }
            if (this.m.a()) {
                if (this.d == null) {
                    s();
                }
                this.g = (Cdo) this.d.a(this);
                if (c() && this.k == null) {
                    this.k = this.g.a(this.j);
                    return;
                }
                return;
            }
            if (this.d != null) {
                this.a.j().a(this.d);
                this.d = null;
            }
            this.n = this.r;
            if (this.r.h() != null) {
                a(this.r.h().b());
            }
        }
    }

    private di r() {
        return this.n.i().a((di.a) null).a();
    }

    private void s() throws IOException {
        SSLSocketFactory sSLSocketFactoryG;
        HostnameVerifier hostnameVerifierH = null;
        if (this.d != null) {
            throw new IllegalStateException();
        }
        if (this.e == null) {
            String host = this.j.a().getHost();
            if (host == null || host.length() == 0) {
                throw new UnknownHostException(this.j.a().toString());
            }
            if (this.j.k()) {
                sSLSocketFactoryG = this.a.g();
                hostnameVerifierH = this.a.h();
            } else {
                sSLSocketFactoryG = null;
            }
            this.e = new dl(new cb(host, cs.a(this.j.a()), sSLSocketFactoryG, hostnameVerifierH, this.a.i(), this.a.c(), this.a.m()), this.j.b(), this.a.d(), this.a.j(), cp.a, this.a.l());
        }
        this.d = this.e.a(this.j.c());
        if (!this.d.a()) {
            this.d.a(this.a.a(), this.a.b(), v());
            if (this.d.j()) {
                this.a.j().b(this.d);
            }
            this.a.l().b(this.d.b());
        } else if (!this.d.j()) {
            this.d.b(this.a.b());
        }
        this.f = this.d.b();
    }

    public void b() {
        if (this.b != -1) {
            throw new IllegalStateException();
        }
        this.b = System.currentTimeMillis();
    }

    boolean c() {
        return db.a(this.j.c());
    }

    public final ed d() {
        if (this.m == null) {
            throw new IllegalStateException();
        }
        return this.k;
    }

    public final dq e() {
        dq dqVar = this.l;
        if (dqVar == null) {
            ed edVarD = d();
            if (edVarD == null) {
                return null;
            }
            dq dqVarA = dy.a(edVarD);
            this.l = dqVarA;
            return dqVarA;
        }
        return dqVar;
    }

    public final boolean f() {
        return this.n != null;
    }

    public final dg g() {
        return this.j;
    }

    public final di h() {
        if (this.n == null) {
            throw new IllegalStateException();
        }
        return this.n;
    }

    public final ee i() {
        if (this.n == null) {
            throw new IllegalStateException();
        }
        return this.p;
    }

    public final InputStream j() {
        InputStream inputStream = this.q;
        if (inputStream != null) {
            return inputStream;
        }
        InputStream inputStreamK = dy.a(i()).k();
        this.q = inputStreamK;
        return inputStreamK;
    }

    public final cd k() {
        return this.d;
    }

    public da a(IOException iOException) {
        if (this.e != null && this.d != null) {
            this.e.a(this.d, iOException);
        }
        boolean z = this.k == null || (this.k instanceof dk);
        if ((this.e == null && this.d == null) || ((this.e != null && !this.e.a()) || !b(iOException) || !z)) {
            return null;
        }
        return new da(this.a, this.i, this.c, n(), this.e, (dk) this.k);
    }

    private boolean b(IOException iOException) {
        return (((iOException instanceof SSLHandshakeException) && (iOException.getCause() instanceof CertificateException)) || (iOException instanceof ProtocolException)) ? false : true;
    }

    public cl l() {
        return this.f;
    }

    private void t() throws IOException {
        ci ciVarF = this.a.f();
        if (ciVarF != null) {
            if (!ct.a(this.n, this.j)) {
                ciVarF.b(this.j);
            } else {
                this.s = ciVarF.a(r());
            }
        }
    }

    public final void m() throws IOException {
        if (this.g != null && this.d != null) {
            this.g.c();
        }
        this.d = null;
    }

    public final cd n() {
        if (this.l != null) {
            cs.a(this.l);
        } else if (this.k != null) {
            cs.a(this.k);
        }
        if (this.p == null) {
            cs.a(this.d);
            this.d = null;
            return null;
        }
        cs.a(this.p);
        cs.a(this.q);
        if (this.g != null && !this.g.d()) {
            cs.a(this.d);
            this.d = null;
            return null;
        }
        cd cdVar = this.d;
        this.d = null;
        return cdVar;
    }

    private void a(ee eeVar) throws IOException {
        this.o = eeVar;
        if (this.h && "gzip".equalsIgnoreCase(this.n.a("Content-Encoding"))) {
            this.n = this.n.i().b("Content-Encoding").b("Content-Length").a();
            this.p = new dv(eeVar);
        } else {
            this.p = eeVar;
        }
    }

    public final boolean o() {
        if (this.j.c().equals("HEAD")) {
            return false;
        }
        int iC = this.n.c();
        if ((iC >= 100 && iC < 200) || iC == 204 || iC == 304) {
            return df.a(this.n) != -1 || "chunked".equalsIgnoreCase(this.n.a("Transfer-Encoding"));
        }
        return true;
    }

    private void u() throws IOException {
        dg.b bVarF = this.j.f();
        if (this.j.h() == null) {
            bVarF.a(p());
        }
        if (this.j.a("Host") == null) {
            bVarF.a("Host", a(this.j.a()));
        }
        if ((this.d == null || this.d.k() != 0) && this.j.a("Connection") == null) {
            bVarF.a("Connection", "Keep-Alive");
        }
        if (this.j.a("Accept-Encoding") == null) {
            this.h = true;
            bVarF.a("Accept-Encoding", "gzip");
        }
        if (c() && this.j.a("Content-Type") == null) {
            bVarF.a("Content-Type", "application/x-www-form-urlencoded");
        }
        CookieHandler cookieHandlerE = this.a.e();
        if (cookieHandlerE != null) {
            df.a(bVarF, cookieHandlerE.get(this.j.b(), df.a(bVarF.a().d(), (String) null)));
        }
        this.j = bVarF.a();
    }

    public static String p() {
        String property = System.getProperty("http.agent");
        return property != null ? property : "Java" + System.getProperty("java.version");
    }

    public static String a(URL url) {
        return cs.a(url) != cs.a(url.getProtocol()) ? url.getHost() + ":" + url.getPort() : url.getHost();
    }

    public final void q() throws IOException {
        if (this.n == null) {
            if (this.m == null) {
                throw new IllegalStateException("call sendRequest() first!");
            }
            if (this.m.a()) {
                if (this.l != null && this.l.b().l() > 0) {
                    this.l.a();
                }
                if (this.b == -1) {
                    if (df.a(this.j) == -1 && (this.k instanceof dk)) {
                        this.j = this.j.f().a("Content-Length", Long.toString(((dk) this.k).b())).a();
                    }
                    this.g.b(this.j);
                }
                if (this.k != null) {
                    if (this.l != null) {
                        this.l.close();
                    } else {
                        this.k.close();
                    }
                    if (this.k instanceof dk) {
                        this.g.a((dk) this.k);
                    }
                }
                this.g.a();
                this.n = this.g.b().a(this.j).a(this.d.i()).a(df.b, Long.toString(this.b)).a(df.c, Long.toString(System.currentTimeMillis())).a(this.m).a();
                this.d.a(this.n.e());
                a(this.n.g());
                if (this.m == ck.CONDITIONAL_CACHE) {
                    if (this.r.a(this.n)) {
                        this.g.e();
                        m();
                        this.n = a(this.r, this.n);
                        ci ciVarF = this.a.f();
                        ciVarF.a();
                        ciVarF.a(this.r, r());
                        if (this.r.h() != null) {
                            a(this.r.h().b());
                            return;
                        }
                        return;
                    }
                    cs.a(this.r.h());
                }
                if (!o()) {
                    this.o = this.g.a(this.s);
                    this.p = this.o;
                } else {
                    t();
                    a(this.g.a(this.s));
                }
            }
        }
    }

    private static di a(di diVar, di diVar2) throws IOException {
        cw.a aVar = new cw.a();
        cw cwVarG = diVar.g();
        for (int i = 0; i < cwVarG.a(); i++) {
            String strA = cwVarG.a(i);
            String strB = cwVarG.b(i);
            if ((!"Warning".equals(strA) || !strB.startsWith("1")) && (!a(strA) || diVar2.a(strA) == null)) {
                aVar.a(strA, strB);
            }
        }
        cw cwVarG2 = diVar2.g();
        for (int i2 = 0; i2 < cwVarG2.a(); i2++) {
            String strA2 = cwVarG2.a(i2);
            if (a(strA2)) {
                aVar.a(strA2, cwVarG2.b(i2));
            }
        }
        return diVar.i().a(aVar.a()).a();
    }

    private static boolean a(String str) {
        return ("Connection".equalsIgnoreCase(str) || "Keep-Alive".equalsIgnoreCase(str) || "Proxy-Authenticate".equalsIgnoreCase(str) || "Proxy-Authorization".equalsIgnoreCase(str) || "TE".equalsIgnoreCase(str) || "Trailers".equalsIgnoreCase(str) || "Transfer-Encoding".equalsIgnoreCase(str) || "Upgrade".equalsIgnoreCase(str)) ? false : true;
    }

    private cn v() {
        if (!this.j.k()) {
            return null;
        }
        String strH = this.j.h();
        if (strH == null) {
            strH = p();
        }
        URL urlA = this.j.a();
        return new cn(urlA.getHost(), cs.a(urlA), strH, this.j.i());
    }

    public void a(cw cwVar) throws IOException {
        CookieHandler cookieHandlerE = this.a.e();
        if (cookieHandlerE != null) {
            cookieHandlerE.put(this.j.b(), df.a(cwVar, (String) null));
        }
    }
}
