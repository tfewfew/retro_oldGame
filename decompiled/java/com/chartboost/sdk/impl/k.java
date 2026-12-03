package com.chartboost.sdk.impl;

import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class k<T> implements Comparable<k<T>> {
    private final s.a a;
    private final int b;
    private final String c;
    private final int d;
    private final m.a e;
    private Integer f;
    private l g;
    private boolean h;
    private boolean i;
    private boolean j;
    private long k;
    private o l;
    private b.a m;
    private Object n;

    public enum a {
        LOW,
        NORMAL,
        HIGH,
        IMMEDIATE;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static a[] valuesCustom() {
            a[] aVarArrValuesCustom = values();
            int length = aVarArrValuesCustom.length;
            a[] aVarArr = new a[length];
            System.arraycopy(aVarArrValuesCustom, 0, aVarArr, 0, length);
            return aVarArr;
        }
    }

    protected abstract m<T> a(i iVar);

    protected abstract void b(T t);

    public k(int i, String str, m.a aVar) {
        this.a = s.a.a ? new s.a() : null;
        this.h = true;
        this.i = false;
        this.j = false;
        this.k = 0L;
        this.m = null;
        this.b = i;
        this.c = str;
        this.e = aVar;
        a((o) new d());
        this.d = c(str);
    }

    public int a() {
        return this.b;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public k<?> a(Object obj) {
        this.n = obj;
        return this;
    }

    public Object b() {
        return this.n;
    }

    public int c() {
        return this.d;
    }

    private static int c(String str) {
        Uri uri;
        String host;
        if (TextUtils.isEmpty(str) || (uri = Uri.parse(str)) == null || (host = uri.getHost()) == null) {
            return 0;
        }
        return host.hashCode();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public k<?> a(o oVar) {
        this.l = oVar;
        return this;
    }

    public void a(String str) {
        if (s.a.a) {
            this.a.a(str, Thread.currentThread().getId());
        } else if (this.k == 0) {
            this.k = SystemClock.elapsedRealtime();
        }
    }

    void b(final String str) {
        if (this.g != null) {
            this.g.b(this);
        }
        if (s.a.a) {
            final long id = Thread.currentThread().getId();
            if (Looper.myLooper() != Looper.getMainLooper()) {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.chartboost.sdk.impl.k.1
                    @Override // java.lang.Runnable
                    public void run() {
                        k.this.a.a(str, id);
                        k.this.a.a(toString());
                    }
                });
                return;
            } else {
                this.a.a(str, id);
                this.a.a(toString());
                return;
            }
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.k;
        if (jElapsedRealtime >= 3000) {
            s.b("%d ms: %s", Long.valueOf(jElapsedRealtime), toString());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public k<?> a(l lVar) {
        this.g = lVar;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final k<?> a(int i) {
        this.f = Integer.valueOf(i);
        return this;
    }

    public String d() {
        return this.c;
    }

    public String e() {
        return d();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public k<?> a(b.a aVar) {
        this.m = aVar;
        return this;
    }

    public b.a f() {
        return this.m;
    }

    public void g() {
        this.i = true;
    }

    public boolean h() {
        return this.i;
    }

    public Map<String, String> i() throws com.chartboost.sdk.impl.a {
        return Collections.emptyMap();
    }

    @Deprecated
    protected Map<String, String> j() throws com.chartboost.sdk.impl.a {
        return n();
    }

    @Deprecated
    protected String k() {
        return o();
    }

    @Deprecated
    public String l() {
        return p();
    }

    @Deprecated
    public byte[] m() throws com.chartboost.sdk.impl.a {
        Map<String, String> mapJ = j();
        if (mapJ == null || mapJ.size() <= 0) {
            return null;
        }
        return a(mapJ, k());
    }

    protected Map<String, String> n() throws com.chartboost.sdk.impl.a {
        return null;
    }

    protected String o() {
        return "UTF-8";
    }

    public String p() {
        return "application/x-www-form-urlencoded; charset=" + o();
    }

    public byte[] q() throws com.chartboost.sdk.impl.a {
        Map<String, String> mapN = n();
        if (mapN == null || mapN.size() <= 0) {
            return null;
        }
        return a(mapN, o());
    }

    private byte[] a(Map<String, String> map, String str) {
        StringBuilder sb = new StringBuilder();
        try {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                sb.append(URLEncoder.encode(entry.getKey(), str));
                sb.append('=');
                sb.append(URLEncoder.encode(entry.getValue(), str));
                sb.append('&');
            }
            return sb.toString().getBytes(str);
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("Encoding not supported: " + str, e);
        }
    }

    public final boolean r() {
        return this.h;
    }

    public a s() {
        return a.NORMAL;
    }

    public final int t() {
        return this.l.a();
    }

    public o u() {
        return this.l;
    }

    public void v() {
        this.j = true;
    }

    public boolean w() {
        return this.j;
    }

    protected r a(r rVar) {
        return rVar;
    }

    public void b(r rVar) {
        if (this.e != null) {
            this.e.a(rVar);
        }
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(k<T> kVar) {
        a aVarS = s();
        a aVarS2 = kVar.s();
        if (aVarS == aVarS2) {
            return this.f.intValue() - kVar.f.intValue();
        }
        return aVarS2.ordinal() - aVarS.ordinal();
    }

    public String toString() {
        return String.valueOf(this.i ? "[X] " : "[ ] ") + d() + " " + ("0x" + Integer.toHexString(c())) + " " + s() + " " + this.f;
    }
}
