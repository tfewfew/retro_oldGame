package com.chartboost.sdk.impl;

import android.os.Handler;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public class e implements n {
    private final Executor a;

    public e(final Handler handler) {
        this.a = new Executor() { // from class: com.chartboost.sdk.impl.e.1
            @Override // java.util.concurrent.Executor
            public void execute(Runnable command) {
                handler.post(command);
            }
        };
    }

    @Override // com.chartboost.sdk.impl.n
    public void a(k<?> kVar, m<?> mVar) {
        a(kVar, mVar, null);
    }

    @Override // com.chartboost.sdk.impl.n
    public void a(k<?> kVar, m<?> mVar, Runnable runnable) {
        kVar.v();
        kVar.a("post-response");
        this.a.execute(new a(kVar, mVar, runnable));
    }

    @Override // com.chartboost.sdk.impl.n
    public void a(k<?> kVar, r rVar) {
        kVar.a("post-error");
        this.a.execute(new a(kVar, m.a(rVar), null));
    }

    private class a implements Runnable {
        private final k b;
        private final m c;
        private final Runnable d;

        public a(k kVar, m mVar, Runnable runnable) {
            this.b = kVar;
            this.c = mVar;
            this.d = runnable;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.b.h()) {
                this.b.b("canceled-at-delivery");
                return;
            }
            if (this.c.a()) {
                this.b.b(this.c.a);
            } else {
                this.b.b(this.c.c);
            }
            if (this.c.d) {
                this.b.a("intermediate-response");
            } else {
                this.b.b("done");
            }
            if (this.d != null) {
                this.d.run();
            }
        }
    }
}
