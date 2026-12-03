package com.mediav.ads.sdk.adcore;

import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
final class b extends TimerTask {
    private /* synthetic */ MediavAdView D;

    b(MediavAdView mediavAdView) {
        this.D = mediavAdView;
    }

    @Override // java.util.TimerTask, java.lang.Runnable
    public final void run() {
        MediavAdView.handler.post(new c(this));
    }
}
