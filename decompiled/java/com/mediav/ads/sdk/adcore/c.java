package com.mediav.ads.sdk.adcore;

/* JADX INFO: loaded from: classes.dex */
final class c implements Runnable {
    private /* synthetic */ b E;

    c(b bVar) {
        this.E = bVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        com.mediav.ads.sdk.c.d.aQ = Boolean.valueOf(com.mediav.ads.sdk.e.f.e(this.E.D.j));
        com.mediav.ads.sdk.c.d.aR = com.mediav.ads.sdk.e.f.f(this.E.D.j);
        if (this.E.D.q == AD_TYPE.BANNER && com.mediav.ads.sdk.c.d.aQ.booleanValue() && com.mediav.ads.sdk.c.d.aR.booleanValue() && this.E.D.v.booleanValue()) {
            this.E.D.h.c();
        }
    }
}
