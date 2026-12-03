package com.chartboost.sdk.impl;

import android.content.Context;
import android.os.Bundle;
import android.support.v4.view.ViewCompat;
import android.text.TextUtils;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.chartboost.sdk.Libraries.CBUtility;
import com.google.android.gms.plus.PlusShare;

/* JADX INFO: loaded from: classes.dex */
public class ap extends an implements at.b {
    public au b;
    private ar c;
    private TextView d;

    public ap(Context context) {
        super(context);
        this.c = new ar(context);
        this.b = new au(context);
        this.d = new TextView(context);
        this.d.setTypeface(null, 1);
        this.d.setTextSize(2, 16.0f);
        this.d.setShadowLayer(1.0f, 1.0f, 1.0f, -1);
        this.d.setBackgroundColor(0);
        this.d.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.d.setEllipsize(TextUtils.TruncateAt.END);
        setBackgroundColor(-3355444);
        setFocusable(false);
        addView(this.c);
        addView(this.d);
        addView(this.b);
    }

    @Override // com.chartboost.sdk.impl.at.b
    public void a(com.chartboost.sdk.Libraries.e.a aVar, int i) {
        this.d.setText(aVar.a("name").d("Unknown App"));
        String strE = aVar.e("deep-text");
        if (!TextUtils.isEmpty(strE)) {
            this.b.setText(strE);
        } else {
            this.b.setText(aVar.a("text").d("VIEW"));
        }
        com.chartboost.sdk.Libraries.e.a aVarA = aVar.a("assets").a("icon");
        if (aVarA.c()) {
            Bundle bundle = new Bundle();
            bundle.putInt("index", i);
            bb.a().a(aVarA.e(PlusShare.KEY_CALL_TO_ACTION_URL), aVarA.e("checksum"), null, this.c, bundle);
        }
        b();
    }

    protected void b() {
        int iA = CBUtility.a(50, getContext());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iA, iA);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -1);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        int iA2 = CBUtility.a(10, getContext());
        layoutParams.setMargins(iA2, iA2, iA2, iA2);
        layoutParams2.setMargins(iA2, iA2, iA2, iA2);
        layoutParams3.setMargins(iA2, iA2, iA2, iA2);
        layoutParams2.weight = 1.0f;
        this.d.setGravity(16);
        layoutParams3.gravity = 16;
        this.c.setLayoutParams(layoutParams);
        this.c.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.d.setLayoutParams(layoutParams2);
        this.b.setLayoutParams(layoutParams3);
    }

    @Override // com.chartboost.sdk.impl.at.b
    public int a() {
        return CBUtility.a(70, getContext());
    }
}
