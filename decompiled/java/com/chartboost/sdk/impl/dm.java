package com.chartboost.sdk.impl;

import java.io.IOException;
import java.io.OutputStream;
import java.net.CacheRequest;
import java.net.ProtocolException;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class dm implements Cdo {
    private final da a;
    private final eu b;
    private ev c;

    public dm(da daVar, eu euVar) {
        this.a = daVar;
        this.b = euVar;
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public ed a(dg dgVar) throws IOException {
        b(dgVar);
        return this.c.f();
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void b(dg dgVar) throws IOException {
        if (this.c == null) {
            this.a.b();
            this.c = this.b.a(a(dgVar, this.b.a(), dh.a(this.a.k().k())), this.a.c(), true);
            this.c.a(this.a.a.b());
        }
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void a(dk dkVar) throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void a() throws IOException {
        this.c.f().close();
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public di.b b() throws IOException {
        return a(this.c.c(), this.b.a());
    }

    public static List<ej> a(dg dgVar, cj cjVar, String str) {
        cw cwVarD = dgVar.d();
        ArrayList arrayList = new ArrayList(cwVarD.a() + 10);
        arrayList.add(new ej(ej.b, dgVar.c()));
        arrayList.add(new ej(ej.c, dh.a(dgVar.a())));
        String strA = da.a(dgVar.a());
        if (cj.SPDY_3 == cjVar) {
            arrayList.add(new ej(ej.g, str));
            arrayList.add(new ej(ej.f, strA));
        } else if (cj.HTTP_2 == cjVar) {
            arrayList.add(new ej(ej.e, strA));
        } else {
            throw new AssertionError();
        }
        arrayList.add(new ej(ej.d, dgVar.a().getProtocol()));
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (int i = 0; i < cwVarD.a(); i++) {
            ds dsVarA = ds.a(cwVarD.a(i).toLowerCase(Locale.US));
            String strB = cwVarD.b(i);
            if (!a(cjVar, dsVarA) && !dsVarA.equals(ej.b) && !dsVarA.equals(ej.c) && !dsVarA.equals(ej.d) && !dsVarA.equals(ej.e) && !dsVarA.equals(ej.f) && !dsVarA.equals(ej.g)) {
                if (linkedHashSet.add(dsVarA)) {
                    arrayList.add(new ej(dsVarA, strB));
                } else {
                    for (int i2 = 0; i2 < arrayList.size(); i2++) {
                        if (((ej) arrayList.get(i2)).h.equals(dsVarA)) {
                            arrayList.set(i2, new ej(dsVarA, a(((ej) arrayList.get(i2)).i.a(), strB)));
                            break;
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    private static String a(String str, String str2) {
        return str + (char) 0 + str2;
    }

    public static di.b a(List<ej> list, cj cjVar) throws IOException {
        String str = null;
        String str2 = "HTTP/1.1";
        cw.a aVar = new cw.a();
        aVar.b(df.e, cjVar.d.a());
        int i = 0;
        while (i < list.size()) {
            ds dsVar = list.get(i).h;
            String strA = list.get(i).i.a();
            String str3 = str2;
            int i2 = 0;
            while (i2 < strA.length()) {
                int iIndexOf = strA.indexOf(0, i2);
                if (iIndexOf == -1) {
                    iIndexOf = strA.length();
                }
                String strSubstring = strA.substring(i2, iIndexOf);
                if (!dsVar.equals(ej.a)) {
                    if (dsVar.equals(ej.g)) {
                        str3 = strSubstring;
                        strSubstring = str;
                    } else {
                        if (!a(cjVar, dsVar)) {
                            aVar.a(dsVar.a(), strSubstring);
                        }
                        strSubstring = str;
                    }
                }
                str = strSubstring;
                i2 = iIndexOf + 1;
            }
            i++;
            str2 = str3;
        }
        if (str == null) {
            throw new ProtocolException("Expected ':status' header not present");
        }
        if (str2 == null) {
            throw new ProtocolException("Expected ':version' header not present");
        }
        return new di.b().a(new dn(str2 + " " + str)).a(aVar.a());
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void e() {
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public ee a(CacheRequest cacheRequest) throws IOException {
        return new a(this.c, cacheRequest);
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public void c() {
    }

    @Override // com.chartboost.sdk.impl.Cdo
    public boolean d() {
        return true;
    }

    private static boolean a(cj cjVar, ds dsVar) {
        if (cjVar == cj.SPDY_3) {
            return dsVar.b("connection") || dsVar.b("host") || dsVar.b("keep-alive") || dsVar.b("proxy-connection") || dsVar.b("transfer-encoding");
        }
        if (cjVar == cj.HTTP_2) {
            return dsVar.b("connection") || dsVar.b("host") || dsVar.b("keep-alive") || dsVar.b("proxy-connection") || dsVar.b("te") || dsVar.b("transfer-encoding") || dsVar.b("encoding") || dsVar.b("upgrade");
        }
        throw new AssertionError(cjVar);
    }

    private static class a implements ee {
        private final ev a;
        private final ee b;
        private final CacheRequest c;
        private final OutputStream d;
        private boolean e;
        private boolean f;

        a(ev evVar, CacheRequest cacheRequest) throws IOException {
            this.a = evVar;
            this.b = evVar.e();
            OutputStream body = cacheRequest != null ? cacheRequest.getBody() : null;
            cacheRequest = body == null ? null : cacheRequest;
            this.d = body;
            this.c = cacheRequest;
        }

        @Override // com.chartboost.sdk.impl.ee
        public long b(dx dxVar, long j) throws IOException {
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.f) {
                throw new IllegalStateException("closed");
            }
            if (this.e) {
                return -1L;
            }
            long jB = this.b.b(dxVar, j);
            if (jB == -1) {
                this.e = true;
                if (this.c != null) {
                    this.d.close();
                }
                return -1L;
            }
            if (this.d != null) {
                dy.a(dxVar, dxVar.l() - jB, jB, this.d);
                return jB;
            }
            return jB;
        }

        @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (!this.f) {
                if (!this.e && this.d != null) {
                    a();
                }
                this.f = true;
                if (!this.e) {
                    this.a.b(eg.CANCEL);
                    if (this.c != null) {
                        this.c.abort();
                    }
                }
            }
        }

        private boolean a() {
            try {
                long jD = this.a.d();
                this.a.a(jD);
                this.a.a(100L);
                try {
                    cs.a(this, 100);
                    return true;
                } finally {
                    this.a.a(jD);
                }
            } catch (IOException e) {
                return false;
            }
        }
    }
}
