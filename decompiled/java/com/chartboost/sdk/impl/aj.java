package com.chartboost.sdk.impl;

import android.content.Context;
import android.view.View;
import android.view.animation.TranslateAnimation;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.chartboost.sdk.Libraries.CBUtility;

/* JADX INFO: loaded from: classes.dex */
public final class aj extends RelativeLayout implements bn.a {
    private ak a;
    private LinearLayout b;
    private bg c;
    private TextView d;
    private ae e;
    private a f;

    public enum a {
        TOP,
        BOTTOM,
        LEFT,
        RIGHT
    }

    public aj(Context context, ae aeVar) {
        super(context);
        this.e = aeVar;
        this.f = a.BOTTOM;
        a(context);
    }

    public void a(a aVar) {
        if (aVar == null) {
            throw new IllegalArgumentException("the given side cannot be null");
        }
        this.f = aVar;
        RelativeLayout.LayoutParams layoutParams = null;
        setClickable(false);
        switch (this.f) {
            case TOP:
                layoutParams = new RelativeLayout.LayoutParams(-1, CBUtility.a(48, getContext()));
                layoutParams.addRule(10);
                this.a.b(1);
                break;
            case BOTTOM:
                layoutParams = new RelativeLayout.LayoutParams(-1, CBUtility.a(48, getContext()));
                layoutParams.addRule(12);
                this.a.b(4);
                break;
            case LEFT:
                layoutParams = new RelativeLayout.LayoutParams(CBUtility.a(48, getContext()), -1);
                layoutParams.addRule(9);
                this.a.b(8);
                break;
            case RIGHT:
                layoutParams = new RelativeLayout.LayoutParams(CBUtility.a(48, getContext()), -1);
                layoutParams.addRule(11);
                this.a.b(2);
                break;
        }
        setLayoutParams(layoutParams);
    }

    private void a(Context context) {
        Context context2 = getContext();
        int iRound = Math.round(getContext().getResources().getDisplayMetrics().density * 8.0f);
        setGravity(17);
        this.a = new ak(context2);
        this.a.a(-1);
        this.a.setBackgroundColor(-855638017);
        addView(this.a, new RelativeLayout.LayoutParams(-1, -1));
        this.b = new LinearLayout(context2);
        this.b.setOrientation(0);
        this.b.setGravity(17);
        int iA = CBUtility.a(36, context2);
        this.c = new bg(context2);
        this.c.setPadding(iRound, iRound, iRound, iRound);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iA, iA);
        this.c.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.d = new TextView(getContext());
        this.d.setPadding(iRound / 2, iRound, iRound, iRound);
        this.d.setTextColor(-15264491);
        this.d.setTextSize(2, 13.0f);
        this.d.setTypeface(null, 1);
        this.d.setGravity(17);
        this.b.addView(this.c, layoutParams);
        this.b.addView(this.d, new LinearLayout.LayoutParams(-2, -1));
        addView(this.b, new RelativeLayout.LayoutParams(-1, -1));
        a();
    }

    public void a(com.chartboost.sdk.Libraries.i iVar) {
        this.c.a(iVar);
        this.c.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
    }

    public void a(String str) {
        this.d.setText(str);
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public void a() {
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public View b() {
        return this;
    }

    public void a(boolean z) {
        a(z, 510L);
    }

    private void a(final boolean z, long j) {
        TranslateAnimation translateAnimation;
        this.e.y = z;
        if (z && getVisibility() == 0) {
            return;
        }
        if (z || getVisibility() != 8) {
            Runnable runnable = new Runnable() { // from class: com.chartboost.sdk.impl.aj.1
                @Override // java.lang.Runnable
                public void run() {
                    if (!z) {
                        aj.this.setVisibility(8);
                        aj.this.clearAnimation();
                    }
                    aj.this.e.g.remove(this);
                }
            };
            if (z) {
                setVisibility(0);
            }
            float fB = CBUtility.b(48, getContext());
            switch (this.f) {
                case TOP:
                    translateAnimation = new TranslateAnimation(0.0f, 0.0f, z ? -fB : 0.0f, z ? 0.0f : -fB);
                    break;
                case BOTTOM:
                    float f = z ? fB : 0.0f;
                    if (z) {
                        fB = 0.0f;
                    }
                    translateAnimation = new TranslateAnimation(0.0f, 0.0f, f, fB);
                    break;
                case LEFT:
                    translateAnimation = new TranslateAnimation(z ? -fB : 0.0f, z ? 0.0f : -fB, 0.0f, 0.0f);
                    break;
                case RIGHT:
                    float f2 = z ? fB : 0.0f;
                    if (z) {
                        fB = 0.0f;
                    }
                    translateAnimation = new TranslateAnimation(f2, fB, 0.0f, 0.0f);
                    break;
                default:
                    translateAnimation = null;
                    break;
            }
            translateAnimation.setDuration(j);
            translateAnimation.setFillAfter(!z);
            startAnimation(translateAnimation);
            this.e.g.add(runnable);
            com.chartboost.sdk.d.a.postDelayed(runnable, j);
        }
    }
}
