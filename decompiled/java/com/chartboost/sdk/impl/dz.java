package com.chartboost.sdk.impl;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
final class dz implements dq {
    public final dx a;
    public final ed b;
    private boolean c;

    public dz(ed edVar, dx dxVar) {
        if (edVar == null) {
            throw new IllegalArgumentException("sink == null");
        }
        this.a = dxVar;
        this.b = edVar;
    }

    public dz(ed edVar) {
        this(edVar, new dx());
    }

    @Override // com.chartboost.sdk.impl.dq, com.chartboost.sdk.impl.dr
    public dx b() {
        return this.a;
    }

    @Override // com.chartboost.sdk.impl.ed
    public void a(dx dxVar, long j) throws IOException {
        e();
        this.a.a(dxVar, j);
        c();
    }

    @Override // com.chartboost.sdk.impl.dq
    public dq a(ds dsVar) throws IOException {
        e();
        this.a.a(dsVar);
        return c();
    }

    @Override // com.chartboost.sdk.impl.dq
    public dq a(String str) throws IOException {
        e();
        this.a.a(str);
        return c();
    }

    @Override // com.chartboost.sdk.impl.dq
    public dq a(byte[] bArr) throws IOException {
        e();
        this.a.a(bArr);
        return c();
    }

    @Override // com.chartboost.sdk.impl.dq
    public dq a(byte[] bArr, int i, int i2) throws IOException {
        e();
        this.a.a(bArr, i, i2);
        return c();
    }

    @Override // com.chartboost.sdk.impl.dq
    public dq a(int i) throws IOException {
        e();
        this.a.a(i);
        return c();
    }

    @Override // com.chartboost.sdk.impl.dq
    public dq b(int i) throws IOException {
        e();
        this.a.b(i);
        return c();
    }

    @Override // com.chartboost.sdk.impl.dq
    public dq c() throws IOException {
        e();
        long jN = this.a.n();
        if (jN > 0) {
            this.b.a(this.a, jN);
        }
        return this;
    }

    @Override // com.chartboost.sdk.impl.dq
    public OutputStream d() {
        return new OutputStream() { // from class: com.chartboost.sdk.impl.dz.1
            @Override // java.io.OutputStream
            public void write(int b) throws IOException {
                a();
                dz.this.a.c((int) ((byte) b));
                dz.this.c();
            }

            @Override // java.io.OutputStream
            public void write(byte[] data, int offset, int byteCount) throws IOException {
                a();
                dz.this.a.a(data, offset, byteCount);
                dz.this.c();
            }

            @Override // java.io.OutputStream, java.io.Flushable
            public void flush() throws IOException {
                if (!dz.this.c) {
                    dz.this.a();
                }
            }

            @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws Throwable {
                dz.this.close();
            }

            public String toString() {
                return dz.this + ".outputStream()";
            }

            private void a() throws IOException {
                if (dz.this.c) {
                    throw new IOException("closed");
                }
            }
        };
    }

    @Override // com.chartboost.sdk.impl.ed
    public void a() throws IOException {
        e();
        if (this.a.b > 0) {
            this.b.a(this.a, this.a.b);
        }
        this.b.a();
    }

    @Override // com.chartboost.sdk.impl.ed, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws Throwable {
        if (!this.c) {
            Throwable th = null;
            try {
                if (this.a.b > 0) {
                    this.b.a(this.a, this.a.b);
                }
            } catch (Throwable th2) {
                th = th2;
            }
            try {
                this.b.close();
            } catch (Throwable th3) {
                if (th == null) {
                    th = th3;
                }
            }
            this.c = true;
            if (th != null) {
                ef.a(th);
            }
        }
    }

    public String toString() {
        return "buffer(" + this.b + ")";
    }

    private void e() {
        if (this.c) {
            throw new IllegalStateException("closed");
        }
    }
}
