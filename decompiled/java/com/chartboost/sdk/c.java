package com.chartboost.sdk;

import android.app.Activity;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Model.CBError;
import com.chartboost.sdk.impl.be;
import com.chartboost.sdk.impl.bn;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    private static c e;
    private Chartboost b;
    protected boolean a = false;
    private bn d = null;
    private CBPreferences c = CBPreferences.getInstance();

    private c(Chartboost chartboost) {
        this.b = chartboost;
    }

    protected static c a(Chartboost chartboost) {
        if (e == null) {
            e = new c(chartboost);
        }
        return e;
    }

    protected void a(com.chartboost.sdk.Model.a aVar) {
        switch (aVar.c) {
            case NONE:
            case LOADING:
                if (aVar.j && !aVar.k) {
                    e(aVar);
                } else {
                    d(aVar);
                }
                break;
            case LOADING_URL:
                e(aVar);
                break;
            default:
                d(aVar);
                break;
        }
    }

    private void d(com.chartboost.sdk.Model.a aVar) {
        if (this.d != null && this.d.h() != aVar) {
            aVar.a(CBError.CBImpressionError.IMPRESSION_ALREADY_VISIBLE);
            return;
        }
        boolean z = aVar.c != com.chartboost.sdk.Model.a.b.DISPLAYED;
        aVar.c = com.chartboost.sdk.Model.a.b.DISPLAYED;
        Activity activityC = this.b.c();
        CBError.CBImpressionError cBImpressionErrorH = activityC == null ? CBError.CBImpressionError.NO_HOST_ACTIVITY : null;
        if (cBImpressionErrorH == null) {
            cBImpressionErrorH = aVar.h();
        }
        if (cBImpressionErrorH != null) {
            aVar.a(cBImpressionErrorH);
            return;
        }
        if (this.d == null) {
            this.d = new bn(activityC, aVar);
            activityC.addContentView(this.d, new FrameLayout.LayoutParams(-1, -1));
        }
        this.d.a();
        aVar.i = this.d;
        if (z) {
            this.d.e().a();
            be.b bVar = be.b.PERSPECTIVE_ROTATE;
            if (aVar.d == com.chartboost.sdk.Model.a.c.MORE_APPS) {
                bVar = be.b.PERSPECTIVE_ZOOM;
            }
            be.b bVarA = be.b.a(aVar.a.f("animation"));
            if (bVarA != null) {
                bVar = bVarA;
            }
            if (this.c.getAnimationsOff()) {
                bVar = be.b.NONE;
            }
            aVar.k();
            be.a(bVar, aVar, new be.a() { // from class: com.chartboost.sdk.c.1
                @Override // com.chartboost.sdk.impl.be.a
                public void a(com.chartboost.sdk.Model.a aVar2) {
                    aVar2.l();
                }
            });
            aVar.n().b().e(aVar);
        }
    }

    /* JADX INFO: renamed from: com.chartboost.sdk.c$2, reason: invalid class name */
    class AnonymousClass2 implements Runnable {
        final /* synthetic */ boolean a;
        final /* synthetic */ com.chartboost.sdk.Model.a b;

        AnonymousClass2(boolean z, com.chartboost.sdk.Model.a aVar) {
            this.a = z;
            this.b = aVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!this.a) {
                c.this.a = true;
            }
            this.b.c = com.chartboost.sdk.Model.a.b.DISMISSING;
            be.b bVar = be.b.PERSPECTIVE_ROTATE;
            if (this.b.d == com.chartboost.sdk.Model.a.c.MORE_APPS) {
                bVar = be.b.PERSPECTIVE_ZOOM;
            }
            be.b bVarA = be.b.a(this.b.a.f("animation"));
            if (bVarA != null) {
                bVar = bVarA;
            }
            if (c.this.c.getAnimationsOff()) {
                bVar = be.b.NONE;
            }
            be.b(bVar, this.b, new be.a() { // from class: com.chartboost.sdk.c.2.1
                @Override // com.chartboost.sdk.impl.be.a
                public void a(final com.chartboost.sdk.Model.a aVar) {
                    c.this.a = false;
                    if (aVar.c != com.chartboost.sdk.Model.a.b.LOADING_URL) {
                        c.this.b.b.post(new Runnable() { // from class: com.chartboost.sdk.c.2.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                c.this.c(aVar);
                            }
                        });
                    }
                    aVar.j();
                }
            });
        }
    }

    public void a(com.chartboost.sdk.Model.a aVar, boolean z) {
        CBLogging.b("CBViewController", "###### dismiss impressiony");
        AnonymousClass2 anonymousClass2 = new AnonymousClass2(z, aVar);
        if (aVar.l) {
            aVar.b(anonymousClass2);
        } else {
            anonymousClass2.run();
        }
    }

    private void e(com.chartboost.sdk.Model.a aVar) {
        Activity activityC = this.b.c();
        if (activityC == null) {
            CBLogging.d(this, "No host activity to display loading view");
            return;
        }
        if (this.d == null) {
            this.d = new bn(activityC, aVar);
            activityC.addContentView(this.d, new FrameLayout.LayoutParams(-1, -1));
        }
        this.d.b();
    }

    public void a(boolean z) {
        CBLogging.b("CBViewController", "###### dismiss loading view");
        if (a()) {
            this.d.c();
            if (z && this.d != null && this.d.h() != null) {
                c(this.d.h());
            }
        }
    }

    public void b(com.chartboost.sdk.Model.a aVar) {
        CBLogging.b("CBViewController", "###### removing impression silently");
        if (a()) {
            a(false);
        }
        aVar.g();
        try {
            ((ViewGroup) this.d.getParent()).removeView(this.d);
        } catch (Exception e2) {
            CBLogging.b("CBViewController", "Exception removing impression silently", e2);
        }
        this.d = null;
    }

    public void c(com.chartboost.sdk.Model.a aVar) {
        CBLogging.b("CBViewController", "###### removing impression ");
        aVar.c = com.chartboost.sdk.Model.a.b.NONE;
        if (this.d == null) {
            if (this.c.getImpressionsUseActivities()) {
                d();
                return;
            }
            return;
        }
        try {
            ((ViewGroup) this.d.getParent()).removeView(this.d);
        } catch (Exception e2) {
            CBLogging.b("CBViewController", "Exception removing impression ", e2);
        }
        aVar.f();
        this.d = null;
        this.a = false;
        if (this.c.getImpressionsUseActivities()) {
            d();
        }
    }

    private void d() {
        CBLogging.b("CBViewController", "###### Closeingimpression ");
        Activity activityC = this.b.c();
        if (activityC != null && (activityC instanceof CBImpressionActivity)) {
            this.b.d();
            activityC.finish();
        }
    }

    public boolean a() {
        return this.d != null && this.d.g();
    }

    public boolean b() {
        return this.d != null;
    }

    public bn c() {
        return this.d;
    }
}
