package com.chartboost.sdk;

import android.app.Activity;
import android.content.Context;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Model.CBError;
import com.chartboost.sdk.impl.av;
import com.chartboost.sdk.impl.ba;
import com.chartboost.sdk.impl.bn;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static final String b = a.class.getSimpleName();
    private static a c;
    public com.chartboost.sdk.Model.a.InterfaceC0004a a = new com.chartboost.sdk.Model.a.InterfaceC0004a() { // from class: com.chartboost.sdk.a.3
        @Override // com.chartboost.sdk.Model.a.InterfaceC0004a
        public void a(com.chartboost.sdk.Model.a aVar) {
            boolean z;
            synchronized (a.this) {
                z = aVar.f;
            }
            if (aVar.c == com.chartboost.sdk.Model.a.b.LOADING) {
                aVar.c = com.chartboost.sdk.Model.a.b.LOADED;
                if (z) {
                    aVar.n().a(aVar);
                }
            }
            if (!z) {
                aVar.n().f(aVar);
            }
            aVar.n().m(aVar);
        }

        @Override // com.chartboost.sdk.Model.a.InterfaceC0004a
        public void b(com.chartboost.sdk.Model.a aVar) {
            c cVarA;
            aVar.n().b().c(aVar);
            aVar.n().b().b(aVar);
            if (aVar.c == com.chartboost.sdk.Model.a.b.DISPLAYED && (cVarA = a.this.e.a()) != null) {
                cVarA.a(aVar, true);
            }
            if (aVar.d == com.chartboost.sdk.Model.a.c.INTERSTITIAL) {
                com.chartboost.sdk.Tracking.a.c("interstitial", aVar.e, aVar.m());
            } else if (aVar.d == com.chartboost.sdk.Model.a.c.MORE_APPS) {
                com.chartboost.sdk.Tracking.a.c("more-apps", aVar.e, aVar.m());
            } else if (aVar.d == com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
                com.chartboost.sdk.Tracking.a.c("rewarded-video", aVar.e, aVar.m());
            }
        }

        @Override // com.chartboost.sdk.Model.a.InterfaceC0004a
        public void a(com.chartboost.sdk.Model.a aVar, String str, com.chartboost.sdk.Libraries.e.a aVar2) {
            c cVarA;
            boolean z = (str == null || str.equals("") || str.equals("null")) ? false : true;
            aVar.n().b().a(aVar);
            if (aVar.d != com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
                aVar.n().b().c(aVar);
                if (aVar.c == com.chartboost.sdk.Model.a.b.DISPLAYED && (cVarA = a.this.e.a()) != null) {
                    cVarA.a(aVar, z ? false : true);
                }
            }
            if (!z) {
                a.this.g.a(aVar, false, str, CBError.CBClickError.URI_INVALID);
            } else {
                av avVar = new av("api/click", null, "main");
                Context contextC = a.this.e.c();
                if (contextC == null) {
                    contextC = a.this.e.getValidContext();
                }
                avVar.b(contextC);
                avVar.a(aVar.a, "to");
                avVar.a(aVar.a, "cgn");
                avVar.a(aVar.a, "creative");
                avVar.a(aVar.a, "ad_id");
                avVar.a(aVar2, "cgn");
                avVar.a(aVar2, "creative");
                avVar.a(aVar2, "type");
                avVar.a(aVar2, "more_type");
                aVar.m = avVar;
                if (aVar.d != com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
                    aVar.c = com.chartboost.sdk.Model.a.b.LOADING_URL;
                    a.this.e.a(aVar);
                }
                a.this.b(aVar, str);
            }
            if (aVar.d == com.chartboost.sdk.Model.a.c.INTERSTITIAL) {
                com.chartboost.sdk.Tracking.a.b("interstitial", aVar.e, aVar.m());
            } else if (aVar.d == com.chartboost.sdk.Model.a.c.MORE_APPS) {
                com.chartboost.sdk.Tracking.a.b("more-apps", aVar.e, aVar.m());
            } else if (aVar.d == com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
                com.chartboost.sdk.Tracking.a.b("rewarded-video", aVar.e, aVar.m());
            }
        }

        @Override // com.chartboost.sdk.Model.a.InterfaceC0004a
        public void a(com.chartboost.sdk.Model.a aVar, CBError.CBImpressionError cBImpressionError) {
            aVar.n().a(aVar, cBImpressionError);
        }

        @Override // com.chartboost.sdk.Model.a.InterfaceC0004a
        public void c(com.chartboost.sdk.Model.a aVar) {
            aVar.n = true;
            if (a.this.f.getDelegate() != null) {
            }
            av avVar = new av("/api/video-complete", null, "main");
            avVar.a("location", (Object) aVar.e);
            avVar.a("reward", (Object) aVar.a.e("reward"));
            avVar.a("currency-name", (Object) aVar.a.e("currency-name"));
            avVar.a("ad_id", (Object) aVar.m());
            avVar.a(true);
            avVar.j();
        }

        @Override // com.chartboost.sdk.Model.a.InterfaceC0004a
        public void d(com.chartboost.sdk.Model.a aVar) {
            aVar.o = true;
            av avVar = new av("/reward/show", null, "main");
            avVar.a("cached", (Object) true);
            avVar.a(true);
            avVar.a("ad_id", (Object) aVar.m());
            avVar.j();
            com.chartboost.sdk.Tracking.a.a("rewarded-video", aVar.e, aVar.m());
            aVar.n().e(aVar.e);
        }
    };
    private ba.a g = new ba.a() { // from class: com.chartboost.sdk.a.4
        @Override // com.chartboost.sdk.impl.ba.a
        public void a(com.chartboost.sdk.Model.a aVar, boolean z, String str, CBError.CBClickError cBClickError) {
            if (aVar.d != com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
                aVar.c = com.chartboost.sdk.Model.a.b.DISMISSING;
            }
            c cVarA = a.this.e.a();
            if (cVarA != null && cVarA.a()) {
                cVarA.a(true);
            }
            if (!z) {
                if (a.this.f.getDelegate() != null) {
                    a.this.f.getDelegate().didFailToRecordClick(str, cBClickError);
                }
            } else if (aVar.m != null) {
                aVar.m.b(true);
                aVar.m.a(true);
                aVar.m.j();
            }
        }
    };
    private Chartboost e = Chartboost.sharedChartboost();
    private CBPreferences f = this.e.getPreferences();
    private ba d = ba.a(this.g);

    private a() {
    }

    public static a a() {
        if (c == null) {
            c = new a();
        }
        return c;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void a(final com.chartboost.sdk.Model.a aVar, final String str) {
        Runnable runnable = new Runnable() { // from class: com.chartboost.sdk.a.1
            @Override // java.lang.Runnable
            public void run() {
                a.this.d.a(aVar, str, a.this.e.getHostActivity());
            }
        };
        c cVarA = this.e.a();
        if (cVarA != null && cVarA.a) {
            aVar.a(runnable);
        } else {
            runnable.run();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void b(final com.chartboost.sdk.Model.a aVar, final String str) {
        Chartboost.CBAgeGateConfirmation cBAgeGateConfirmation = new Chartboost.CBAgeGateConfirmation() { // from class: com.chartboost.sdk.a.2
            @Override // com.chartboost.sdk.Chartboost.CBAgeGateConfirmation
            public void execute(final boolean confirm) {
                a.this.e.a(new Runnable() { // from class: com.chartboost.sdk.a.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (confirm) {
                            a.this.a(aVar, str);
                        } else {
                            a.this.g.a(aVar, false, str, CBError.CBClickError.AGE_GATE_FAILURE);
                        }
                    }
                });
            }
        };
        if (this.f.getDelegate() == null || !this.f.getDelegate().shouldPauseClickForConfirmation(cBAgeGateConfirmation)) {
            a(aVar, str);
            return;
        }
        c cVarA = this.e.a();
        if (cVarA != null && cVarA.a()) {
            cVarA.a(true);
        }
    }

    protected final boolean b() {
        if (c() == null) {
            return false;
        }
        this.a.b(c());
        return true;
    }

    protected final com.chartboost.sdk.Model.a c() {
        c cVarA = this.e.a();
        bn bnVarC = cVarA == null ? null : cVarA.c();
        if (bnVarC == null) {
            return null;
        }
        return bnVarC.h();
    }

    public final void a(Activity activity, com.chartboost.sdk.Model.a aVar) {
        c cVarA;
        if (aVar != null) {
            switch (aVar.c) {
                case LOADING:
                    if (aVar.j) {
                        this.e.a(aVar);
                    }
                    break;
                case LOADING_URL:
                case CACHED:
                case LOADED:
                    this.e.a(aVar);
                    break;
                case DISPLAYED:
                    if (!aVar.e() && (cVarA = this.e.a()) != null) {
                        CBLogging.b(b, "Error onActivityStart " + aVar.c.name());
                        cVarA.c(aVar);
                        break;
                    }
                    break;
            }
        }
    }
}
