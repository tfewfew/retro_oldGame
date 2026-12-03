package com.mediav.ads.sdk.model;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class c {
    private static String ERROR = "exception";
    private static String KEY = "error";
    private long N;

    public c() {
    }

    private c(Context context) {
        this.N = 3145728L;
        try {
            Class.forName("android.net.http.HttpResponseCache").getMethod("install", File.class, Long.TYPE).invoke(null, new File(context.getCacheDir(), "http"), Long.valueOf(this.N));
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.o("注册缓存失败");
        }
    }

    private static void a(Context context, String str) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("exception", 0).edit();
        editorEdit.putString("error", str);
        editorEdit.commit();
    }
}
