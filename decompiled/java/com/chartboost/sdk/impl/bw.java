package com.chartboost.sdk.impl;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
class bw extends bv {
    private ga<ca> a = new ga<>();

    bw() {
    }

    void a(Class cls, ca caVar) {
        this.a.a(cls, caVar);
    }

    @Override // com.chartboost.sdk.impl.ca
    public void a(Object obj, StringBuilder sb) {
        Object objA = bs.a(obj);
        if (objA == null) {
            sb.append(" null ");
            return;
        }
        ca caVarA = null;
        Iterator<Class<?>> it = ga.a((Class) objA.getClass()).iterator();
        while (it.hasNext()) {
            caVarA = this.a.a(it.next());
            if (caVarA != null) {
                break;
            }
        }
        if (caVarA == null && objA.getClass().isArray()) {
            caVarA = this.a.a((Object) Object[].class);
        }
        if (caVarA == null) {
            throw new RuntimeException("json can't serialize type : " + objA.getClass());
        }
        caVarA.a(objA, sb);
    }
}
