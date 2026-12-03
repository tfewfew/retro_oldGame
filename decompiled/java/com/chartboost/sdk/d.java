package com.chartboost.sdk;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.os.Handler;
import android.util.DisplayMetrics;
import android.view.View;
import android.widget.RelativeLayout;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBOrientation;
import com.chartboost.sdk.Model.CBError;
import com.chartboost.sdk.impl.be;
import com.chartboost.sdk.impl.bn;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {
    public static Handler a = new Handler();
    protected com.chartboost.sdk.Libraries.e.a d;
    protected com.chartboost.sdk.Model.a e;
    protected List<b> b = new ArrayList();
    protected List<b> c = new ArrayList();
    public List<Runnable> g = new ArrayList();
    protected boolean h = true;
    protected boolean i = true;
    private a k = null;
    protected CBOrientation f = CBPreferences.getInstance().getOrientation();
    private boolean j = false;

    public interface b {
        boolean a();
    }

    protected abstract a a(Context context);

    public abstract class a extends RelativeLayout implements bn.a {
        protected boolean a;
        private boolean c;

        protected abstract void a(int i, int i2);

        public a(Context context) {
            super(context);
            this.a = false;
            this.c = false;
            d.this.k = this;
            d.this.j = false;
            setFocusableInTouchMode(true);
            requestFocus();
        }

        @Override // android.view.View
        protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            if (!this.a) {
                if (CBPreferences.getInstance().getForcedOrientationDifference().isOdd()) {
                    b(h, w);
                } else {
                    b(w, h);
                }
            }
        }

        private boolean b(int i, int i2) {
            boolean z = true;
            if (this.c) {
                return false;
            }
            this.c = true;
            try {
                CBOrientation orientation = CBPreferences.getInstance().getOrientation();
                if (d.this.h && orientation.isPortrait()) {
                    d.this.f = orientation;
                } else if (d.this.i && orientation.isLandscape()) {
                    d.this.f = orientation;
                }
                a(i, i2);
            } catch (Exception e) {
                CBLogging.b("CBViewProtocol", "Exception raised while layouting Subviews", e);
                z = false;
            }
            this.c = false;
            return z;
        }

        @Override // com.chartboost.sdk.impl.bn.a
        public void a() {
            a((Activity) getContext());
        }

        @Override // com.chartboost.sdk.impl.bn.a
        public View b() {
            return this;
        }

        public void c() {
        }

        public boolean a(Activity activity) {
            int height;
            int width;
            try {
                width = getWidth();
                height = getHeight();
                if (width == 0 || height == 0) {
                    View viewFindViewById = activity.getWindow().findViewById(R.id.content);
                    if (viewFindViewById == null) {
                        viewFindViewById = activity.getWindow().getDecorView();
                    }
                    width = viewFindViewById.getWidth();
                    height = viewFindViewById.getHeight();
                }
            } catch (Exception e) {
                height = 0;
                width = 0;
            }
            if (width == 0 || height == 0) {
                DisplayMetrics displayMetrics = new DisplayMetrics();
                activity.getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
                width = displayMetrics.widthPixels;
                height = displayMetrics.heightPixels;
            }
            if (!CBPreferences.getInstance().getForcedOrientationDifference().isOdd()) {
                int i = height;
                height = width;
                width = i;
            }
            return b(height, width);
        }

        @Override // android.view.ViewGroup, android.view.View
        public void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 < d.this.g.size()) {
                    d.a.removeCallbacks(d.this.g.get(i2));
                    i = i2 + 1;
                } else {
                    d.this.g.clear();
                    return;
                }
            }
        }
    }

    public d(com.chartboost.sdk.Model.a aVar) {
        this.e = aVar;
    }

    public CBOrientation a() {
        return this.f;
    }

    public boolean a(com.chartboost.sdk.Libraries.e.a aVar) {
        this.d = aVar.a("assets");
        if (!this.d.b()) {
            return true;
        }
        a(CBError.CBImpressionError.INTERNAL);
        return false;
    }

    public void a(b bVar) {
        if (bVar.a()) {
            this.c.remove(bVar);
        }
        this.b.remove(bVar);
        if (this.b.isEmpty() && !b()) {
            a(CBError.CBImpressionError.INTERNAL);
        }
    }

    public boolean b() {
        if (!this.c.isEmpty()) {
            return false;
        }
        i();
        return true;
    }

    public CBError.CBImpressionError c() {
        Activity activityC = Chartboost.sharedChartboost().c();
        if (activityC == null) {
            this.k = null;
            return CBError.CBImpressionError.NO_HOST_ACTIVITY;
        }
        if (!this.i && !this.h) {
            return CBError.CBImpressionError.WRONG_ORIENTATION;
        }
        this.f = CBPreferences.getInstance().getOrientation();
        if ((this.f.isLandscape() && !this.i) || (this.f.isPortrait() && !this.h)) {
            this.f = this.f.rotate90();
        }
        this.k = a(activityC);
        if (this.k.a(activityC)) {
            return null;
        }
        this.k = null;
        return CBError.CBImpressionError.INTERNAL;
    }

    public void d() {
        f();
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.g.size()) {
                a.removeCallbacks(this.g.get(i2));
                i = i2 + 1;
            } else {
                this.g.clear();
                return;
            }
        }
    }

    public a e() {
        return this.k;
    }

    public void f() {
        if (this.k != null) {
            this.k.c();
        }
        this.k = null;
    }

    public com.chartboost.sdk.Libraries.e.a g() {
        return this.d;
    }

    public void b(b bVar) {
        this.b.add(bVar);
        this.c.add(bVar);
    }

    protected void a(CBError.CBImpressionError cBImpressionError) {
        this.e.a(cBImpressionError);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void h() {
        if (!this.j) {
            this.j = true;
            this.e.a();
        }
    }

    protected void i() {
        this.e.b();
    }

    public void a(String str, com.chartboost.sdk.Libraries.e.a aVar) {
        this.e.a(str, aVar);
    }

    public void a(boolean z, View view) {
        a(z, view, true);
    }

    public void a(final boolean z, final View view, boolean z2) {
        if (z && view.getVisibility() == 0) {
            return;
        }
        if (z || view.getVisibility() != 8) {
            if (!z2) {
                view.setVisibility(z ? 0 : 8);
                view.setClickable(z);
            } else {
                Runnable runnable = new Runnable() { // from class: com.chartboost.sdk.d.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!z) {
                            view.setVisibility(8);
                            view.setClickable(false);
                        }
                        d.this.g.remove(this);
                    }
                };
                be.a(z, view, 510L);
                this.g.add(runnable);
                a.postDelayed(runnable, 510L);
            }
        }
    }

    protected void a(Runnable runnable, long j) {
        this.g.add(runnable);
        a.postDelayed(runnable, j);
    }

    public static int a(String str) {
        if (str == null) {
            return 0;
        }
        try {
            if (str.startsWith("#") && str.length() == 5) {
                StringBuilder sb = new StringBuilder(9);
                sb.append("#");
                for (int i = 0; i < str.length() - 1; i++) {
                    sb.append(str.charAt(i + 1));
                    sb.append(str.charAt(i + 1));
                }
                str = sb.toString();
            }
            return Color.parseColor(str);
        } catch (IllegalArgumentException e) {
            CBLogging.d("CBViewProtocol", "error parsing color", e);
            return 0;
        }
    }

    public boolean j() {
        return false;
    }

    public void k() {
    }

    public void l() {
    }
}
