package com.mediav.ads.sdk.adcore;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
final class e implements View.OnClickListener {
    private /* synthetic */ MediavAdView D;

    e(MediavAdView mediavAdView) {
        this.D = mediavAdView;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        this.D.h.closeAds();
    }
}
