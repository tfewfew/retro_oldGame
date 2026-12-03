package com.chartboost.sdk.impl;

import android.content.Context;
import android.os.Bundle;
import android.widget.LinearLayout;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Libraries.CBUtility;
import com.google.android.gms.plus.PlusShare;

/* JADX INFO: loaded from: classes.dex */
public class ao extends an implements at.b {
    private ar b;

    public ao(Context context) {
        super(context);
        this.b = new ar(context);
        addView(this.b, new LinearLayout.LayoutParams(-1, -1));
    }

    @Override // com.chartboost.sdk.impl.at.b
    public void a(com.chartboost.sdk.Libraries.e.a aVar, int i) {
        com.chartboost.sdk.Libraries.e.a aVarA = aVar.a("assets").a(CBPreferences.getInstance().getOrientation().isPortrait() ? "portrait" : "landscape");
        if (aVarA.c()) {
            Bundle bundle = new Bundle();
            bundle.putInt("index", i);
            bb.a().a(aVarA.e(PlusShare.KEY_CALL_TO_ACTION_URL), aVarA.e("checksum"), null, this.b, bundle);
        }
    }

    @Override // com.chartboost.sdk.impl.at.b
    public int a() {
        return CBUtility.a(110, getContext());
    }
}
