package com.mediav.ads.sdk.adcore;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.os.Build;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.mediav.ads.sdk.model.k;
import com.mediav.ads.sdk.view.AdImageView;
import java.net.URLEncoder;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class MediavAdView extends RelativeLayout implements ViewTreeObserver.OnGlobalLayoutListener {
    private static /* synthetic */ int[] B;
    private static /* synthetic */ int[] C;
    private static Handler handler = new Handler();
    private final float A;
    private MediavAdEventListener g;
    private MediavAdView h;
    private AdImageView i;
    private Context j;
    private com.mediav.ads.sdk.f.a k;
    private Boolean l;
    private String m;
    private com.mediav.ads.sdk.view.b n;
    private Boolean o;
    private Timer p;
    private AD_TYPE q;
    private ImageButton r;
    private String s;
    private final int size;
    private Boolean t;
    private com.mediav.ads.sdk.view.f u;
    private Boolean v;
    private Boolean w;
    private int x;
    private int y;
    private TimerTask z;

    public MediavAdView(Context context) {
        super(context);
        this.g = new a(this);
        this.h = null;
        this.i = null;
        this.j = null;
        this.k = null;
        this.l = false;
        this.m = null;
        this.n = null;
        this.o = false;
        this.p = null;
        this.q = AD_TYPE.BANNER;
        this.r = null;
        this.s = "";
        this.t = false;
        this.u = null;
        this.v = true;
        this.w = false;
        this.z = new b(this);
    }

    public MediavAdView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.g = new a(this);
        this.h = null;
        this.i = null;
        this.j = null;
        this.k = null;
        this.l = false;
        this.m = null;
        this.n = null;
        this.o = false;
        this.p = null;
        this.q = AD_TYPE.BANNER;
        this.r = null;
        this.s = "";
        this.t = false;
        this.u = null;
        this.v = true;
        this.w = false;
        this.z = new b(this);
    }

    public MediavAdView(Context context, String str, AD_TYPE ad_type, Boolean bool, Context context2) {
        super(context);
        this.g = new a(this);
        this.h = null;
        this.i = null;
        this.j = null;
        this.k = null;
        this.l = false;
        this.m = null;
        this.n = null;
        this.o = false;
        this.p = null;
        this.q = AD_TYPE.BANNER;
        this.r = null;
        this.s = "";
        this.t = false;
        this.u = null;
        this.v = true;
        this.w = false;
        this.z = new b(this);
        getViewTreeObserver().addOnGlobalLayoutListener(this);
        k.J().b(context2);
        this.o = bool;
        this.j = context;
        this.m = str;
        this.s = String.valueOf(str) + String.valueOf(System.currentTimeMillis());
        this.h = this;
        this.q = ad_type;
        if (com.mediav.ads.sdk.c.e.aS.booleanValue() && com.mediav.ads.sdk.c.e.aX.booleanValue() && ad_type == AD_TYPE.BANNER) {
            this.p = new Timer();
            this.p.schedule(this.z, com.mediav.ads.sdk.c.d.aC, com.mediav.ads.sdk.c.d.aC);
        }
    }

    private void a(com.mediav.ads.sdk.f.a aVar) {
        if (this.u == null) {
            Context context = this.j;
            getMeasuredWidth();
            this.u = new com.mediav.ads.sdk.view.f(context, getMeasuredHeight());
            addView(this.u, new RelativeLayout.LayoutParams(-1, -1));
        }
        this.u.e(aVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        this.w = true;
        setClickable(false);
        closeAds();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        switch (j()[this.q.ordinal()]) {
            case 1:
                if (!com.mediav.ads.sdk.c.e.aX.booleanValue()) {
                    return;
                }
                break;
            case 2:
                if (!com.mediav.ads.sdk.c.e.aZ.booleanValue()) {
                    return;
                }
                break;
        }
        new com.mediav.ads.sdk.d.a(d(), new d(this));
    }

    private String d() {
        String str;
        String string;
        String str2 = "";
        String strE = "";
        try {
            String strEncode = URLEncoder.encode(com.mediav.ads.sdk.e.f.ai(), "utf-8");
            long jCurrentTimeMillis = System.currentTimeMillis();
            strE = com.mediav.ads.sdk.e.d.e(strEncode, com.mediav.ads.sdk.e.d.r(com.mediav.ads.sdk.e.d.bA[(int) (jCurrentTimeMillis % 64)]));
            str = strE;
            string = Long.toString(jCurrentTimeMillis);
        } catch (Exception e) {
            str = strE;
            string = "";
        }
        try {
            switch (j()[this.q.ordinal()]) {
                case 1:
                    if (getMeasuredWidth() <= 720) {
                        this.x = getMeasuredWidth();
                        this.y = (int) (((double) getMeasuredWidth()) / 6.4d);
                    } else {
                        this.x = getMeasuredWidth();
                        this.y = (int) (((double) getMeasuredWidth()) / 8.1d);
                    }
                    break;
                case 2:
                    this.x = getMeasuredWidth();
                    this.y = getMeasuredHeight();
                    break;
            }
            Math.abs(new Random(System.currentTimeMillis()).nextInt() % 10);
            str2 = "?adspaceid=" + URLEncoder.encode(this.m, "utf-8") + "&os=" + com.mediav.ads.sdk.e.f.ae() + "&imei=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ai(), "utf-8") + "&imsi=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aj(), "utf-8") + "&mac=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ad(), "utf-8") + "&model=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ak(), "utf-8").replace("+", "%20") + "&channelid=" + URLEncoder.encode(com.mediav.ads.sdk.c.d.aN, "utf-8") + "&sdkv=" + URLEncoder.encode("1.3", "utf-8") + "&appv=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ac(), "utf-8") + "&screenwidth=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.b(true), "utf-8") + "&screenheight=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.b(false), "utf-8") + "&density=" + com.mediav.ads.sdk.e.f.ap() + "&adsizewidth=" + String.valueOf(this.x) + "&adsizeheight=" + String.valueOf(this.y) + "&appname=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ab(), "utf-8") + "&apppkg=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aa(), "utf-8") + "&istest=" + (this.o.booleanValue() ? "1" : "0") + "&net=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aq(), "utf-8") + "&adtype=" + this.q.ordinal() + "&it=" + string + "&ic=" + str + "&lastbannerid=" + ((this.k == null || this.k.ck == null) ? "" : this.k.ck) + "&loc=" + URLEncoder.encode(com.mediav.ads.sdk.c.d.aO, "utf-8");
        } catch (Exception e2) {
            com.mediav.ads.sdk.e.c.o("URL编码失败");
        }
        return "http://show.m.mediav.com/s" + str2;
    }

    private void e() {
        if (this.r == null) {
            this.r = new ImageButton(this.j);
            try {
                this.r.setBackgroundDrawable(k.J().H());
            } catch (Exception e) {
            }
            this.r.setScaleType(ImageView.ScaleType.FIT_XY);
            int measuredHeight = (int) (((((getMeasuredHeight() / 100.0f) - 1.0f) / 8.0f) + 1.0f) * 20.0f);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams((int) (((double) measuredHeight) * com.mediav.ads.sdk.e.f.ap()), (int) (((double) measuredHeight) * com.mediav.ads.sdk.e.f.ap()));
            layoutParams.addRule(11);
            addView(this.r, layoutParams);
            this.r.setOnClickListener(new e(this));
        }
    }

    private void f() {
        int width;
        int height;
        int i;
        int i2 = 0;
        try {
            com.mediav.ads.sdk.e.c.o("-------------------渲染广告-------------------");
            if (((Activity) this.j).isFinishing()) {
                if (this.k.cC.isRecycled()) {
                    return;
                }
                this.k.cC.recycle();
                return;
            }
            if (!this.t.booleanValue()) {
                setBackgroundColor(Color.argb(180, 0, 0, 0));
            } else if (Build.VERSION.SDK_INT >= 16) {
                setBackground(k.J().I());
            } else {
                setBackgroundDrawable(k.J().I());
            }
            if (this.h.getChildCount() != 0) {
                if (this.i != null) {
                    removeView(this.i);
                }
                if (this.n != null) {
                    removeView(this.n);
                }
            }
            switch (k()[this.k.cA.ordinal()]) {
                case 1:
                    b();
                    if (this.g != null) {
                        this.g.onAdviewGotAdFail(this.h);
                    }
                    break;
                case 2:
                    com.mediav.ads.sdk.e.c.o("渲染广告:静态图");
                    switch (j()[this.q.ordinal()]) {
                        case 1:
                            i2 = this.x;
                            i = this.y;
                            break;
                        case 2:
                            i2 = -2;
                            int[] iArrAo = com.mediav.ads.sdk.e.f.ao();
                            int i3 = (int) (((double) iArrAo[0]) * 0.75d);
                            int i4 = (int) (((double) iArrAo[1]) * 0.75d);
                            int width2 = this.k.cC.getWidth();
                            int height2 = this.k.cC.getHeight();
                            if (this.k.cC.getHeight() > i4) {
                                width = (int) ((((double) this.k.cC.getWidth()) / ((double) this.k.cC.getHeight())) * ((double) i4));
                            } else {
                                i4 = height2;
                                width = width2;
                            }
                            if (width > i3) {
                                width = i3;
                                height = (int) ((((double) this.k.cC.getHeight()) / ((double) this.k.cC.getWidth())) * ((double) i3));
                            } else {
                                height = i4;
                            }
                            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) getLayoutParams();
                            layoutParams.width = width;
                            layoutParams.height = height;
                            setLayoutParams(layoutParams);
                        default:
                            i = i2;
                            break;
                    }
                    RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(i2, i);
                    layoutParams2.addRule(13);
                    if (this.i != null) {
                        this.i.as();
                    }
                    this.i = new AdImageView(this.j, this.g, this, this.s);
                    addView(this.i, layoutParams2);
                    this.i.d(this.k);
                    if (this.q == AD_TYPE.INTERSTITIAL) {
                        e();
                    }
                    k.J().E().a(this.k, com.mediav.ads.sdk.c.f.IMP_AD);
                    break;
                case 3:
                    com.mediav.ads.sdk.e.c.o("渲染广告:MRAID");
                    ViewGroup.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(this.x, this.y);
                    this.n = new com.mediav.ads.sdk.view.b(this.j);
                    this.n.a(this.k, this.g, this, this.s);
                    addView(this.n, layoutParams3);
                    k.J().E().a(this.k, com.mediav.ads.sdk.c.f.IMP_AD);
                    break;
            }
            setClickable(true);
            this.w = false;
            bringChildToFront(this.r);
            bringChildToFront(this.u);
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("渲染广告:错误，Error Catched：" + e.getMessage());
        }
    }

    static /* synthetic */ void f(MediavAdView mediavAdView) {
        int width;
        int height;
        int i;
        int i2 = 0;
        try {
            com.mediav.ads.sdk.e.c.o("-------------------渲染广告-------------------");
            if (((Activity) mediavAdView.j).isFinishing()) {
                if (mediavAdView.k.cC.isRecycled()) {
                    return;
                }
                mediavAdView.k.cC.recycle();
                return;
            }
            if (!mediavAdView.t.booleanValue()) {
                mediavAdView.setBackgroundColor(Color.argb(180, 0, 0, 0));
            } else if (Build.VERSION.SDK_INT >= 16) {
                mediavAdView.setBackground(k.J().I());
            } else {
                mediavAdView.setBackgroundDrawable(k.J().I());
            }
            if (mediavAdView.h.getChildCount() != 0) {
                if (mediavAdView.i != null) {
                    mediavAdView.removeView(mediavAdView.i);
                }
                if (mediavAdView.n != null) {
                    mediavAdView.removeView(mediavAdView.n);
                }
            }
            switch (k()[mediavAdView.k.cA.ordinal()]) {
                case 1:
                    mediavAdView.b();
                    if (mediavAdView.g != null) {
                        mediavAdView.g.onAdviewGotAdFail(mediavAdView.h);
                    }
                    break;
                case 2:
                    com.mediav.ads.sdk.e.c.o("渲染广告:静态图");
                    switch (j()[mediavAdView.q.ordinal()]) {
                        case 1:
                            i2 = mediavAdView.x;
                            i = mediavAdView.y;
                            break;
                        case 2:
                            i2 = -2;
                            int[] iArrAo = com.mediav.ads.sdk.e.f.ao();
                            int i3 = (int) (((double) iArrAo[0]) * 0.75d);
                            int i4 = (int) (((double) iArrAo[1]) * 0.75d);
                            int width2 = mediavAdView.k.cC.getWidth();
                            int height2 = mediavAdView.k.cC.getHeight();
                            if (mediavAdView.k.cC.getHeight() > i4) {
                                width = (int) ((((double) mediavAdView.k.cC.getWidth()) / ((double) mediavAdView.k.cC.getHeight())) * ((double) i4));
                            } else {
                                i4 = height2;
                                width = width2;
                            }
                            if (width > i3) {
                                width = i3;
                                height = (int) ((((double) mediavAdView.k.cC.getHeight()) / ((double) mediavAdView.k.cC.getWidth())) * ((double) i3));
                            } else {
                                height = i4;
                            }
                            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) mediavAdView.getLayoutParams();
                            layoutParams.width = width;
                            layoutParams.height = height;
                            mediavAdView.setLayoutParams(layoutParams);
                        default:
                            i = i2;
                            break;
                    }
                    RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(i2, i);
                    layoutParams2.addRule(13);
                    if (mediavAdView.i != null) {
                        mediavAdView.i.as();
                    }
                    mediavAdView.i = new AdImageView(mediavAdView.j, mediavAdView.g, mediavAdView, mediavAdView.s);
                    mediavAdView.addView(mediavAdView.i, layoutParams2);
                    mediavAdView.i.d(mediavAdView.k);
                    if (mediavAdView.q == AD_TYPE.INTERSTITIAL) {
                        mediavAdView.e();
                    }
                    k.J().E().a(mediavAdView.k, com.mediav.ads.sdk.c.f.IMP_AD);
                    break;
                case 3:
                    com.mediav.ads.sdk.e.c.o("渲染广告:MRAID");
                    ViewGroup.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(mediavAdView.x, mediavAdView.y);
                    mediavAdView.n = new com.mediav.ads.sdk.view.b(mediavAdView.j);
                    mediavAdView.n.a(mediavAdView.k, mediavAdView.g, mediavAdView, mediavAdView.s);
                    mediavAdView.addView(mediavAdView.n, layoutParams3);
                    k.J().E().a(mediavAdView.k, com.mediav.ads.sdk.c.f.IMP_AD);
                    break;
            }
            mediavAdView.setClickable(true);
            mediavAdView.w = false;
            mediavAdView.bringChildToFront(mediavAdView.r);
            mediavAdView.bringChildToFront(mediavAdView.u);
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("渲染广告:错误，Error Catched：" + e.getMessage());
        }
    }

    private void g() {
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.x, this.y);
        this.n = new com.mediav.ads.sdk.view.b(this.j);
        this.n.a(this.k, this.g, this, this.s);
        addView(this.n, layoutParams);
    }

    private void h() {
        int i;
        int width;
        int height;
        int i2 = 0;
        switch (j()[this.q.ordinal()]) {
            case 1:
                i = this.x;
                i2 = this.y;
                break;
            case 2:
                i = -2;
                int[] iArrAo = com.mediav.ads.sdk.e.f.ao();
                int i3 = (int) (((double) iArrAo[0]) * 0.75d);
                int i4 = (int) (((double) iArrAo[1]) * 0.75d);
                int width2 = this.k.cC.getWidth();
                int height2 = this.k.cC.getHeight();
                if (this.k.cC.getHeight() > i4) {
                    width = (int) ((((double) this.k.cC.getWidth()) / ((double) this.k.cC.getHeight())) * ((double) i4));
                } else {
                    i4 = height2;
                    width = width2;
                }
                if (width > i3) {
                    width = i3;
                    height = (int) ((((double) this.k.cC.getHeight()) / ((double) this.k.cC.getWidth())) * ((double) i3));
                } else {
                    height = i4;
                }
                RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) getLayoutParams();
                layoutParams.width = width;
                layoutParams.height = height;
                setLayoutParams(layoutParams);
                i2 = -2;
                break;
            default:
                i = 0;
                break;
        }
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(i, i2);
        layoutParams2.addRule(13);
        if (this.i != null) {
            this.i.as();
        }
        this.i = new AdImageView(this.j, this.g, this, this.s);
        addView(this.i, layoutParams2);
        this.i.d(this.k);
        if (this.q == AD_TYPE.INTERSTITIAL && this.r == null) {
            this.r = new ImageButton(this.j);
            try {
                this.r.setBackgroundDrawable(k.J().H());
            } catch (Exception e) {
            }
            this.r.setScaleType(ImageView.ScaleType.FIT_XY);
            int measuredHeight = (int) (((((getMeasuredHeight() / 100.0f) - 1.0f) / 8.0f) + 1.0f) * 20.0f);
            RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams((int) (((double) measuredHeight) * com.mediav.ads.sdk.e.f.ap()), (int) (((double) measuredHeight) * com.mediav.ads.sdk.e.f.ap()));
            layoutParams3.addRule(11);
            addView(this.r, layoutParams3);
            this.r.setOnClickListener(new e(this));
        }
    }

    private static /* synthetic */ int[] j() {
        int[] iArr = B;
        if (iArr == null) {
            iArr = new int[AD_TYPE.valuesCustom().length];
            try {
                iArr[AD_TYPE.BANNER.ordinal()] = 1;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[AD_TYPE.INTERSTITIAL.ordinal()] = 2;
            } catch (NoSuchFieldError e2) {
            }
            B = iArr;
        }
        return iArr;
    }

    private static /* synthetic */ int[] k() {
        int[] iArr = C;
        if (iArr == null) {
            iArr = new int[com.mediav.ads.sdk.c.c.N().length];
            try {
                iArr[com.mediav.ads.sdk.c.c.IMAGE.ordinal()] = 2;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.c.MRAID.ordinal()] = 3;
            } catch (NoSuchFieldError e2) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.c.UNKOWN.ordinal()] = 1;
            } catch (NoSuchFieldError e3) {
            }
            C = iArr;
        }
        return iArr;
    }

    public void closeAds() {
        try {
            if (this.g != null) {
                this.g.onAdviewClosed(this.h);
            }
            setVisibility(8);
            this.v = false;
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("关闭广告失败: Error=" + e.getMessage());
        }
    }

    public void forceRefresh() {
        c();
    }

    @Override // android.view.ViewGroup
    protected void measureChild(View view, int i, int i2) {
        super.measureChild(view, i, i2);
    }

    @Override // android.view.ViewGroup
    protected void measureChildWithMargins(View view, int i, int i2, int i3, int i4) {
        super.measureChildWithMargins(view, i, i2, i3, i4);
    }

    public void onActivityFinishing() {
        try {
            removeAllViews();
            if (this.k.cC.isRecycled()) {
                return;
            }
            this.k.cC.recycle();
        } catch (Exception e) {
        }
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public void onGlobalLayout() {
        if (this.l.booleanValue()) {
            return;
        }
        if (com.mediav.ads.sdk.c.e.aS.booleanValue()) {
            this.h.c();
        }
        this.l = true;
    }

    @Override // android.widget.RelativeLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return super.onTouchEvent(motionEvent);
    }

    public void setAdEventListener(MediavAdEventListener mediavAdEventListener) {
        k.J().Y.add(new com.mediav.ads.sdk.b.a(mediavAdEventListener, this.h, this.s));
        if (mediavAdEventListener != null) {
            this.g = mediavAdEventListener;
        }
    }

    public void setAdRepeatTime(int i) {
        int i2 = i >= 20 ? i : 20;
        com.mediav.ads.sdk.c.d.aC = (i2 <= 60 ? i2 : 60) * 1000;
    }

    public void showAds() {
        try {
            if (this.w.booleanValue()) {
                return;
            }
            setVisibility(0);
            setClickable(true);
            this.v = true;
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("关闭广告失败: Error=" + e.getMessage());
        }
    }
}
