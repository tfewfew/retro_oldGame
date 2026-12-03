package com.mediav.ads.sdk.view;

import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
final class a implements View.OnTouchListener {
    private /* synthetic */ AdImageView bX;

    a(AdImageView adImageView) {
        this.bX = adImageView;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        String[] strArr = {String.valueOf((int) motionEvent.getX()), String.valueOf((int) motionEvent.getY())};
        if (this.bX.bW == null) {
            this.bX.bW = new com.mediav.ads.sdk.d.f(this.bX.k, this.bX.bk, this.bX.h, this.bX.j, this.bX.s);
        }
        this.bX.bW.a(strArr);
        return false;
    }
}
