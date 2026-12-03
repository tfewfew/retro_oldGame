package com.chartboost.sdk.impl;

import android.annotation.TargetApi;
import android.net.TrafficStats;
import android.os.Build;
import android.os.Process;
import java.util.concurrent.BlockingQueue;

/* JADX INFO: loaded from: classes.dex */
public class g extends Thread {
    private final BlockingQueue<k<?>> a;
    private final f b;
    private final b c;
    private final n d;
    private volatile boolean e = false;

    public g(BlockingQueue<k<?>> blockingQueue, f fVar, b bVar, n nVar) {
        this.a = blockingQueue;
        this.b = fVar;
        this.c = bVar;
        this.d = nVar;
    }

    public void a() {
        this.e = true;
        interrupt();
    }

    @TargetApi(14)
    private void a(k<?> kVar) {
        if (Build.VERSION.SDK_INT >= 14) {
            TrafficStats.setThreadStatsTag(kVar.c());
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        Process.setThreadPriority(10);
        while (true) {
            try {
                k<?> kVarTake = this.a.take();
                try {
                    kVarTake.a("network-queue-take");
                    if (kVarTake.h()) {
                        kVarTake.b("network-discard-cancelled");
                    } else {
                        a(kVarTake);
                        i iVarA = this.b.a(kVarTake);
                        kVarTake.a("network-http-complete");
                        if (iVarA.d && kVarTake.w()) {
                            kVarTake.b("not-modified");
                        } else {
                            m<?> mVarA = kVarTake.a(iVarA);
                            kVarTake.a("network-parse-complete");
                            if (kVarTake.r() && mVarA.b != null) {
                                this.c.a(kVarTake.e(), mVarA.b);
                                kVarTake.a("network-cache-written");
                            }
                            kVarTake.v();
                            this.d.a(kVarTake, mVarA);
                        }
                    }
                } catch (r e) {
                    a(kVarTake, e);
                } catch (Exception e2) {
                    s.a(e2, "Unhandled exception %s", e2.toString());
                    this.d.a(kVarTake, new r(e2));
                }
            } catch (InterruptedException e3) {
                if (this.e) {
                    return;
                }
            }
        }
    }

    private void a(k<?> kVar, r rVar) {
        this.d.a(kVar, kVar.a(rVar));
    }
}
