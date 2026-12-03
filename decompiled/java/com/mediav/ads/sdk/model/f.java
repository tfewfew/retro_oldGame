package com.mediav.ads.sdk.model;

import android.os.Process;

/* JADX INFO: loaded from: classes.dex */
final class f implements Thread.UncaughtExceptionHandler {
    private /* synthetic */ d Q;

    f(d dVar) {
        this.Q = dVar;
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th) {
        if (!this.Q.a(thread, th).booleanValue() && this.Q.P != null) {
            this.Q.P.uncaughtException(thread, th);
            return;
        }
        try {
            Thread.sleep(2000L);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        Process.killProcess(Process.myPid());
        System.exit(1);
    }
}
