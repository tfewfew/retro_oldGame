package com.chartboost.sdk.impl;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes.dex */
class ep {
    private final dw a;
    private int b;
    private final dr c;

    static /* synthetic */ int a(ep epVar, long j) {
        int i = (int) (((long) epVar.b) - j);
        epVar.b = i;
        return i;
    }

    public ep(final dr drVar) {
        this.a = new dw(new ee() { // from class: com.chartboost.sdk.impl.ep.1
            @Override // com.chartboost.sdk.impl.ee
            public long b(dx dxVar, long j) throws IOException {
                if (ep.this.b == 0) {
                    return -1L;
                }
                long jB = drVar.b(dxVar, Math.min(j, ep.this.b));
                if (jB == -1) {
                    return -1L;
                }
                ep.a(ep.this, jB);
                return jB;
            }

            @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                drVar.close();
            }
        }, new Inflater() { // from class: com.chartboost.sdk.impl.ep.2
            @Override // java.util.zip.Inflater
            public int inflate(byte[] buffer, int offset, int count) throws DataFormatException {
                int iInflate = super.inflate(buffer, offset, count);
                if (iInflate == 0 && needsDictionary()) {
                    setDictionary(et.a);
                    return super.inflate(buffer, offset, count);
                }
                return iInflate;
            }
        });
        this.c = dy.a(this.a);
    }

    public List<ej> a(int i) throws IOException {
        this.b += i;
        int i2 = this.c.i();
        if (i2 < 0) {
            throw new IOException("numberOfPairs < 0: " + i2);
        }
        if (i2 > 1024) {
            throw new IOException("numberOfPairs > 1024: " + i2);
        }
        ArrayList arrayList = new ArrayList(i2);
        for (int i3 = 0; i3 < i2; i3++) {
            ds dsVarD = b().d();
            ds dsVarB = b();
            if (dsVarD.e() == 0) {
                throw new IOException("name.size == 0");
            }
            arrayList.add(new ej(dsVarD, dsVarB));
        }
        c();
        return arrayList;
    }

    private ds b() throws IOException {
        return this.c.c(this.c.i());
    }

    private void c() throws IOException {
        if (this.b > 0) {
            this.a.a();
            if (this.b != 0) {
                throw new IOException("compressedLimit > 0: " + this.b);
            }
        }
    }

    public void a() throws IOException {
        this.c.close();
    }
}
