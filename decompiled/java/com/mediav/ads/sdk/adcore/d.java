package com.mediav.ads.sdk.adcore;

/* JADX INFO: loaded from: classes.dex */
final class d implements com.mediav.ads.sdk.d.c {
    private /* synthetic */ MediavAdView D;

    d(MediavAdView mediavAdView) {
        this.D = mediavAdView;
    }

    @Override // com.mediav.ads.sdk.d.c
    public final void b(com.mediav.ads.sdk.f.a aVar) {
        if (aVar == null) {
            this.D.b();
            if (this.D.g != null) {
                this.D.g.onAdviewGotAdFail(this.D.h);
                return;
            }
            return;
        }
        this.D.k = aVar;
        MediavAdView.f(this.D);
        if (this.D.g != null) {
            this.D.g.onAdviewGotAdSucceed(this.D.h);
        }
    }

    @Override // com.mediav.ads.sdk.d.c
    public final void l() {
        this.D.b();
        if (this.D.g != null) {
            this.D.g.onAdviewGotAdFail(this.D.h);
        }
    }
}
