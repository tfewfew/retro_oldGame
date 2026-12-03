package com.mediav.ads.sdk.d;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class g implements DialogInterface.OnClickListener {
    private /* synthetic */ f bm;

    g(f fVar) {
        this.bm = fVar;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        com.mediav.ads.sdk.model.k.J().E().a(this.bm.k, com.mediav.ads.sdk.c.f.CLICK_AD);
        if (this.bm.bk != null) {
            this.bm.bk.onAdviewClicked(this.bm.h);
        }
        this.bm.Q();
        dialogInterface.dismiss();
    }
}
