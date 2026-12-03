package com.chartboost.sdk.impl;

import java.io.IOException;
import java.io.OutputStream;
import java.net.CacheRequest;
import java.net.ProtocolException;
import java.net.Socket;

/* JADX INFO: loaded from: classes.dex */
public final class cy {
    private static final byte[] g = {48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 97, 98, 99, 100, 101, 102};
    private static final byte[] h = {48, 13, 10, 13, 10};
    private final ce a;
    private final cd b;
    private final dr c;
    private final dq d;
    private int e = 0;
    private int f = 0;

    public cy(ce ceVar, cd cdVar, dr drVar, dq dqVar) {
        this.a = ceVar;
        this.b = cdVar;
        this.c = drVar;
        this.d = dqVar;
    }

    public void a() {
        this.f = 1;
        if (this.e == 0) {
            this.f = 0;
            this.a.a(this.b);
        }
    }

    public void b() throws IOException {
        this.f = 2;
        if (this.e == 0) {
            this.e = 6;
            this.b.close();
        }
    }

    public boolean c() {
        return this.e == 6;
    }

    public void d() throws IOException {
        this.d.a();
    }

    public void a(cw cwVar, String str) throws IOException {
        if (this.e != 0) {
            throw new IllegalStateException("state: " + this.e);
        }
        this.d.a(str).a("\r\n");
        for (int i = 0; i < cwVar.a(); i++) {
            this.d.a(cwVar.a(i)).a(": ").a(cwVar.b(i)).a("\r\n");
        }
        this.d.a("\r\n");
        this.e = 1;
    }

    public di.b e() throws IOException {
        dn dnVar;
        di.b bVarA;
        if (this.e != 1 && this.e != 3) {
            throw new IllegalStateException("state: " + this.e);
        }
        do {
            dnVar = new dn(this.c.a(true));
            bVarA = new di.b().a(dnVar).a(df.e, cj.HTTP_11.d.a());
            cw.a aVar = new cw.a();
            a(aVar);
            bVarA.a(aVar.a());
        } while (dnVar.c() == 100);
        this.e = 4;
        return bVarA;
    }

    public void a(cw.a aVar) throws IOException {
        while (true) {
            String strA = this.c.a(true);
            if (strA.length() != 0) {
                aVar.a(strA);
            } else {
                return;
            }
        }
    }

    public boolean a(ee eeVar, int i) {
        Socket socketC = this.b.c();
        try {
            int soTimeout = socketC.getSoTimeout();
            socketC.setSoTimeout(i);
            try {
                return cs.a(eeVar, i);
            } finally {
                socketC.setSoTimeout(soTimeout);
            }
        } catch (IOException e2) {
            return false;
        }
    }

    public ed f() {
        if (this.e != 1) {
            throw new IllegalStateException("state: " + this.e);
        }
        this.e = 2;
        return new b();
    }

    public ed a(long j) {
        if (this.e != 1) {
            throw new IllegalStateException("state: " + this.e);
        }
        this.e = 2;
        return new d(j);
    }

    public void a(dk dkVar) throws IOException {
        if (this.e != 1) {
            throw new IllegalStateException("state: " + this.e);
        }
        this.e = 3;
        dkVar.a(this.d);
    }

    public ee a(CacheRequest cacheRequest, long j) throws IOException {
        if (this.e != 4) {
            throw new IllegalStateException("state: " + this.e);
        }
        this.e = 5;
        return new e(cacheRequest, j);
    }

    public void g() throws IOException {
        a((CacheRequest) null, 0L);
    }

    public ee a(CacheRequest cacheRequest, da daVar) throws IOException {
        if (this.e != 4) {
            throw new IllegalStateException("state: " + this.e);
        }
        this.e = 5;
        return new c(cacheRequest, daVar);
    }

    public ee a(CacheRequest cacheRequest) throws IOException {
        if (this.e != 4) {
            throw new IllegalStateException("state: " + this.e);
        }
        this.e = 5;
        return new f(cacheRequest);
    }

    private final class d implements ed {
        private boolean b;
        private long c;

        private d(long j) {
            this.c = j;
        }

        @Override // com.chartboost.sdk.impl.ed
        public void a(dx dxVar, long j) throws IOException {
            if (this.b) {
                throw new IllegalStateException("closed");
            }
            cs.a(dxVar.l(), 0L, j);
            if (j <= this.c) {
                cy.this.d.a(dxVar, j);
                this.c -= j;
                return;
            }
            throw new ProtocolException("expected " + this.c + " bytes but received " + j);
        }

        @Override // com.chartboost.sdk.impl.ed
        public void a() throws IOException {
            if (!this.b) {
                cy.this.d.a();
            }
        }

        @Override // com.chartboost.sdk.impl.ed, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (!this.b) {
                this.b = true;
                if (this.c > 0) {
                    throw new ProtocolException("unexpected end of stream");
                }
                cy.this.e = 3;
            }
        }
    }

    private final class b implements ed {
        private final byte[] b;
        private boolean c;

        private b() {
            this.b = new byte[]{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 10};
        }

        @Override // com.chartboost.sdk.impl.ed
        public void a(dx dxVar, long j) throws IOException {
            if (this.c) {
                throw new IllegalStateException("closed");
            }
            if (j != 0) {
                a(j);
                cy.this.d.a(dxVar, j);
                cy.this.d.a("\r\n");
            }
        }

        @Override // com.chartboost.sdk.impl.ed
        public synchronized void a() throws IOException {
            if (!this.c) {
                cy.this.d.a();
            }
        }

        @Override // com.chartboost.sdk.impl.ed, java.io.Closeable, java.lang.AutoCloseable
        public synchronized void close() throws IOException {
            if (!this.c) {
                this.c = true;
                cy.this.d.a(cy.h);
                cy.this.e = 3;
            }
        }

        private void a(long j) throws IOException {
            int i = 16;
            do {
                i--;
                this.b[i] = cy.g[(int) (15 & j)];
                j >>>= 4;
            } while (j != 0);
            cy.this.d.a(this.b, i, this.b.length - i);
        }
    }

    private class a {
        protected final OutputStream a;
        protected boolean b;
        private final CacheRequest d;

        a(CacheRequest cacheRequest) throws IOException {
            OutputStream body = cacheRequest != null ? cacheRequest.getBody() : null;
            cacheRequest = body == null ? null : cacheRequest;
            this.a = body;
            this.d = cacheRequest;
        }

        protected final void a(dx dxVar, long j) throws IOException {
            if (this.a != null) {
                dy.a(dxVar, dxVar.l() - j, j, this.a);
            }
        }

        protected final void a(boolean z) throws IOException {
            if (cy.this.e != 5) {
                throw new IllegalStateException("state: " + cy.this.e);
            }
            if (this.d != null) {
                this.a.close();
            }
            cy.this.e = 0;
            if (!z || cy.this.f != 1) {
                if (cy.this.f == 2) {
                    cy.this.e = 6;
                    cy.this.b.close();
                    return;
                }
                return;
            }
            cy.this.f = 0;
            cy.this.a.a(cy.this.b);
        }

        protected final void a() {
            if (this.d != null) {
                this.d.abort();
            }
            cs.a(cy.this.b);
            cy.this.e = 6;
        }
    }

    private class e extends a implements ee {
        private long e;

        public e(CacheRequest cacheRequest, long j) throws IOException {
            super(cacheRequest);
            this.e = j;
            if (this.e == 0) {
                a(true);
            }
        }

        @Override // com.chartboost.sdk.impl.ee
        public long b(dx dxVar, long j) throws IOException {
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.b) {
                throw new IllegalStateException("closed");
            }
            if (this.e == 0) {
                return -1L;
            }
            long jB = cy.this.c.b(dxVar, Math.min(this.e, j));
            if (jB == -1) {
                a();
                throw new ProtocolException("unexpected end of stream");
            }
            this.e -= jB;
            a(dxVar, jB);
            if (this.e == 0) {
                a(true);
            }
            return jB;
        }

        @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (!this.b) {
                if (this.e != 0 && !cy.this.a(this, 100)) {
                    a();
                }
                this.b = true;
            }
        }
    }

    private class c extends a implements ee {
        private int e;
        private boolean f;
        private final da g;

        c(CacheRequest cacheRequest, da daVar) throws IOException {
            super(cacheRequest);
            this.e = -1;
            this.f = true;
            this.g = daVar;
        }

        @Override // com.chartboost.sdk.impl.ee
        public long b(dx dxVar, long j) throws IOException {
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.b) {
                throw new IllegalStateException("closed");
            }
            if (!this.f) {
                return -1L;
            }
            if (this.e == 0 || this.e == -1) {
                b();
                if (!this.f) {
                    return -1L;
                }
            }
            long jB = cy.this.c.b(dxVar, Math.min(j, this.e));
            if (jB == -1) {
                a();
                throw new IOException("unexpected end of stream");
            }
            this.e = (int) (((long) this.e) - jB);
            a(dxVar, jB);
            return jB;
        }

        private void b() throws IOException {
            if (this.e != -1) {
                cy.this.c.a(true);
            }
            String strA = cy.this.c.a(true);
            int iIndexOf = strA.indexOf(";");
            if (iIndexOf != -1) {
                strA = strA.substring(0, iIndexOf);
            }
            try {
                this.e = Integer.parseInt(strA.trim(), 16);
                if (this.e == 0) {
                    this.f = false;
                    cw.a aVar = new cw.a();
                    cy.this.a(aVar);
                    this.g.a(aVar.a());
                    a(true);
                }
            } catch (NumberFormatException e) {
                throw new ProtocolException("Expected a hex chunk size but was " + strA);
            }
        }

        @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (!this.b) {
                if (this.f && !cy.this.a(this, 100)) {
                    a();
                }
                this.b = true;
            }
        }
    }

    class f extends a implements ee {
        private boolean e;

        f(CacheRequest cacheRequest) throws IOException {
            super(cacheRequest);
        }

        @Override // com.chartboost.sdk.impl.ee
        public long b(dx dxVar, long j) throws IOException {
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.b) {
                throw new IllegalStateException("closed");
            }
            if (this.e) {
                return -1L;
            }
            long jB = cy.this.c.b(dxVar, j);
            if (jB == -1) {
                this.e = true;
                a(false);
                return -1L;
            }
            a(dxVar, jB);
            return jB;
        }

        @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (!this.b) {
                if (!this.e) {
                    a();
                }
                this.b = true;
            }
        }
    }
}
