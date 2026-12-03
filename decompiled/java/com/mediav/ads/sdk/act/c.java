package com.mediav.ads.sdk.act;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
final class c implements View.OnClickListener {
    private /* synthetic */ MVLandingPage e;

    c(MVLandingPage mVLandingPage) {
        this.e = mVLandingPage;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        MVLandingPage.b(this.e);
    }
}
