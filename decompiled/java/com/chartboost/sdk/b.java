package com.chartboost.sdk;

import android.content.Context;
import android.os.Handler;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBUtility;
import com.chartboost.sdk.Model.CBError;
import com.chartboost.sdk.impl.av;
import com.chartboost.sdk.impl.ax;
import com.chartboost.sdk.impl.ay;
import com.chartboost.sdk.impl.bd;
import com.chartboost.sdk.impl.i;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    protected static Handler c = new Handler();
    public Chartboost a;
    private a f = null;
    public CBPreferences b = CBPreferences.getInstance();
    private Map<String, com.chartboost.sdk.Model.a> e = new HashMap();
    private ArrayList<com.chartboost.sdk.Model.a> d = new ArrayList<>();

    /* JADX INFO: Access modifiers changed from: protected */
    public interface a {
        void a(com.chartboost.sdk.Model.a aVar);

        void a(com.chartboost.sdk.Model.a aVar, CBError.CBImpressionError cBImpressionError);

        void b(com.chartboost.sdk.Model.a aVar);

        void c(com.chartboost.sdk.Model.a aVar);

        void d(com.chartboost.sdk.Model.a aVar);

        void e(com.chartboost.sdk.Model.a aVar);

        boolean f(com.chartboost.sdk.Model.a aVar);

        boolean g(com.chartboost.sdk.Model.a aVar);

        boolean h(com.chartboost.sdk.Model.a aVar);

        boolean i(com.chartboost.sdk.Model.a aVar);
    }

    protected abstract com.chartboost.sdk.Model.a a(String str, boolean z);

    protected abstract a c();

    protected abstract av d(com.chartboost.sdk.Model.a aVar);

    protected abstract void j(com.chartboost.sdk.Model.a aVar);

    public b(Chartboost chartboost) {
        this.a = chartboost;
    }

    public void a(final String str) {
        final com.chartboost.sdk.Model.a aVarA = a(str, false);
        if (!b(aVarA)) {
            c.post(new Runnable() { // from class: com.chartboost.sdk.b.1
                @Override // java.lang.Runnable
                public void run() {
                    if (b.this.c(str)) {
                        b.this.f(b.this.d(str));
                    } else {
                        b.this.c(aVarA);
                    }
                }
            });
        }
    }

    public void b(String str) {
        com.chartboost.sdk.Model.a aVarA = a(str, true);
        if (!b(aVarA)) {
            c(aVarA);
        }
    }

    protected void a(com.chartboost.sdk.Model.a aVar) {
        o(aVar);
        b().d(aVar);
        aVar.c = com.chartboost.sdk.Model.a.b.CACHED;
    }

    protected final boolean b(com.chartboost.sdk.Model.a aVar) {
        if (b().i(aVar) || CBUtility.a().getInt("cbPrefSessionCount", 0) != 1) {
            return false;
        }
        a(aVar, CBError.CBImpressionError.FIRST_SESSION_INTERSTITIALS_DISABLED);
        return true;
    }

    protected void c(com.chartboost.sdk.Model.a aVar) {
        if (e(aVar) && b().h(aVar) && !p(aVar)) {
            if (!aVar.f && b().g(aVar)) {
                aVar.j = true;
                this.a.a(aVar);
            }
            a(d(aVar), aVar);
            if (aVar.d == com.chartboost.sdk.Model.a.c.INTERSTITIAL) {
                com.chartboost.sdk.Tracking.a.a("interstitial", aVar.e, aVar.f);
            } else if (aVar.d == com.chartboost.sdk.Model.a.c.MORE_APPS) {
                com.chartboost.sdk.Tracking.a.a("more-apps", aVar.e, aVar.f);
            } else if (aVar.d == com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
                com.chartboost.sdk.Tracking.a.a("rewarded-video", aVar.e, aVar.f);
            }
        }
    }

    private final synchronized boolean p(com.chartboost.sdk.Model.a aVar) {
        boolean z = true;
        synchronized (this) {
            com.chartboost.sdk.Model.a aVarL = l(aVar);
            if (aVarL != null) {
                if (!aVar.f && aVarL.f) {
                    aVarL.f = false;
                } else {
                    a(aVar, CBError.CBImpressionError.TOO_MANY_CONNECTIONS);
                }
            } else {
                n(aVar);
                z = false;
            }
        }
        return z;
    }

    protected final void a(com.chartboost.sdk.Model.a aVar, CBError cBError) {
        a(aVar, cBError.c());
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void a(com.chartboost.sdk.Model.a aVar, CBError.CBImpressionError cBImpressionError) {
        m(aVar);
        c cVarA = this.a.a();
        if (cVarA != null && cVarA.a()) {
            cVarA.a(true);
        } else if (cVarA != null && cVarA.b()) {
            cVarA.a(aVar, true);
        }
        if (aVar.d == com.chartboost.sdk.Model.a.c.INTERSTITIAL) {
            com.chartboost.sdk.Tracking.a.a("interstitial", aVar.e, cBImpressionError);
        } else if (aVar.d == com.chartboost.sdk.Model.a.c.MORE_APPS) {
            com.chartboost.sdk.Tracking.a.a("more-apps", aVar.e, cBImpressionError);
        } else if (aVar.d == com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
            com.chartboost.sdk.Tracking.a.a("rewarded-video", aVar.e, cBImpressionError);
        }
        b().a(aVar, cBImpressionError);
    }

    protected final boolean e(com.chartboost.sdk.Model.a aVar) {
        if (!Chartboost.isSessionStarted()) {
            a(aVar, CBError.CBImpressionError.SESSION_NOT_STARTED);
            return false;
        }
        c cVarA = this.a.a();
        if (!aVar.f && cVarA != null && cVarA.b()) {
            a(aVar, CBError.CBImpressionError.IMPRESSION_ALREADY_VISIBLE);
            return false;
        }
        if (!ax.a().c()) {
            a(aVar, CBError.CBImpressionError.INTERNET_UNAVAILABLE);
            return false;
        }
        return true;
    }

    protected void f(com.chartboost.sdk.Model.a aVar) {
        m(aVar);
        if (aVar.c == com.chartboost.sdk.Model.a.b.DISPLAYED || b().f(aVar)) {
            boolean z = aVar.c == com.chartboost.sdk.Model.a.b.CACHED;
            h(aVar);
            c cVarA = this.a.a();
            if (cVarA != null) {
                if (cVarA.a()) {
                    cVarA.a(false);
                } else if (aVar.j && !z && aVar.c != com.chartboost.sdk.Model.a.b.DISPLAYED) {
                    return;
                }
            }
            g(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void g(com.chartboost.sdk.Model.a aVar) {
        this.a.a(aVar);
    }

    protected void h(com.chartboost.sdk.Model.a aVar) {
        i(aVar);
    }

    public final void i(com.chartboost.sdk.Model.a aVar) {
        if (!aVar.h) {
            aVar.h = true;
            boolean z = aVar.c == com.chartboost.sdk.Model.a.b.CACHED;
            if (d(aVar.e) == aVar) {
                if (z || aVar.g) {
                    j(aVar);
                }
                e(aVar.e);
                aVar.f = false;
            }
        }
    }

    protected final boolean k(com.chartboost.sdk.Model.a aVar) {
        return TimeUnit.MILLISECONDS.toSeconds(new Date().getTime() - aVar.b.getTime()) >= 86400;
    }

    protected final void a(com.chartboost.sdk.Libraries.e.a aVar, com.chartboost.sdk.Model.a aVar2) {
        if (aVar.f("status") == 404) {
            CBLogging.b(aVar2.d, "Inavliad status code" + aVar.a("status"));
            a(aVar2, CBError.CBImpressionError.NO_AD_FOUND);
            return;
        }
        if (aVar.f("status") != 200) {
            CBLogging.b(aVar2.d, "Inavliad status code" + aVar.a("status"));
            a(aVar2, CBError.CBImpressionError.INTERNAL);
            return;
        }
        if (aVar2.d == com.chartboost.sdk.Model.a.c.INTERSTITIAL) {
            com.chartboost.sdk.Tracking.a.b("interstitial", aVar2.m(), aVar2.f);
        } else if (aVar2.d == com.chartboost.sdk.Model.a.c.MORE_APPS) {
            com.chartboost.sdk.Tracking.a.b("more-apps", aVar2.m(), aVar2.f);
        } else if (aVar2.d == com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
            com.chartboost.sdk.Tracking.a.b("rewarded-video", aVar2.m(), aVar2.f);
        }
        aVar2.a(aVar, com.chartboost.sdk.a.a().a);
    }

    protected final void a(av avVar, final com.chartboost.sdk.Model.a aVar) {
        avVar.a("location", (Object) aVar.e);
        if (aVar.f) {
            avVar.a("cache", "1");
        }
        avVar.b(this.a.getValidContext());
        avVar.a(new ay.c() { // from class: com.chartboost.sdk.b.2
            @Override // com.chartboost.sdk.impl.ay.c
            public void a(com.chartboost.sdk.Libraries.e.a aVar2, ay ayVar, i iVar) {
                CBLogging.a(aVar.d, "###Sucessful response received");
                if (aVar.d == com.chartboost.sdk.Model.a.c.REWARDED_VIDEO && !b.this.b(aVar2, aVar)) {
                    CBLogging.b(aVar.d, "###Video not available in the cache, so returning empty");
                    b.this.a(aVar, CBError.CBImpressionError.INTERNAL);
                } else {
                    b.this.a(aVar2, aVar);
                }
            }

            @Override // com.chartboost.sdk.impl.ay.c
            public void a(ay ayVar, CBError cBError, i iVar) {
                b.this.a(aVar, cBError);
            }
        });
    }

    protected boolean b(com.chartboost.sdk.Libraries.e.a aVar, com.chartboost.sdk.Model.a aVar2) {
        com.chartboost.sdk.Libraries.e.a aVarA;
        if (aVar == null || aVar2 == null) {
            a(aVar2, CBError.CBImpressionError.INTERNAL);
            return false;
        }
        com.chartboost.sdk.Libraries.e.a aVarA2 = aVar.a("assets");
        if (aVarA2 == null) {
            a(aVar2, CBError.CBImpressionError.INTERNAL);
            return false;
        }
        if (CBPreferences.getInstance().getOrientation().isPortrait()) {
            aVarA = aVarA2.a("video-landscape");
        } else {
            aVarA = aVarA2.a("video-portrait");
        }
        if (bd.a().a(aVarA.e("id")) == null) {
            a(aVar2, CBError.CBImpressionError.INTERNAL);
            return false;
        }
        return true;
    }

    public synchronized com.chartboost.sdk.Model.a l(com.chartboost.sdk.Model.a aVar) {
        com.chartboost.sdk.Model.a aVar2;
        if (aVar != null) {
            String str = aVar.e == null ? "Default" : aVar.e;
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 >= this.d.size()) {
                    break;
                }
                if (!str.equals(this.d.get(i2).e == null ? "Default" : this.d.get(i2).e)) {
                    i = i2 + 1;
                } else {
                    aVar2 = this.d.get(i2);
                }
            }
            aVar2 = null;
        } else {
            aVar2 = null;
        }
        return aVar2;
    }

    public synchronized void m(com.chartboost.sdk.Model.a aVar) {
        com.chartboost.sdk.Model.a aVarL = l(aVar);
        if (aVarL != null) {
            this.d.remove(aVarL);
        }
    }

    public synchronized void n(com.chartboost.sdk.Model.a aVar) {
        this.d.add(aVar);
    }

    public boolean c(String str) {
        return d(str) != null;
    }

    public com.chartboost.sdk.Model.a d(String str) {
        com.chartboost.sdk.Model.a aVar = this.e.get(str);
        if (aVar == null || k(aVar)) {
            return null;
        }
        return aVar;
    }

    public void e(String str) {
        this.e.remove(str);
    }

    public void a() {
        this.e.clear();
    }

    public void o(com.chartboost.sdk.Model.a aVar) {
        this.e.put(aVar.e, aVar);
    }

    public final a b() {
        if (this.f == null) {
            this.f = c();
        }
        return this.f;
    }

    protected Context d() {
        try {
            Method declaredMethod = Chartboost.class.getDeclaredMethod("getValidContext", new Class[0]);
            declaredMethod.setAccessible(true);
            return (Context) declaredMethod.invoke(this.a, new Object[0]);
        } catch (Exception e) {
            CBLogging.b(this, "Error encountered getting valid context", e);
            CBUtility.throwProguardError(e);
            return Chartboost.sharedChartboost().getContext();
        }
    }
}
