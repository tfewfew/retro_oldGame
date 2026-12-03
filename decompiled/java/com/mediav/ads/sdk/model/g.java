package com.mediav.ads.sdk.model;

import android.os.Handler;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class g implements Runnable {
    private /* synthetic */ d Q;
    private String[] R;
    private Handler handler;

    public g(d dVar, String[] strArr, Handler handler) {
        this.handler = null;
        this.R = null;
        this.handler = handler;
        this.R = strArr;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject = new JSONObject();
            for (String str : this.R) {
                jSONArray.put(new JSONObject(str));
            }
            jSONObject.put("info", jSONArray);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("os", com.mediav.ads.sdk.e.f.ae());
            jSONObject2.put("imei", com.mediav.ads.sdk.e.f.ai());
            jSONObject2.put("imsi", com.mediav.ads.sdk.e.f.aj());
            jSONObject2.put("mac", com.mediav.ads.sdk.e.f.ad());
            jSONObject2.put("model", com.mediav.ads.sdk.e.f.ak());
            jSONObject2.put("appv", com.mediav.ads.sdk.e.f.ac());
            jSONObject2.put("appname", com.mediav.ads.sdk.e.f.ab());
            jSONObject2.put("apppkg", com.mediav.ads.sdk.e.f.aa());
            jSONObject2.put("loc", com.mediav.ads.sdk.c.d.aO);
            jSONObject2.put("sdkv", "1.3");
            jSONObject.put("deviceinfo", jSONObject2);
            HashMap map = new HashMap();
            map.put("crash", jSONObject.toString());
            com.mediav.ads.sdk.adcore.f.a("http://mvp.mediav.com/t?type=13", map, this.handler, com.mediav.ads.sdk.c.b.ax);
        } catch (Exception e) {
        }
    }
}
