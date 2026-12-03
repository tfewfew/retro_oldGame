package com.chartboost.sdk.impl;

import java.io.IOException;
import java.util.zip.CRC32;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes.dex */
public final class dv implements ee {
    private final dr b;
    private final dw d;
    private int a = 0;
    private final CRC32 e = new CRC32();
    private final Inflater c = new Inflater(true);

    public dv(ee eeVar) throws IOException {
        this.b = dy.a(eeVar);
        this.d = new dw(this.b, this.c);
    }

    @Override // com.chartboost.sdk.impl.ee
    public long b(dx dxVar, long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (j == 0) {
            return 0L;
        }
        if (this.a == 0) {
            a();
            this.a = 1;
        }
        if (this.a == 1) {
            long j2 = dxVar.b;
            long jB = this.d.b(dxVar, j);
            if (jB != -1) {
                a(dxVar, j2, jB);
                return jB;
            }
            this.a = 2;
        }
        if (this.a == 2) {
            b();
            this.a = 3;
            if (!this.b.e()) {
                throw new IOException("gzip finished without exhausting source");
            }
        }
        return -1L;
    }

    private void a() throws IOException {
        this.b.a(10L);
        byte bD = this.b.b().d(3L);
        boolean z = ((bD >> 1) & 1) == 1;
        if (z) {
            a(this.b.b(), 0L, 10L);
        }
        a("ID1ID2", 8075, this.b.g());
        this.b.b(8L);
        if (((bD >> 2) & 1) == 1) {
            this.b.a(2L);
            if (z) {
                a(this.b.b(), 0L, 2L);
            }
            int iH = this.b.b().h() & 65535;
            this.b.a(iH);
            if (z) {
                a(this.b.b(), 0L, iH);
            }
            this.b.b(iH);
        }
        if (((bD >> 3) & 1) == 1) {
            long jA = this.b.a((byte) 0);
            if (z) {
                a(this.b.b(), 0L, jA + 1);
            }
            this.b.b(jA + 1);
        }
        if (((bD >> 4) & 1) == 1) {
            long jA2 = this.b.a((byte) 0);
            if (z) {
                a(this.b.b(), 0L, jA2 + 1);
            }
            this.b.b(jA2 + 1);
        }
        if (z) {
            a("FHCRC", this.b.h(), (short) this.e.getValue());
            this.e.reset();
        }
    }

    private void b() throws IOException {
        a("CRC", this.b.j(), (int) this.e.getValue());
        a("ISIZE", this.b.j(), this.c.getTotalOut());
    }

    @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.d.close();
    }

    private void a(dx dxVar, long j, long j2) {
        eb ebVar = dxVar.a;
        long j3 = j2;
        while (j3 > 0) {
            int i = ebVar.c - ebVar.b;
            if (j < i) {
                int iMin = (int) Math.min(j3, ((long) i) - j);
                this.e.update(ebVar.a, (int) (((long) ebVar.b) + j), iMin);
                j3 -= (long) iMin;
            }
            j -= (long) i;
            ebVar = ebVar.d;
        }
    }

    private void a(String str, int i, int i2) throws IOException {
        if (i2 != i) {
            throw new IOException(String.format("%s: actual 0x%08x != expected 0x%08x", str, Integer.valueOf(i2), Integer.valueOf(i)));
        }
    }
}
