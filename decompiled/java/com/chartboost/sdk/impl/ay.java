package com.chartboost.sdk.impl;

import android.app.Activity;
import android.content.Context;
import android.graphics.Rect;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.view.Display;
import android.view.WindowManager;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Chartboost;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBUtility;
import com.chartboost.sdk.Model.CBError;
import java.io.UnsupportedEncodingException;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.apache.http.entity.StringEntity;
import org.apache.http.message.BasicHeader;

/* JADX INFO: loaded from: classes.dex */
public abstract class ay {
    protected static com.chartboost.sdk.Libraries.e.a h = null;
    protected String a;
    protected String b;
    protected com.chartboost.sdk.Libraries.e.a c;
    protected Map<String, Object> d;
    protected Map<String, Object> e;
    protected Object f;
    protected c i;
    protected String o;
    protected String p;
    protected boolean k = false;
    protected boolean l = false;
    protected com.chartboost.sdk.Libraries.f.a m = null;
    protected boolean s = false;
    protected boolean t = true;
    protected k.a u = k.a.NORMAL;
    protected String g = "POST";
    protected CBPreferences n = CBPreferences.getInstance();
    protected az q = az.a(Chartboost.sharedChartboost().getContext());
    protected boolean j = false;
    protected int r = 0;

    public static abstract class b implements c {
    }

    public interface c {
        void a(com.chartboost.sdk.Libraries.e.a aVar, ay ayVar, i iVar);

        void a(ay ayVar, CBError cBError, i iVar);
    }

    public ay(String str, String str2, String str3) {
        this.a = str;
        this.o = str2;
        this.p = str3;
    }

    protected void b() {
        if (this.e == null) {
            this.e = new HashMap();
        }
        this.e.put("Accept", "application/json");
        this.e.put("X-Chartboost-Client", com.chartboost.sdk.Libraries.a.a(this.n));
        this.e.put("X-Chartboost-API", "3.4.0");
        this.e.put("X-Chartboost-Client", com.chartboost.sdk.Libraries.a.a(this.n));
        try {
            if (g() != null) {
                if (this.f == null) {
                    this.f = new HashMap();
                }
                StringEntity stringEntity = new StringEntity(g().toString());
                stringEntity.setContentType(new BasicHeader("Content-Type", "application/json"));
                this.f = stringEntity;
            }
        } catch (UnsupportedEncodingException e) {
            CBLogging.b("CBRequest", "error setting up http headers", e);
        }
    }

    public void a(String str, Object obj) {
        if (this.c == null) {
            this.c = com.chartboost.sdk.Libraries.e.a.a();
        }
        this.c.a(str, obj);
    }

    public void a(String str, String str2) {
        if (this.e == null) {
            this.e = new HashMap();
        }
        this.e.put(str, str2);
    }

    public void a(com.chartboost.sdk.Libraries.e.a aVar, String str) {
        if (aVar != null && aVar.c(str)) {
            a(str, (Object) aVar.e(str));
        }
    }

    protected void a(Context context) {
        String strSubstring;
        String strSubstring2 = null;
        a("app", (Object) CBPreferences.getInstance().getAppID());
        if ("sdk".equals(Build.PRODUCT)) {
            a("model", (Object) "Android Simulator");
        } else {
            a("model", (Object) Build.MODEL);
        }
        a("device_type", (Object) (Build.MANUFACTURER + " " + Build.MODEL));
        a("os", (Object) ("Android " + Build.VERSION.RELEASE));
        a("country", (Object) Locale.getDefault().getCountry());
        a("language", (Object) Locale.getDefault().getLanguage());
        a("sdk", (Object) "4.1.1");
        a("timestamp", (Object) String.valueOf(Long.valueOf(new Date().getTime() / 1000).intValue()));
        a("session", Integer.valueOf(CBUtility.a().getInt("cbPrefSessionCount", 0)));
        int iOrdinal = ax.a().b().ordinal();
        if (iOrdinal != ax.b.CONNECTION_ERROR.ordinal()) {
            a("reachability", Integer.valueOf(iOrdinal));
        }
        b(context);
        a("scale", (Object) ("" + context.getResources().getDisplayMetrics().density));
        try {
            String packageName = context.getPackageName();
            a("bundle", (Object) context.getPackageManager().getPackageInfo(packageName, 128).versionName);
            a("bundle_id", (Object) packageName);
        } catch (Exception e) {
            CBLogging.b("CBRequest", "Exception raised getting package mager object", e);
        }
        if (h == null) {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager.getPhoneType() != 0) {
                String simOperator = telephonyManager.getSimOperator();
                if (TextUtils.isEmpty(simOperator)) {
                    strSubstring = null;
                } else {
                    strSubstring = simOperator.substring(0, 3);
                    strSubstring2 = simOperator.substring(3);
                }
                h = com.chartboost.sdk.Libraries.e.a(com.chartboost.sdk.Libraries.e.a("carrier-name", telephonyManager.getSimOperatorName()), com.chartboost.sdk.Libraries.e.a("mobile-country-code", strSubstring), com.chartboost.sdk.Libraries.e.a("mobile-network-code", strSubstring2), com.chartboost.sdk.Libraries.e.a("iso-country-code", telephonyManager.getNetworkCountryIso()), com.chartboost.sdk.Libraries.e.a("phone-type", Integer.valueOf(telephonyManager.getPhoneType())));
            } else {
                h = com.chartboost.sdk.Libraries.e.a.a();
            }
        }
        a("carrier", h);
        a("jb", Boolean.valueOf(com.chartboost.sdk.Libraries.k.a));
        a("custom-id", (Object) CBPreferences.getInstance().getCustomID());
    }

    public void c() {
        a("identity", (Object) com.chartboost.sdk.Libraries.c.b());
        com.chartboost.sdk.Libraries.c.a aVarC = com.chartboost.sdk.Libraries.c.c();
        if (aVarC.b()) {
            a("tracking", Integer.valueOf(aVarC.a()));
        }
    }

    public void d() {
        String appID = this.n.getAppID();
        String strB = com.chartboost.sdk.Libraries.b.b(com.chartboost.sdk.Libraries.b.a(String.format(Locale.US, "%s %s\n%s\n%s", this.g, e(), this.n.getAppSignature(), f()).getBytes()));
        a("X-Chartboost-App", appID);
        a("X-Chartboost-Signature", strB);
    }

    public String e() {
        String str = this.a == null ? "/" : this.a;
        return (str.startsWith("/") ? "" : "/") + str + CBUtility.a(this.d);
    }

    public String f() {
        return this.c.toString();
    }

    public void b(Context context) {
        Exception exc;
        int i;
        int i2;
        int iHeight;
        int i3 = 0;
        if (this.c == null || !this.c.a("w").c() || !this.c.a("h").c()) {
            try {
                if (context instanceof Activity) {
                    Rect rect = new Rect();
                    ((Activity) context).getWindow().getDecorView().getWindowVisibleDisplayFrame(rect);
                    if (Build.VERSION.SDK_INT < 9) {
                        rect.top = 0;
                    }
                    int iWidth = rect.width();
                    try {
                        iHeight = rect.height();
                        i3 = iWidth;
                    } catch (Exception e) {
                        i = iWidth;
                        exc = e;
                        CBLogging.c("CBRequest", "Exception getting activity size", exc);
                        i2 = i;
                    }
                } else {
                    iHeight = 0;
                }
                i2 = i3;
                i3 = iHeight;
            } catch (Exception e2) {
                exc = e2;
                i = 0;
            }
            Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
            int width = defaultDisplay.getWidth();
            if (i2 <= 0 || i2 > width) {
                i2 = width;
            }
            int height = defaultDisplay.getHeight();
            if (i3 <= 0 || i3 > height) {
                i3 = height;
            }
            a("w", (Object) ("" + i2));
            a("h", (Object) ("" + i3));
        }
    }

    public com.chartboost.sdk.Libraries.e.a g() {
        return this.c;
    }

    public Map<String, Object> h() {
        return this.e;
    }

    public void a(boolean z) {
        this.l = z;
    }

    public com.chartboost.sdk.Libraries.f.a i() {
        return this.m;
    }

    public void b(boolean z) {
        this.s = z;
    }

    public void a(com.chartboost.sdk.Libraries.f.a aVar) {
        if (!com.chartboost.sdk.Libraries.f.c(aVar)) {
            throw new IllegalArgumentException("Validation predicate must be a dictionary style -- either VDictionary, VDictionaryExact, VDictionaryWithValues, or just a list of KV pairs.");
        }
        this.m = aVar;
    }

    public void a(com.chartboost.sdk.Libraries.f.k... kVarArr) {
        this.m = com.chartboost.sdk.Libraries.f.a(kVarArr);
    }

    public void a(String str) {
        this.b = str;
    }

    public void a(k.a aVar) {
        this.u = aVar;
    }

    public static abstract class d implements c {
        @Override // com.chartboost.sdk.impl.ay.c
        public void a(ay ayVar, CBError cBError, i iVar) {
        }
    }

    protected static class a implements c {
        private d a;
        private b b;

        public a(d dVar, b bVar) {
            this.a = dVar;
            this.b = bVar;
        }

        @Override // com.chartboost.sdk.impl.ay.c
        public void a(com.chartboost.sdk.Libraries.e.a aVar, ay ayVar, i iVar) {
            if (this.a != null) {
                this.a.a(aVar, ayVar, iVar);
            }
        }

        @Override // com.chartboost.sdk.impl.ay.c
        public void a(ay ayVar, CBError cBError, i iVar) {
            if (this.b != null) {
                this.b.a(ayVar, cBError, iVar);
            }
        }
    }

    public void j() {
        a((d) null, (b) null);
    }

    public void a(c cVar) {
        b();
        this.i = cVar;
        this.k = true;
        this.q.a(this, this.i);
    }

    public void a(d dVar, b bVar) {
        b();
        this.k = true;
        this.i = new a(dVar, bVar);
        this.q.a(this, this.i);
    }
}
