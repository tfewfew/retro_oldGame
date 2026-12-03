package com.chartboost.sdk.impl;

import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
final class ea implements dr {
    public final dx a;
    public final ee b;
    private boolean c;

    public ea(ee eeVar, dx dxVar) {
        if (eeVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        this.a = dxVar;
        this.b = eeVar;
    }

    public ea(ee eeVar) {
        this(eeVar, new dx());
    }

    @Override // com.chartboost.sdk.impl.dr
    public dx b() {
        return this.a;
    }

    @Override // com.chartboost.sdk.impl.ee
    public long b(dx dxVar, long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        a();
        if (this.a.b == 0 && this.b.b(this.a, 2048L) == -1) {
            return -1L;
        }
        return this.a.b(dxVar, Math.min(j, this.a.b));
    }

    @Override // com.chartboost.sdk.impl.dr
    public boolean e() throws IOException {
        a();
        return this.a.e() && this.b.b(this.a, 2048L) == -1;
    }

    @Override // com.chartboost.sdk.impl.dr
    public void a(long j) throws IOException {
        a();
        while (this.a.b < j) {
            if (this.b.b(this.a, 2048L) == -1) {
                throw new EOFException();
            }
        }
    }

    @Override // com.chartboost.sdk.impl.dr
    public byte f() throws IOException {
        a(1L);
        return this.a.f();
    }

    @Override // com.chartboost.sdk.impl.dr
    public ds c(long j) throws IOException {
        a(j);
        return this.a.c(j);
    }

    public String d(long j) throws IOException {
        a(j);
        return this.a.e(j);
    }

    @Override // com.chartboost.sdk.impl.dr
    public String a(boolean z) throws IOException {
        a();
        long j = 0;
        do {
            long jA = this.a.a((byte) 10, j);
            if (jA != -1) {
                if (jA > 0 && this.a.d(jA - 1) == 13) {
                    String strD = d(jA - 1);
                    b(2L);
                    return strD;
                }
                String strD2 = d(jA);
                b(1L);
                return strD2;
            }
            j = this.a.b;
        } while (this.b.b(this.a, 2048L) != -1);
        if (z) {
            throw new EOFException();
        }
        if (this.a.b != 0) {
            return d(this.a.b);
        }
        return null;
    }

    @Override // com.chartboost.sdk.impl.dr
    public short g() throws IOException {
        a(2L);
        return this.a.g();
    }

    @Override // com.chartboost.sdk.impl.dr
    public int h() throws IOException {
        a(2L);
        return this.a.h();
    }

    @Override // com.chartboost.sdk.impl.dr
    public int i() throws IOException {
        a(4L);
        return this.a.i();
    }

    @Override // com.chartboost.sdk.impl.dr
    public int j() throws IOException {
        a(4L);
        return this.a.j();
    }

    @Override // com.chartboost.sdk.impl.dr
    public void b(long j) throws IOException {
        a();
        while (j > 0) {
            if (this.a.b == 0 && this.b.b(this.a, 2048L) == -1) {
                throw new EOFException();
            }
            long jMin = Math.min(j, this.a.l());
            this.a.b(jMin);
            j -= jMin;
        }
    }

    @Override // com.chartboost.sdk.impl.dr
    public long a(byte b) throws IOException {
        a();
        long j = 0;
        do {
            long jA = this.a.a(b, j);
            if (jA == -1) {
                j = this.a.b;
            } else {
                return jA;
            }
        } while (this.b.b(this.a, 2048L) != -1);
        throw new EOFException();
    }

    @Override // com.chartboost.sdk.impl.dr
    public InputStream k() {
        return new InputStream() { // from class: com.chartboost.sdk.impl.ea.1
            @Override // java.io.InputStream
            public int read() throws IOException {
                a();
                if (ea.this.a.b == 0 && ea.this.b.b(ea.this.a, 2048L) == -1) {
                    return -1;
                }
                return ea.this.a.f() & 255;
            }

            @Override // java.io.InputStream
            public int read(byte[] data, int offset, int byteCount) throws IOException {
                a();
                ef.a(data.length, offset, byteCount);
                if (ea.this.a.b == 0 && ea.this.b.b(ea.this.a, 2048L) == -1) {
                    return -1;
                }
                return ea.this.a.b(data, offset, byteCount);
            }

            @Override // java.io.InputStream
            public int available() throws IOException {
                a();
                return (int) Math.min(ea.this.a.b, 2147483647L);
            }

            @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                ea.this.close();
            }

            public String toString() {
                return ea.this + ".inputStream()";
            }

            private void a() throws IOException {
                if (ea.this.c) {
                    throw new IOException("closed");
                }
            }
        };
    }

    @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (!this.c) {
            this.c = true;
            this.b.close();
            this.a.o();
        }
    }

    public String toString() {
        return "buffer(" + this.b + ")";
    }

    private void a() {
        if (this.c) {
            throw new IllegalStateException("closed");
        }
    }
}
