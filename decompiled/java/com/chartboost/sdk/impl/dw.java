package com.chartboost.sdk.impl;

import java.io.EOFException;
import java.io.IOException;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes.dex */
public final class dw implements ee {
    private final dr a;
    private final Inflater b;
    private int c;
    private boolean d;

    public dw(ee eeVar, Inflater inflater) {
        this(dy.a(eeVar), inflater);
    }

    dw(dr drVar, Inflater inflater) {
        if (drVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        if (inflater == null) {
            throw new IllegalArgumentException("inflater == null");
        }
        this.a = drVar;
        this.b = inflater;
    }

    @Override // com.chartboost.sdk.impl.ee
    public long b(dx dxVar, long j) throws IOException {
        boolean zA;
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.d) {
            throw new IllegalStateException("closed");
        }
        if (j == 0) {
            return 0L;
        }
        do {
            zA = a();
            try {
                eb ebVarF = dxVar.f(1);
                int iInflate = this.b.inflate(ebVarF.a, ebVarF.c, 2048 - ebVarF.c);
                if (iInflate > 0) {
                    ebVarF.c += iInflate;
                    dxVar.b += (long) iInflate;
                    return iInflate;
                }
                if (this.b.finished() || this.b.needsDictionary()) {
                    b();
                    return -1L;
                }
            } catch (DataFormatException e) {
                IOException iOException = new IOException();
                iOException.initCause(e);
                throw iOException;
            }
        } while (!zA);
        throw new EOFException("source exhausted prematurely");
    }

    public boolean a() throws IOException {
        if (!this.b.needsInput()) {
            return false;
        }
        b();
        if (this.b.getRemaining() != 0) {
            throw new IllegalStateException("?");
        }
        if (this.a.e()) {
            return true;
        }
        eb ebVar = this.a.b().a;
        this.c = ebVar.c - ebVar.b;
        this.b.setInput(ebVar.a, ebVar.b, this.c);
        return false;
    }

    private void b() throws IOException {
        if (this.c != 0) {
            int remaining = this.c - this.b.getRemaining();
            this.c -= remaining;
            this.a.b(remaining);
        }
    }

    @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (!this.d) {
            this.b.end();
            this.d = true;
            this.a.close();
        }
    }
}
