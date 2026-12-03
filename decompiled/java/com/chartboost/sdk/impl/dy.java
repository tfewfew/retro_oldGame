package com.chartboost.sdk.impl;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class dy {
    public static dr a(ee eeVar) {
        return new ea(eeVar);
    }

    public static dq a(ed edVar) {
        return new dz(edVar);
    }

    public static void a(dx dxVar, long j, long j2, OutputStream outputStream) throws IOException {
        ef.a(dxVar.b, j, j2);
        eb ebVar = dxVar.a;
        while (j >= ebVar.c - ebVar.b) {
            j -= (long) (ebVar.c - ebVar.b);
            ebVar = ebVar.d;
        }
        while (j2 > 0) {
            int i = (int) (((long) ebVar.b) + j);
            int iMin = (int) Math.min(ebVar.c - i, j2);
            outputStream.write(ebVar.a, i, iMin);
            j2 -= (long) iMin;
            j = 0;
        }
    }

    public static ed a(final OutputStream outputStream) {
        return new ed() { // from class: com.chartboost.sdk.impl.dy.1
            private dt b = dt.a;

            @Override // com.chartboost.sdk.impl.ed
            public void a(dx dxVar, long j) throws IOException {
                ef.a(dxVar.b, 0L, j);
                while (j > 0) {
                    this.b.b();
                    eb ebVar = dxVar.a;
                    int iMin = (int) Math.min(j, ebVar.c - ebVar.b);
                    outputStream.write(ebVar.a, ebVar.b, iMin);
                    ebVar.b += iMin;
                    j -= (long) iMin;
                    dxVar.b -= (long) iMin;
                    if (ebVar.b == ebVar.c) {
                        dxVar.a = ebVar.a();
                        ec.a.a(ebVar);
                    }
                }
            }

            @Override // com.chartboost.sdk.impl.ed
            public void a() throws IOException {
                outputStream.flush();
            }

            @Override // com.chartboost.sdk.impl.ed, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                outputStream.close();
            }

            public String toString() {
                return "sink(" + outputStream + ")";
            }
        };
    }

    public static ee a(final InputStream inputStream) {
        return new ee() { // from class: com.chartboost.sdk.impl.dy.2
            private dt b = dt.a;

            @Override // com.chartboost.sdk.impl.ee
            public long b(dx dxVar, long j) throws IOException {
                if (j < 0) {
                    throw new IllegalArgumentException("byteCount < 0: " + j);
                }
                this.b.b();
                eb ebVarF = dxVar.f(1);
                int i = inputStream.read(ebVarF.a, ebVarF.c, (int) Math.min(j, 2048 - ebVarF.c));
                if (i == -1) {
                    return -1L;
                }
                ebVarF.c += i;
                dxVar.b += (long) i;
                return i;
            }

            @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                inputStream.close();
            }

            public String toString() {
                return "source(" + inputStream + ")";
            }
        };
    }
}
