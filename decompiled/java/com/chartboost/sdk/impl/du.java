package com.chartboost.sdk.impl;

import java.io.IOException;
import java.util.zip.Deflater;
import org.codehaus.mojo.animal_sniffer.IgnoreJRERequirement;

/* JADX INFO: loaded from: classes.dex */
public final class du implements ed {
    private final dq a;
    private final Deflater b;
    private boolean c;

    public du(ed edVar, Deflater deflater) {
        this.a = dy.a(edVar);
        this.b = deflater;
    }

    @Override // com.chartboost.sdk.impl.ed
    public void a(dx dxVar, long j) throws IOException {
        ef.a(dxVar.b, 0L, j);
        while (j > 0) {
            eb ebVar = dxVar.a;
            int iMin = (int) Math.min(j, ebVar.c - ebVar.b);
            this.b.setInput(ebVar.a, ebVar.b, iMin);
            a(false);
            dxVar.b -= (long) iMin;
            ebVar.b += iMin;
            if (ebVar.b == ebVar.c) {
                dxVar.a = ebVar.a();
                ec.a.a(ebVar);
            }
            j -= (long) iMin;
        }
    }

    @IgnoreJRERequirement
    private void a(boolean z) throws IOException {
        dx dxVarB = this.a.b();
        while (true) {
            eb ebVarF = dxVarB.f(1);
            int iDeflate = z ? this.b.deflate(ebVarF.a, ebVarF.c, 2048 - ebVarF.c, 2) : this.b.deflate(ebVarF.a, ebVarF.c, 2048 - ebVarF.c);
            if (iDeflate > 0) {
                ebVarF.c += iDeflate;
                dxVarB.b += (long) iDeflate;
                this.a.c();
            } else if (this.b.needsInput()) {
                return;
            }
        }
    }

    @Override // com.chartboost.sdk.impl.ed
    public void a() throws IOException {
        a(true);
        this.a.a();
    }

    @Override // com.chartboost.sdk.impl.ed, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws Throwable {
        if (!this.c) {
            Throwable th = null;
            try {
                this.b.finish();
                a(false);
            } catch (Throwable th2) {
                th = th2;
            }
            try {
                this.b.end();
                th = th;
            } catch (Throwable th3) {
                th = th3;
                if (th != null) {
                    th = th;
                }
            }
            try {
                this.a.close();
            } catch (Throwable th4) {
                if (th == null) {
                    th = th4;
                }
            }
            this.c = true;
            if (th != null) {
                ef.a(th);
            }
        }
    }

    public String toString() {
        return "DeflaterSink(" + this.a + ")";
    }
}
