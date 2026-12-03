package com.chartboost.sdk.Tracking;

import android.content.SharedPreferences;
import android.text.TextUtils;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Chartboost;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBUtility;
import com.chartboost.sdk.Libraries.b;
import com.chartboost.sdk.Libraries.c;
import com.chartboost.sdk.Libraries.e;
import com.chartboost.sdk.Libraries.f;
import com.chartboost.sdk.Libraries.g;
import com.chartboost.sdk.Model.CBError;
import com.chartboost.sdk.impl.av;
import com.chartboost.sdk.impl.az;
import com.chartboost.sdk.impl.k;
import com.google.android.gms.tagmanager.DataLayer;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static a i;
    private String b;
    private long e;
    private long f;
    private static final String a = a.class.getSimpleName();
    private static boolean j = false;
    private long g = System.currentTimeMillis();
    private String c = p();
    private JSONArray d = new JSONArray();
    private g h = new g("CBSessionDirectory", false);

    private a() {
    }

    public static a a() {
        if (i == null) {
            synchronized (Chartboost.class) {
                if (i == null) {
                    i = new a();
                }
            }
        }
        return i;
    }

    public static void b() {
        a("start");
        a("did-become-active");
    }

    public static void a(String str) {
        if (i != null) {
            i.a("session", str, (String) null, (String) null, (String) null, (String) null, "session");
        }
    }

    public void c() {
        a(false);
    }

    public void a(boolean z) {
        if (i != null) {
            e.a aVarA = e.a.a();
            try {
                aVarA.a("complete", Boolean.valueOf(z));
                i.a("session", "end", null, null, null, null, aVarA.e(), "session");
                a("did-become-active");
            } catch (Exception e) {
                CBLogging.b(a, "error creating json", e);
            }
        }
    }

    public static void a(String str, String str2, boolean z) {
        if (i != null) {
            i.a("ad-get", str, str2, b(z), "single", (String) null, "system");
        }
    }

    public static void b(String str, String str2, boolean z) {
        if (i != null) {
            i.a("ad-loaded", str, str2, b(z), (String) null, (String) null, "system");
        }
    }

    public static void a(String str, String str2, String str3) {
        if (i != null) {
            i.a("ad-show", str, str2, str3, (String) null, (String) null, "system");
        }
    }

    public static void b(String str, String str2, String str3) {
        if (i != null) {
            i.a("ad-click", str, str2, str3, (String) null, (String) null, "system");
        }
    }

    public static void a(String str, String str2, String str3, int i2) {
        if (i != null) {
            i.a("ad-click", str, str2, str3, a(i2), (String) null, "system");
        }
    }

    public static void c(String str, String str2, String str3) {
        if (i != null) {
            i.a("ad-close", str, str2, str3, (String) null, (String) null, "system");
        }
    }

    public static void a(String str, String str2, CBError.CBImpressionError cBImpressionError) {
        if (i != null) {
            i.a("ad-error", str, str2, cBImpressionError != null ? cBImpressionError.toString() : "", (String) null, (String) null, "system");
        }
    }

    public static void d() {
        if (i != null) {
            i.a("video-prefetcher", "begin", (String) null, (String) null, (String) null, (String) null, "system");
        }
    }

    public static void e() {
        if (i != null) {
            i.a("video-prefetcher", (String) null, (String) null, (String) null, (String) null, (String) null, "system");
        }
    }

    public static void a(String str, String str2) {
        if (i != null) {
            i.a("start", str, str2, (String) null, (String) null, (String) null, "system");
        }
    }

    public static void a(String str, String str2, String str3, String str4) {
        if (i != null) {
            i.a("failure", str, str2, str3, str4, (String) null, "system");
        }
    }

    public static void d(String str, String str2, String str3) {
        if (i != null) {
            i.a("success", str, str2, str3, (String) null, (String) null, "system");
        }
    }

    public static void e(String str, String str2, String str3) {
        if (i != null) {
            i.a(str, str2, str3, (String) null, (String) null, (String) null, "system");
        }
    }

    public static void b(String str, String str2) {
        if (i != null) {
            i.a("confirmation-show", str, str2, (String) null, (String) null, (String) null, "system");
        }
    }

    public static void c(String str, String str2, boolean z) {
        if (i != null) {
            i.a("confirmation-dismiss", str, str2, b(z), (String) null, (String) null, "system");
        }
    }

    public static void c(String str, String str2) {
        if (i != null) {
            i.a("replay", str, str2, (String) null, (String) null, (String) null, "system");
        }
    }

    public static void a(String str, String str2, int i2) {
        if (i != null) {
            i.a("playback-start", str, str2, a(i2), (String) null, (String) null, "system");
        }
    }

    public static void d(String str, String str2) {
        if (i != null) {
            i.a("playback-stop", str, str2, (String) null, (String) null, (String) null, "system");
        }
    }

    public static void b(String str, String str2, int i2) {
        if (i != null) {
            i.a("close-show", str, str2, a(i2), (String) null, (String) null, "system");
        }
    }

    public static void d(String str, String str2, boolean z) {
        if (i != null) {
            i.a("controls-toggle", str, str2, b(z), (String) null, (String) null, "system");
        }
    }

    public static void a(String str, String str2, String str3, int i2, int i3) {
        if (i != null) {
            i.a("install-click", str, str3, str2, a(i2), a(i3), "system");
        }
    }

    public static void a(String str, String str2, String str3, String str4, String str5, String str6, JSONObject jSONObject) {
        if (i != null) {
            i.a(str, str2, str3, str4, str5, str6, jSONObject, "system");
        }
    }

    public void a(String str, String str2, String str3, String str4, String str5, String str6, String str7) {
        if (i != null) {
            i.a(str, str2, str3, str4, str5, str6, new JSONObject(), str7);
        }
    }

    public void a(String str, String str2, String str3, String str4, String str5, String str6, JSONObject jSONObject, String str7) {
        JSONObject trackingLevels = CBPreferences.getInstance().getTrackingLevels();
        JSONObject jSONObject2 = new JSONObject();
        if (trackingLevels != null && trackingLevels.optBoolean(str7)) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            long j2 = jCurrentTimeMillis - this.e;
            long j3 = jCurrentTimeMillis - this.g;
            try {
                jSONObject2.put(DataLayer.EVENT_KEY, a((Object) str));
                jSONObject2.put("kingdom", a((Object) str2));
                jSONObject2.put("phylum", a((Object) str3));
                jSONObject2.put("class", a((Object) str4));
                jSONObject2.put("family", a((Object) str5));
                jSONObject2.put("genus", a((Object) str6));
                jSONObject2.put("meta", a(jSONObject));
                jSONObject2.put("clientTimestamp", System.currentTimeMillis() / 1000);
                jSONObject2.put("session_id", l());
                jSONObject2.put("totalSessionTime", j2 / 1000);
                jSONObject2.put("currentSessionTime", j3 / 1000);
            } catch (JSONException e) {
                CBLogging.b(a, "error creating json", e);
            }
            synchronized (this) {
                this.d.put(jSONObject2);
                e.a aVarA = e.a.a();
                aVarA.a("events", this.d);
                CBLogging.a(a, "###Writing" + a((Object) str) + "to tracking cache dir");
                this.h.a(this.c, e.a.a((Object) aVarA));
                k();
                if (f()) {
                    CBLogging.a(a, "### Got enough track events sending to server...");
                    this.c = p();
                    this.d = new JSONArray();
                    az.a(Chartboost.sharedChartboost().getContext()).d();
                }
            }
        }
    }

    public boolean f() {
        return this.d != null && this.d.length() >= 50;
    }

    public String g() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("startTime", System.currentTimeMillis());
            jSONObject.put("deviceID", c.e());
            return b.b(jSONObject.toString().getBytes());
        } catch (JSONException e) {
            String string = new Long(System.currentTimeMillis()).toString();
            CBLogging.b(a, "error json", e);
            return string;
        }
    }

    public void h() {
        e.a aVarA = this.h.a("cb_previous_session_info");
        if (aVarA != null) {
            this.f = aVarA.h("timestamp");
            this.e = aVarA.h("start_timestamp");
            this.b = aVarA.e("session_id");
            if (System.currentTimeMillis() - this.f <= 180000) {
                if (!TextUtils.isEmpty(this.b)) {
                    k();
                    j = false;
                    return;
                }
            } else {
                a(true);
            }
        }
        j();
        j = true;
    }

    public static boolean i() {
        return j;
    }

    public void j() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        this.e = jCurrentTimeMillis;
        this.f = jCurrentTimeMillis;
        this.b = g();
        a(jCurrentTimeMillis, jCurrentTimeMillis);
        SharedPreferences sharedPreferencesA = CBUtility.a();
        int i2 = sharedPreferencesA.getInt("cbPrefSessionCount", 0) + 1;
        SharedPreferences.Editor editorEdit = sharedPreferencesA.edit();
        editorEdit.putInt("cbPrefSessionCount", i2);
        editorEdit.commit();
    }

    public void k() {
        a(this.e, System.currentTimeMillis());
    }

    public void a(long j2, long j3) {
        e.a aVarA = e.a.a();
        aVarA.a("start_timestamp", Long.valueOf(j2));
        aVarA.a("timestamp", Long.valueOf(j3));
        aVarA.a("session_id", this.b);
        this.h.a("cb_previous_session_info", aVarA);
    }

    public av a(e.a aVar) {
        av avVar = new av("/api/track", "https://live.chartboost.com", a.class.getSimpleName());
        avVar.a("track", aVar);
        avVar.a(f.a(f.a("status", com.chartboost.sdk.Libraries.a.a)));
        avVar.a(k.a.LOW);
        return avVar;
    }

    public String toString() {
        return "Session [ startTime: " + o() + " sessionEvents: " + n() + " ]";
    }

    public String l() {
        return this.b;
    }

    public g m() {
        return this.h;
    }

    public JSONArray n() {
        return this.d;
    }

    public long o() {
        return this.e;
    }

    public String p() {
        return new Long(System.currentTimeMillis()).toString();
    }

    public static String b(boolean z) {
        return z ? "1" : "0";
    }

    public static String a(int i2) {
        return new Integer(i2).toString();
    }

    private static Object a(Object obj) {
        return obj != null ? obj : "";
    }

    public boolean b(String str) {
        if (TextUtils.isEmpty(str)) {
            return true;
        }
        return str.equals("cb_previous_session_info");
    }
}
