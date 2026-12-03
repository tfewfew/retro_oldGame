package com.chartboost.sdk;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.text.TextUtils;
import android.util.SparseBooleanArray;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBUtility;
import com.chartboost.sdk.Libraries.f;
import com.chartboost.sdk.Libraries.k;
import com.chartboost.sdk.Libraries.l;
import com.chartboost.sdk.Model.CBError;
import com.chartboost.sdk.impl.ab;
import com.chartboost.sdk.impl.as;
import com.chartboost.sdk.impl.av;
import com.chartboost.sdk.impl.ax;
import com.chartboost.sdk.impl.ay;
import com.chartboost.sdk.impl.az;
import com.chartboost.sdk.impl.bb;
import com.chartboost.sdk.impl.i;
import java.util.Locale;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class Chartboost {
    private static volatile Chartboost c = null;
    private static volatile boolean q = false;
    protected Handler b;
    private CBPreferences g;
    private ax h;
    private c o;
    private Context d = null;
    private CBImpressionActivity e = null;
    private com.chartboost.sdk.Model.a f = null;
    protected l a = null;
    private az i = null;
    private com.chartboost.sdk.impl.l j = null;
    private com.chartboost.sdk.Tracking.a k = null;
    private boolean l = false;
    private boolean m = false;
    private SparseBooleanArray n = new SparseBooleanArray();
    private boolean p = false;
    private Runnable r = new b();

    public interface CBAPIResponseCallback {
        void onFailure(CBError.CBImpressionError cBImpressionError);

        void onSuccess(JSONObject jSONObject);
    }

    public interface CBAgeGateConfirmation {
        void execute(boolean z);
    }

    public interface a {
        void a();
    }

    private Chartboost() {
        this.g = null;
        this.h = null;
        this.o = null;
        c = this;
        this.b = new Handler();
        this.h = ax.a();
        this.o = c.a(this);
        this.g = CBPreferences.getInstance();
    }

    public static Chartboost sharedChartboost() {
        if (c == null) {
            synchronized (Chartboost.class) {
                if (c == null) {
                    c = new Chartboost();
                }
            }
        }
        return c;
    }

    public CBPreferences getPreferences() {
        return this.g;
    }

    public void startSession() {
    }

    public Context getContext() {
        return this.d;
    }

    public static boolean isSessionStarted() {
        return q;
    }

    private static void a(boolean z) {
        q = z;
    }

    public void onCreate(Activity activity, String appId, String appSignature, ChartboostDelegate chartBoostDelegate) {
        a(activity, appId, appSignature, chartBoostDelegate);
    }

    private void a(Activity activity, String str, String str2, ChartboostDelegate chartboostDelegate) {
        a("onCreate()");
        if (this.a != null && !this.a.b(activity) && f()) {
            e(this.a);
            a(this.a, false);
        }
        this.b.removeCallbacks(this.r);
        this.a = l.a(activity);
        this.d = activity.getApplicationContext();
        if (!this.l) {
            this.h.a(this.d);
            this.l = true;
        }
        com.chartboost.sdk.Libraries.c.a();
        this.g.setAppID(str);
        this.g.setAppSignature(str2);
        this.g.setDelegate(chartboostDelegate);
        if (k.b) {
            k.a();
        }
        if (this.i == null) {
            this.i = az.a(this.d);
            this.j = this.i.a();
        }
    }

    private boolean f() {
        return a(this.a);
    }

    protected boolean a(l lVar) {
        Boolean boolValueOf;
        if (lVar == null || (boolValueOf = Boolean.valueOf(this.n.get(lVar.a()))) == null) {
            return false;
        }
        return boolValueOf.booleanValue();
    }

    private void a(Activity activity, boolean z) {
        if (activity != null) {
            a(activity.hashCode(), z);
        }
    }

    private void a(l lVar, boolean z) {
        if (lVar != null) {
            a(lVar.a(), z);
        }
    }

    private void a(int i, boolean z) {
        this.n.put(i, z);
    }

    private void b(l lVar, boolean z) {
    }

    protected c a() {
        if (c() == null) {
            return null;
        }
        return this.o;
    }

    public void onStart(Activity activity) {
        a("onStart()");
        this.b.removeCallbacks(this.r);
        if (this.a != null && !this.a.b(activity) && f()) {
            e(this.a);
            a(this.a, false);
        }
        a(activity, true);
        this.a = l.a(activity);
        this.d = activity.getApplicationContext();
        if (!this.g.getImpressionsUseActivities()) {
            a(activity);
        }
        this.h.b(this.d);
        this.j.a();
        this.i.e();
        g();
    }

    protected void a(Activity activity) {
        this.d = activity.getApplicationContext();
        if (!(activity instanceof CBImpressionActivity)) {
            this.a = l.a(activity);
            a(this.a, true);
        } else {
            g();
            a((CBImpressionActivity) activity);
        }
        this.b.removeCallbacks(this.r);
        if (activity != null && c(activity)) {
            b(l.a(activity), true);
            if (activity instanceof CBImpressionActivity) {
                this.p = false;
            }
            com.chartboost.sdk.a.a().a(activity, this.f);
            this.f = null;
        }
    }

    private void g() {
        if (this.d == null) {
            throw new IllegalStateException("The context must be set through the Chartboost method onCreate() before calling startSession().");
        }
        a(true);
        if (this.k == null) {
            this.k = com.chartboost.sdk.Tracking.a.a();
        }
        this.k.h();
        com.chartboost.sdk.Tracking.a.b();
        final boolean zI = com.chartboost.sdk.Tracking.a.i();
        this.g.a(new a() { // from class: com.chartboost.sdk.Chartboost.1
            @Override // com.chartboost.sdk.Chartboost.a
            public void a() {
                if (zI) {
                    av avVar = new av("api/install", null, "main");
                    avVar.b(Chartboost.c.getValidContext());
                    avVar.a(true);
                    avVar.a(f.a("status", com.chartboost.sdk.Libraries.a.a));
                    avVar.a(new ay.d() { // from class: com.chartboost.sdk.Chartboost.1.1
                        @Override // com.chartboost.sdk.impl.ay.c
                        public void a(com.chartboost.sdk.Libraries.e.a aVar, ay ayVar, i iVar) {
                            if (CBUtility.a(Chartboost.this.getContext())) {
                                String strE = aVar.e("latest-sdk-version");
                                if (TextUtils.isEmpty(strE) || strE.equals("4.1.1")) {
                                    return;
                                }
                                CBLogging.a(String.format(Locale.US, "Chartboost SDK is not up to date. (Current: %s, Latest: %s)\n Download latest SDK at:\n\thttps://www.chartboost.com/support/sdk_download/?os=ios", "4.1.1", strE));
                            }
                        }
                    });
                }
            }
        });
    }

    protected void b(l lVar) {
        com.chartboost.sdk.Model.a aVarC = com.chartboost.sdk.a.a().c();
        if (aVarC != null) {
            aVarC.q();
        }
    }

    protected void c(l lVar) {
        com.chartboost.sdk.Model.a aVarC = com.chartboost.sdk.a.a().c();
        if (aVarC != null) {
            aVarC.r();
        }
    }

    public void onStop(Activity activity) {
        a("onStop()");
        l lVarA = l.a(activity);
        if (a(lVarA)) {
            e(lVarA);
        }
    }

    private void e(l lVar) {
        if (!this.g.getImpressionsUseActivities()) {
            d(lVar);
        }
        if (!(lVar.get() instanceof CBImpressionActivity)) {
            a(lVar, false);
        }
        this.h.c(this.d);
        this.j.b();
        this.i.f();
        if (this.k == null) {
            this.k = com.chartboost.sdk.Tracking.a.a();
        }
        this.k.c();
    }

    protected void d(l lVar) {
        c cVarA = a();
        if (f(lVar) && cVarA != null) {
            com.chartboost.sdk.Model.a aVarC = com.chartboost.sdk.a.a().c();
            if (aVarC != null) {
                cVarA.b(aVarC);
                this.f = aVarC;
            }
            b(lVar, false);
            if (lVar.get() instanceof CBImpressionActivity) {
                d();
            }
        }
        if (!(lVar.get() instanceof CBImpressionActivity)) {
            a(lVar, false);
        }
    }

    public boolean onBackPressed() {
        a("onBackPressed()");
        if (this.a == null) {
            throw new IllegalStateException("The Chartboost methods onCreate(), onStart(), onStop(), and onDestroy() must be called in the corresponding methods of your activity in order for Chartboost to function properly.");
        }
        if (!this.g.getImpressionsUseActivities()) {
            return b();
        }
        if (!this.p) {
            return false;
        }
        this.p = false;
        b();
        return true;
    }

    protected boolean b() {
        final com.chartboost.sdk.a aVarA = com.chartboost.sdk.a.a();
        com.chartboost.sdk.Model.a aVarC = aVarA.c();
        if (aVarC != null && aVarC.c == com.chartboost.sdk.Model.a.b.DISPLAYED) {
            if (aVarC.p()) {
                return true;
            }
            a(new Runnable() { // from class: com.chartboost.sdk.Chartboost.2
                @Override // java.lang.Runnable
                public void run() {
                    aVarA.b();
                }
            });
            return true;
        }
        final c cVarA = a();
        if (cVarA != null && cVarA.a()) {
            a(new Runnable() { // from class: com.chartboost.sdk.Chartboost.3
                @Override // java.lang.Runnable
                public void run() {
                    cVarA.a(true);
                }
            });
            return true;
        }
        return false;
    }

    public void onDestroy(Activity activity) {
        if (this.a == null || this.a.b(activity)) {
            this.b.removeCallbacks(this.r);
            this.r = new b();
            this.b.postDelayed(this.r, 10000L);
        }
        b(activity);
    }

    protected void b(Activity activity) {
        b(l.a(activity), false);
    }

    private void a(String str) {
        if (!this.g.getIgnoreErrors() && !CBUtility.b()) {
            throw new IllegalStateException("It is illegal to call this method from any thread other than the UI thread. Please call it from the " + str + " method of your host activity.");
        }
    }

    public void clearImageCache() {
    }

    public void clearCache() {
        if (getContext() == null) {
            throw new IllegalStateException("The context must be set through the Chartboost method onCreate() before calling clearImageCache().");
        }
        bb.a().b();
        ab.e().a();
        as.e().a();
    }

    public void cacheInterstitial() {
        cacheInterstitial("Default");
    }

    public void cacheInterstitial(String location) {
        if (this.a == null) {
            throw new IllegalStateException("The context must be set through the Chartboost method onCreate() before calling cacheInterstitial().");
        }
        ab.e().b(location);
    }

    public void showInterstitial() {
        showInterstitial("Default");
    }

    public void showInterstitial(String location) {
        if (this.a == null) {
            throw new IllegalStateException("The context must be set through the Chartboost method onCreate() before calling showInterstitial().");
        }
        ab.e().a(location);
    }

    public boolean hasCachedInterstitial() {
        return hasCachedInterstitial("Default");
    }

    public boolean hasCachedMoreApps() {
        return as.e().h();
    }

    public boolean hasCachedInterstitial(String location) {
        return ab.e().c(location);
    }

    public void cacheMoreApps() {
        if (this.a == null) {
            throw new IllegalStateException("The context must be set through the Chartboost method onCreate() before calling cacheMoreApps().");
        }
        as.e().g();
    }

    public void showMoreApps() {
        if (this.a == null) {
            throw new IllegalStateException("The context must be set through the Chartboost method onCreate() before calling showMoreApps().");
        }
        as.e().f();
    }

    public void showMoreAppsData(CBAPIResponseCallback callback) {
        e.a(callback);
    }

    public String getDeviceIdentifier() {
        return com.chartboost.sdk.Libraries.c.b();
    }

    private void cacheInterstitialDataBatch(String location, int amount, CBAPIResponseCallback callback) {
        e.a(location, amount, callback);
    }

    private void cacheInterstitialData(String location, CBAPIResponseCallback callback) {
        e.a(location, callback);
    }

    private void showInterstitialData(String ad_id, CBAPIResponseCallback callback) {
        e.b(ad_id, callback);
    }

    protected Activity c() {
        return this.g.getImpressionsUseActivities() ? this.e : getHostActivity();
    }

    private boolean c(Activity activity) {
        if (this.g.getImpressionsUseActivities()) {
            return this.e == activity;
        }
        if (this.a == null) {
            return activity == null;
        }
        return this.a.b(activity);
    }

    private boolean f(l lVar) {
        if (this.g.getImpressionsUseActivities()) {
            if (lVar == null) {
                return this.e == null;
            }
            return lVar.b(this.e);
        }
        if (this.a == null) {
            return lVar == null;
        }
        return this.a.a(lVar);
    }

    protected void a(CBImpressionActivity cBImpressionActivity) {
        if (!this.m) {
            this.d = cBImpressionActivity.getApplicationContext();
            this.e = cBImpressionActivity;
            this.m = true;
        }
        this.b.removeCallbacks(this.r);
    }

    protected void d() {
        if (this.m) {
            this.e = null;
            this.m = false;
        }
    }

    protected void a(com.chartboost.sdk.Model.a aVar) {
        if (this.g.getImpressionsUseActivities()) {
            if (this.m) {
                c cVarA = a();
                if (c() != null && cVarA != null) {
                    cVarA.a(aVar);
                    return;
                } else {
                    CBLogging.b("Chartboost", "Missing CBViewController to manage the open CBImpressionActivity");
                    return;
                }
            }
            if (!f()) {
                aVar.a(CBError.CBImpressionError.NO_HOST_ACTIVITY);
                return;
            }
            Activity hostActivity = getHostActivity();
            if (hostActivity == null) {
                CBLogging.b("Chartboost", "Failed to display impression as the host activity reference has been lost!");
                aVar.a(CBError.CBImpressionError.NO_HOST_ACTIVITY);
                return;
            } else {
                if (this.f != null && this.f != aVar) {
                    aVar.a(CBError.CBImpressionError.IMPRESSION_ALREADY_VISIBLE);
                    return;
                }
                this.f = aVar;
                Intent intent = new Intent(hostActivity, (Class<?>) CBImpressionActivity.class);
                intent.putExtra("paramFullscreen", ((hostActivity.getWindow().getAttributes().flags & 1024) != 0) && !((hostActivity.getWindow().getAttributes().flags & 2048) != 0));
                try {
                    hostActivity.startActivity(intent);
                    this.p = true;
                    return;
                } catch (ActivityNotFoundException e) {
                    throw new RuntimeException("Chartboost impression activity not declared in manifest. Please add the following inside your manifest's <application> tag: \n<activity android:name=\"com.chartboost.sdk.CBImpressionActivity\" android:theme=\"@android:style/Theme.Translucent.NoTitleBar\" android:excludeFromRecents=\"true\" />");
                }
            }
        }
        c cVarA2 = a();
        if (cVarA2 != null && f()) {
            cVarA2.a(aVar);
        } else {
            aVar.a(CBError.CBImpressionError.NO_HOST_ACTIVITY);
        }
    }

    protected Activity getHostActivity() {
        if (this.a != null) {
            return (Activity) this.a.get();
        }
        return null;
    }

    protected void a(Runnable runnable) {
        if (!CBUtility.b()) {
            this.b.post(runnable);
        } else {
            runnable.run();
        }
    }

    protected Context getValidContext() {
        return this.a != null ? this.a.b() : getContext();
    }

    private class b implements Runnable {
        private int b;
        private int c;
        private int d;

        private ChartboostDelegate a() {
            if (Chartboost.this.g != null) {
                return Chartboost.this.g.getDelegate();
            }
            return null;
        }

        private b() {
            ChartboostDelegate chartboostDelegateA = a();
            this.b = Chartboost.this.e == null ? -1 : Chartboost.this.e.hashCode();
            this.c = Chartboost.this.a == null ? -1 : Chartboost.this.a.hashCode();
            this.d = chartboostDelegateA != null ? chartboostDelegateA.hashCode() : -1;
        }

        @Override // java.lang.Runnable
        public void run() {
            ChartboostDelegate chartboostDelegateA = a();
            if (Chartboost.this.getContext() != null) {
                Chartboost.this.clearCache();
            }
            if (Chartboost.this.a != null && Chartboost.this.a.hashCode() == this.c) {
                Chartboost.this.a = null;
            }
            if (Chartboost.this.e != null && Chartboost.this.e.hashCode() == this.b) {
                Chartboost.this.e = null;
            }
            if (chartboostDelegateA != null && chartboostDelegateA.hashCode() == this.d) {
                Chartboost.this.g.setDelegate(null);
            }
        }
    }

    @Deprecated
    public void setFramework(String framework) {
        if (TextUtils.isEmpty(framework)) {
            this.g.setUserAgentSuffix(null);
        } else if (framework.startsWith("-")) {
            this.g.setUserAgentSuffix(framework);
        } else {
            this.g.setUserAgentSuffix("-" + framework.substring(0, 1).toUpperCase(Locale.US) + (framework.length() > 1 ? framework.substring(1) : ""));
        }
    }
}
