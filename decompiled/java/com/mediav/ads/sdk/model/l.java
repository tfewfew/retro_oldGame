package com.mediav.ads.sdk.model;

import android.content.Context;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class l {
    private static Handler handler = new m();

    public l(Context context) {
        new Thread(new n(this, context, handler)).start();
    }
}
