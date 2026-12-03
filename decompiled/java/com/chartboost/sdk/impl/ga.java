package com.chartboost.sdk.impl;

import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ga<T> {
    private final Map<Class<?>, T> a = gc.c();
    private final Map<Class<?>, T> b = gb.a((gd) new a());

    public static <T> List<Class<?>> a(Class<T> cls) {
        return fz.a(cls);
    }

    private final class a implements gd<Class<?>, T> {
        private a() {
        }

        @Override // com.chartboost.sdk.impl.gd
        public T a(Class<?> cls) {
            Iterator<Class<?>> it = ga.a((Class) cls).iterator();
            while (it.hasNext()) {
                T t = (T) ga.this.a.get(it.next());
                if (t != null) {
                    return t;
                }
            }
            return null;
        }
    }

    public T a(Object obj) {
        return this.b.get(obj);
    }

    public T a(Class<?> cls, T t) {
        try {
            return this.a.put(cls, t);
        } finally {
            this.b.clear();
        }
    }

    public int a() {
        return this.a.size();
    }
}
