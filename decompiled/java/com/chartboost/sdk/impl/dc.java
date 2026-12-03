package com.chartboost.sdk.impl;

import java.io.IOException;
import java.net.CacheRequest;

/* JADX INFO: loaded from: classes.dex */
public final class dc implements Cdo {
    private final da a;
    private final cy b;

    public dc(da daVar, cy cyVar) {
        this.a = daVar;
        this.b = cyVar;
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public ed a(dg dgVar) throws IOException {
        long jA = df.a(dgVar);
        if (this.a.c) {
            if (jA > 2147483647L) {
                throw new IllegalStateException("Use setFixedLengthStreamingMode() or setChunkedStreamingMode() for requests larger than 2 GiB.");
            }
            if (jA != -1) {
                b(dgVar);
                return new dk((int) jA);
            }
            return new dk();
        }
        if ("chunked".equalsIgnoreCase(dgVar.a("Transfer-Encoding"))) {
            b(dgVar);
            return this.b.f();
        }
        if (jA != -1) {
            b(dgVar);
            return this.b.a(jA);
        }
        throw new IllegalStateException("Cannot stream a request body without chunked encoding or a known content length!");
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void a() throws IOException {
        this.b.d();
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void a(dk dkVar) throws IOException {
        this.b.a(dkVar);
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void b(dg dgVar) throws IOException {
        this.a.b();
        this.b.a(dgVar.g(), dh.a(dgVar, this.a.k().b().b().type(), this.a.k().k()));
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public di.b b() throws IOException {
        return this.b.e();
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void c() throws IOException {
        if (d()) {
            this.b.a();
        } else {
            this.b.b();
        }
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public boolean d() {
        return ("close".equalsIgnoreCase(this.a.g().a("Connection")) || "close".equalsIgnoreCase(this.a.h().a("Connection")) || this.b.c()) ? false : true;
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void e() throws IOException {
        this.b.g();
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public ee a(CacheRequest cacheRequest) throws IOException {
        if (!this.a.o()) {
            return this.b.a(cacheRequest, 0L);
        }
        if ("chunked".equalsIgnoreCase(this.a.h().a("Transfer-Encoding"))) {
            return this.b.a(cacheRequest, this.a);
        }
        long jA = df.a(this.a.h());
        if (jA != -1) {
            return this.b.a(cacheRequest, jA);
        }
        return this.b.a(cacheRequest);
    }
}
