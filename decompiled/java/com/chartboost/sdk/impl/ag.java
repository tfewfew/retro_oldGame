package com.chartboost.sdk.impl;

import android.content.Context;
import android.util.FloatMath;
import android.view.MotionEvent;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class ag extends LinearLayout implements bn.a {
    private RelativeLayout a;
    private bg b;
    private bh c;
    private TextView d;
    private TextView e;
    private ae f;

    public ag(Context context, ae aeVar) {
        super(context);
        this.f = aeVar;
        a(context);
    }

    private void a(Context context) {
        Context context2 = getContext();
        int iRound = Math.round(getContext().getResources().getDisplayMetrics().density * 8.0f);
        setGravity(1);
        setOrientation(1);
        this.a = new RelativeLayout(context2);
        this.b = new bg(context2);
        this.b.setPadding(iRound, iRound, iRound, iRound);
        if (this.f.u.e()) {
            this.b.a(this.f.u);
        }
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(9);
        this.c = new bh(context2) { // from class: com.chartboost.sdk.impl.ag.1
            @Override // com.chartboost.sdk.impl.bh
            protected void a(MotionEvent motionEvent) {
                ag.this.f.e().h();
            }
        };
        this.c.setPadding(iRound, iRound, iRound, iRound);
        if (this.f.v.e()) {
            this.c.a(this.f.v);
        }
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams2.addRule(11);
        this.a.addView(this.b, layoutParams);
        this.a.addView(this.c, layoutParams2);
        this.d = new TextView(getContext());
        this.d.setTextColor(-15264491);
        this.d.setTypeface(null, 1);
        this.d.setGravity(17);
        this.d.setPadding(iRound, 0, iRound, iRound);
        this.e = new TextView(getContext());
        this.e.setTextColor(-15264491);
        this.e.setTypeface(null, 1);
        this.e.setGravity(17);
        this.e.setPadding(iRound, 0, iRound, iRound);
        addView(this.a);
        addView(this.d);
        addView(this.e);
        a();
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public void a() {
        this.d.setTextSize(2, 18.0f * FloatMath.sqrt(this.f.E));
        this.e.setTextSize(2, 16.0f * FloatMath.sqrt(this.f.E));
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public View b() {
        return this;
    }

    public void a(String str, String str2) {
        this.d.setText(str);
        this.e.setText(str2);
    }
}
