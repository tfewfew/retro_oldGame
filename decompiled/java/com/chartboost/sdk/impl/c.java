package com.chartboost.sdk.impl;

import android.os.Process;
import java.util.concurrent.BlockingQueue;

/* JADX INFO: loaded from: classes.dex */
public class c extends Thread {
    private static final boolean a = s.b;
    private final BlockingQueue<k<?>> b;
    private final BlockingQueue<k<?>> c;
    private final b d;
    private final n e;
    private volatile boolean f = false;

    public c(BlockingQueue<k<?>> blockingQueue, BlockingQueue<k<?>> blockingQueue2, b bVar, n nVar) {
        this.b = blockingQueue;
        this.c = blockingQueue2;
        this.d = bVar;
        this.e = nVar;
    }

    public void a() {
        this.f = true;
        interrupt();
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        if (a) {
            s.a("start new dispatcher", new Object[0]);
        }
        Process.setThreadPriority(10);
        this.d.a();
        while (true) {
            try {
                final k<?> kVarTake = this.b.take();
                kVarTake.a("cache-queue-take");
                if (kVarTake.h()) {
                    kVarTake.b("cache-discard-canceled");
                } else {
                    b.a aVarA = this.d.a(kVarTake.e());
                    if (aVarA == null) {
                        kVarTake.a("cache-miss");
                        this.c.put(kVarTake);
                    } else if (aVarA.a()) {
                        kVarTake.a("cache-hit-expired");
                        kVarTake.a(aVarA);
                        this.c.put(kVarTake);
                    } else {
                        kVarTake.a("cache-hit");
                        m<?> mVarA = kVarTake.a(new i(aVarA.a, aVarA.f));
                        kVarTake.a("cache-hit-parsed");
                        if (!aVarA.b()) {
                            this.e.a(kVarTake, mVarA);
                        } else {
                            kVarTake.a("cache-hit-refresh-needed");
                            kVarTake.a(aVarA);
                            mVarA.d = true;
                            this.e.a(kVarTake, mVarA, new Runnable() { // from class: com.chartboost.sdk.impl.c.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    try {
                                        c.this.c.put(kVarTake);
                                    } catch (InterruptedException e) {
                                    }
                                }
                            });
                        }
                    }
                }
            } catch (InterruptedException e) {
                if (this.f) {
                    return;
                }
            }
        }
    }
}
