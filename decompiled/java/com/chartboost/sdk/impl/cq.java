package com.chartboost.sdk.impl;

/* JADX INFO: loaded from: classes.dex */
public abstract class cq implements Runnable {
    private final String a;

    protected abstract void a();

    public cq(String str, Object... objArr) {
        this.a = String.format(str, objArr);
    }

    @Override // java.lang.Runnable
    public final void run() {
        String name = Thread.currentThread().getName();
        Thread.currentThread().setName(this.a);
        try {
            a();
        } finally {
            Thread.currentThread().setName(name);
        }
    }
}
