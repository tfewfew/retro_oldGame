package com.mediav.ads.sdk.d;

import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static Handler handler = new b();

    public a(String str, c cVar) {
        new Thread(new i(str, handler, cVar)).start();
    }
}
