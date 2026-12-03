package com.chartboost.sdk.impl;

import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Chartboost;
import com.chartboost.sdk.Model.CBError;

/* JADX INFO: loaded from: classes.dex */
public class as extends com.chartboost.sdk.b {
    private static as d;
    private com.chartboost.sdk.Model.a e;
    private com.chartboost.sdk.Model.a f;

    private as() {
        super(Chartboost.sharedChartboost());
        this.e = null;
        this.f = null;
    }

    public static as e() {
        if (d == null) {
            synchronized (as.class) {
                if (d == null) {
                    d = new as();
                }
            }
        }
        return d;
    }

    public void f() {
        a((String) null);
    }

    public void g() {
        b((String) null);
    }

    public boolean h() {
        return c((String) null);
    }

    @Override // com.chartboost.sdk.b
    protected com.chartboost.sdk.Model.a a(String str, boolean z) {
        return new com.chartboost.sdk.Model.a(com.chartboost.sdk.Model.a.c.MORE_APPS, z, null, false);
    }

    @Override // com.chartboost.sdk.b
    protected av d(com.chartboost.sdk.Model.a aVar) {
        av avVar = new av("/more/get", null, "main");
        avVar.a(k.a.HIGH);
        avVar.a(com.chartboost.sdk.Model.b.c);
        return avVar;
    }

    @Override // com.chartboost.sdk.b
    protected void j(com.chartboost.sdk.Model.a aVar) {
        av avVar = new av("/more/show", null, "main");
        avVar.a(true);
        avVar.b(d());
        String strE = aVar.a.e("ad_id");
        if (strE != null) {
            avVar.a("ad_id", (Object) strE);
        }
        avVar.j();
        com.chartboost.sdk.Tracking.a.a("more-apps", aVar.e, aVar.m());
    }

    @Override // com.chartboost.sdk.b
    public synchronized com.chartboost.sdk.Model.a l(com.chartboost.sdk.Model.a aVar) {
        return this.e;
    }

    @Override // com.chartboost.sdk.b
    public synchronized void m(com.chartboost.sdk.Model.a aVar) {
        this.e = null;
    }

    @Override // com.chartboost.sdk.b
    public synchronized void n(com.chartboost.sdk.Model.a aVar) {
        this.e = aVar;
    }

    @Override // com.chartboost.sdk.b
    public void a() {
        this.f = null;
    }

    @Override // com.chartboost.sdk.b
    public com.chartboost.sdk.Model.a d(String str) {
        return this.f;
    }

    @Override // com.chartboost.sdk.b
    public void e(String str) {
        this.f = null;
    }

    @Override // com.chartboost.sdk.b
    public void o(com.chartboost.sdk.Model.a aVar) {
        this.f = aVar;
    }

    @Override // com.chartboost.sdk.b
    public com.chartboost.sdk.b.a c() {
        return new com.chartboost.sdk.b.a() { // from class: com.chartboost.sdk.impl.as.1
            private CBPreferences b = CBPreferences.getInstance();

            @Override // com.chartboost.sdk.b.a
            public void a(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    this.b.getDelegate().didClickMoreApps();
                }
            }

            @Override // com.chartboost.sdk.b.a
            public void b(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    this.b.getDelegate().didCloseMoreApps();
                }
            }

            @Override // com.chartboost.sdk.b.a
            public void c(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    this.b.getDelegate().didDismissMoreApps();
                }
            }

            @Override // com.chartboost.sdk.b.a
            public void d(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    this.b.getDelegate().didCacheMoreApps();
                }
            }

            @Override // com.chartboost.sdk.b.a
            public void a(com.chartboost.sdk.Model.a aVar, CBError.CBImpressionError cBImpressionError) {
                if (this.b.getDelegate() != null) {
                    this.b.getDelegate().didFailToLoadMoreApps(cBImpressionError);
                }
            }

            @Override // com.chartboost.sdk.b.a
            public void e(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    this.b.getDelegate().didShowMoreApps();
                }
            }

            @Override // com.chartboost.sdk.b.a
            public boolean f(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    return this.b.getDelegate().shouldDisplayMoreApps();
                }
                return true;
            }

            @Override // com.chartboost.sdk.b.a
            public boolean h(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    return this.b.getDelegate().shouldRequestMoreApps();
                }
                return true;
            }

            @Override // com.chartboost.sdk.b.a
            public boolean g(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    return this.b.getDelegate().shouldDisplayLoadingViewForMoreApps();
                }
                return true;
            }

            @Override // com.chartboost.sdk.b.a
            public boolean i(com.chartboost.sdk.Model.a aVar) {
                return true;
            }
        };
    }
}
