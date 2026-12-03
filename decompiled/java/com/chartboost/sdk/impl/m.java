package com.chartboost.sdk.impl;

/* JADX INFO: loaded from: classes.dex */
public class m<T> {
    public final T a;
    public final b.a b;
    public final r c;
    public boolean d;

    public interface a {
        void a(r rVar);
    }

    public static <T> m<T> a(T t, b.a aVar) {
        return new m<>(t, aVar);
    }

    public static <T> m<T> a(r rVar) {
        return new m<>(rVar);
    }

    public boolean a() {
        return this.c == null;
    }

    private m(T t, b.a aVar) {
        this.d = false;
        this.a = t;
        this.b = aVar;
        this.c = null;
    }

    private m(r rVar) {
        this.d = false;
        this.a = null;
        this.b = null;
        this.c = rVar;
    }
}
