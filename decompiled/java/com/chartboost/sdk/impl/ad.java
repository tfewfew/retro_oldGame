package com.chartboost.sdk.impl;

import android.content.Context;
import android.graphics.Point;
import android.view.MotionEvent;
import android.widget.ImageView;
import android.widget.RelativeLayout;

/* JADX INFO: loaded from: classes.dex */
public class ad extends af {
    private com.chartboost.sdk.Libraries.i j;
    private com.chartboost.sdk.Libraries.i k;

    public class a extends af.a {
        protected bh c;

        protected a(Context context) {
            super(context);
            this.c = new bh(context) { // from class: com.chartboost.sdk.impl.ad.a.1
                @Override // com.chartboost.sdk.impl.bh
                protected void a(MotionEvent motionEvent) {
                    a.this.a(motionEvent.getX(), motionEvent.getY());
                }
            };
            a(this.c);
            this.h.a(this.c);
        }

        protected void a(float f, float f2) {
            ad.this.a((String) null, (com.chartboost.sdk.Libraries.e.a) null);
        }

        @Override // com.chartboost.sdk.impl.af.a, com.chartboost.sdk.d.a
        protected void a(int i, int i2) {
            super.a(i, i2);
            boolean zIsPortrait = ad.this.a().isPortrait();
            com.chartboost.sdk.Libraries.i iVar = zIsPortrait ? ad.this.j : ad.this.k;
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
            ad.this.a(layoutParams, iVar, ad.this.E);
            Point pointB = ad.this.b(zIsPortrait ? "ad-portrait" : "ad-landscape");
            layoutParams.leftMargin = Math.round(((i - layoutParams.width) / 2.0f) + ((pointB.x / iVar.g()) * ad.this.E));
            layoutParams.topMargin = Math.round(((pointB.y / iVar.g()) * ad.this.E) + ((i2 - layoutParams.height) / 2.0f));
            this.c.setLayoutParams(layoutParams);
            this.c.setScaleType(ImageView.ScaleType.FIT_CENTER);
            this.c.a(iVar);
        }

        @Override // com.chartboost.sdk.impl.af.a, com.chartboost.sdk.d.a
        public void c() {
            super.c();
            this.c = null;
        }
    }

    public ad(com.chartboost.sdk.Model.a aVar) {
        super(aVar);
        this.j = new com.chartboost.sdk.Libraries.i(this);
        this.k = new com.chartboost.sdk.Libraries.i(this);
    }

    @Override // com.chartboost.sdk.d
    protected com.chartboost.sdk.d.a a(Context context) {
        return new a(context);
    }

    @Override // com.chartboost.sdk.impl.af, com.chartboost.sdk.d
    public boolean a(com.chartboost.sdk.Libraries.e.a aVar) {
        if (!super.a(aVar)) {
            return false;
        }
        if (this.d.b("ad-portrait")) {
            this.h = false;
        }
        if (this.d.b("ad-landscape")) {
            this.i = false;
        }
        this.k.a("ad-landscape");
        this.j.a("ad-portrait");
        return true;
    }

    @Override // com.chartboost.sdk.impl.af, com.chartboost.sdk.d
    public void d() {
        super.d();
        this.k.d();
        this.j.d();
        this.k = null;
        this.j = null;
    }
}
