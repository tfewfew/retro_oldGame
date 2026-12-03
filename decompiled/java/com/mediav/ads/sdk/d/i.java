package com.mediav.ads.sdk.d;

import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Message;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
final class i implements Runnable {
    private static /* synthetic */ int[] C;
    private c bn;
    private String c;
    private Handler handler;

    public i(String str, Handler handler, c cVar) {
        this.c = null;
        this.handler = null;
        this.bn = null;
        this.c = str;
        this.handler = handler;
        this.bn = cVar;
    }

    private static /* synthetic */ int[] k() {
        int[] iArr = C;
        if (iArr == null) {
            iArr = new int[com.mediav.ads.sdk.c.c.N().length];
            try {
                iArr[com.mediav.ads.sdk.c.c.IMAGE.ordinal()] = 2;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.c.MRAID.ordinal()] = 3;
            } catch (NoSuchFieldError e2) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.c.UNKOWN.ordinal()] = 1;
            } catch (NoSuchFieldError e3) {
            }
            C = iArr;
        }
        return iArr;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Message message = new Message();
        HashMap map = new HashMap();
        map.put("listener", this.bn);
        message.obj = map;
        String strB = com.mediav.ads.sdk.adcore.f.b(this.c);
        if (strB == null) {
            message.what = 0;
            this.handler.dispatchMessage(message);
        }
        com.mediav.ads.sdk.f.a aVarF = com.mediav.ads.sdk.model.a.f(strB);
        if (aVarF == null || aVarF.cB == null) {
            message.what = 0;
            this.handler.dispatchMessage(message);
            return;
        }
        switch (k()[aVarF.cA.ordinal()]) {
            case 1:
                message.what = 0;
                this.handler.dispatchMessage(message);
                break;
            case 2:
                Bitmap bitmapC = com.mediav.ads.sdk.adcore.f.c(aVarF.cB);
                if (bitmapC != null) {
                    aVarF.cC = bitmapC;
                    message.what = 1;
                    map.put("vo", aVarF);
                    this.handler.dispatchMessage(message);
                } else {
                    message.what = 0;
                    this.handler.dispatchMessage(message);
                }
                break;
            case 3:
                String strG = com.mediav.ads.sdk.model.a.g(aVarF.cB);
                if (strG != null) {
                    aVarF.cD = strG;
                    message.what = 1;
                    map.put("vo", aVarF);
                    this.handler.dispatchMessage(message);
                }
                break;
            default:
                message.what = 0;
                this.handler.dispatchMessage(message);
                break;
        }
    }
}
