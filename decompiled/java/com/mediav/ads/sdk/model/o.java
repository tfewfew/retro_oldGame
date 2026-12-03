package com.mediav.ads.sdk.model;

import android.content.Context;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class o {
    private long N;

    /* JADX WARN: Multi-variable type inference failed */
    private o(Context context) {
        ((c) this).N = 3145728L;
        try {
            Class.forName("android.net.http.HttpResponseCache").getMethod("install", File.class, Long.TYPE).invoke(null, new File(context.getCacheDir(), "http"), Long.valueOf(((c) this).N));
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.o("注册缓存失败");
        }
    }
}
