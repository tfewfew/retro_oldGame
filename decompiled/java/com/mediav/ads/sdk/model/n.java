package com.mediav.ads.sdk.model;

import android.content.Context;
import android.os.Handler;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class n implements Runnable {
    private /* synthetic */ l al;
    private Handler handler;
    private Context j;

    public n(l lVar, Context context, Handler handler) {
        this.j = null;
        this.handler = null;
        this.j = context;
        this.handler = handler;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            ArrayList arrayListA = i.a(this.j);
            JSONObject jSONObject = new JSONObject();
            JSONArray jSONArray = new JSONArray();
            Iterator it = arrayListA.iterator();
            while (it.hasNext()) {
                jSONArray.put(((com.mediav.ads.sdk.f.c) it.next()).ay());
            }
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
            jSONObject2.put("ssid", com.mediav.ads.sdk.e.f.Z());
            jSONObject2.put("bssid", com.mediav.ads.sdk.e.f.Y());
            jSONObject.put("deviceinfo", jSONObject2);
            jSONObject.put("processinfo", jSONArray);
            long jCurrentTimeMillis = System.currentTimeMillis();
            String strE = com.mediav.ads.sdk.e.d.e(jSONObject.toString(), com.mediav.ads.sdk.e.d.r(com.mediav.ads.sdk.e.d.bA[(int) (jCurrentTimeMillis % 64)]));
            if (strE != null) {
                HashMap map = new HashMap();
                map.put("pinfo", strE);
                map.put("t", Long.toString(jCurrentTimeMillis));
                com.mediav.ads.sdk.adcore.f.a("http://mvp.mediav.com/t?type=14", map, this.handler, com.mediav.ads.sdk.c.b.aw);
            }
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p(e.getMessage());
        }
    }
}
