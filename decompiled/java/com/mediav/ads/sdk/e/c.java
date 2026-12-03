package com.mediav.ads.sdk.e;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    private static final String TAG = "MEDIAV";

    private c() {
    }

    private static void a(Exception exc) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            exc.printStackTrace();
        }
    }

    private static void a(String str, String str2) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            Log.i(str, str2);
        }
    }

    private static void b(String str, String str2) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            Log.d(str, str2);
        }
    }

    private static void c(String str, String str2) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            Log.w(str, str2);
        }
    }

    private static void d(String str, String str2) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            Log.e(str, str2);
        }
    }

    public static void n(String str) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            Log.i(TAG, str);
        }
    }

    public static void o(String str) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            Log.d(TAG, str);
        }
    }

    public static void p(String str) {
        if (com.mediav.ads.sdk.c.e.aT.booleanValue()) {
            Log.e(TAG, str);
        }
    }
}
