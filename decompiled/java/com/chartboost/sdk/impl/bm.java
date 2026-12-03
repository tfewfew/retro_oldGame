package com.chartboost.sdk.impl;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.chartboost.sdk.CBPreferences;

/* JADX INFO: loaded from: classes.dex */
public final class bm extends LinearLayout implements bn.a {
    private TextView a;
    private bp b;
    private bo c;

    public bm(Context context) {
        super(context);
        a(context);
    }

    private void a(Context context) {
        setGravity(17);
        this.a = new TextView(getContext());
        this.a.setTextColor(-1);
        this.a.setTextSize(2, 16.0f);
        this.a.setTypeface(null, 1);
        this.a.setText("Loading...");
        this.a.setGravity(17);
        this.b = new bp(context, this.a);
        this.c = new bo(getContext());
        addView(this.b);
        addView(this.c);
        a();
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public void a() {
        removeView(this.b);
        removeView(this.c);
        float f = getContext().getResources().getDisplayMetrics().density;
        int iRound = Math.round(20.0f * f);
        switch (CBPreferences.getInstance().getForcedOrientationDifference()) {
            case ANGLE_90:
                setOrientation(0);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(Math.round(f * 32.0f), -1);
                layoutParams.setMargins(iRound, iRound, 0, iRound);
                addView(this.c, layoutParams);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -1);
                layoutParams2.setMargins(iRound, iRound, iRound, iRound);
                addView(this.b, layoutParams2);
                break;
            case ANGLE_180:
                setOrientation(1);
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, Math.round(f * 32.0f));
                layoutParams3.setMargins(iRound, iRound, iRound, 0);
                addView(this.c, layoutParams3);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.setMargins(iRound, iRound, iRound, iRound);
                addView(this.b, layoutParams4);
                break;
            case ANGLE_270:
                setOrientation(0);
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, -1);
                layoutParams5.setMargins(iRound, iRound, 0, iRound);
                addView(this.b, layoutParams5);
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(Math.round(f * 32.0f), -1);
                layoutParams6.setMargins(iRound, iRound, iRound, iRound);
                addView(this.c, layoutParams6);
                break;
            default:
                setOrientation(1);
                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams7.setMargins(iRound, iRound, iRound, 0);
                addView(this.b, layoutParams7);
                LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, Math.round(f * 32.0f));
                layoutParams8.setMargins(iRound, iRound, iRound, iRound);
                addView(this.c, layoutParams8);
                break;
        }
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public View b() {
        return this;
    }
}
