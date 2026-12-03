package com.chartboost.sdk.impl;

import android.content.Context;
import android.graphics.Point;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.support.v4.view.ViewCompat;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.AlphaAnimation;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Libraries.CBLogging;

/* JADX INFO: loaded from: classes.dex */
public final class am extends RelativeLayout implements MediaPlayer.OnCompletionListener, MediaPlayer.OnErrorListener, MediaPlayer.OnPreparedListener, bn.a {
    private static Handler k = new Handler();
    private RelativeLayout a;
    private ak b;
    private ak c;
    private bh d;
    private TextView e;
    private ah f;
    private al g;
    private ae h;
    private boolean i;
    private boolean j;
    private Runnable l;
    private Runnable m;
    private Runnable n;

    public am(Context context, ae aeVar) {
        super(context);
        this.i = false;
        this.j = false;
        this.l = new Runnable() { // from class: com.chartboost.sdk.impl.am.2
            @Override // java.lang.Runnable
            public void run() {
                am.this.d(false);
            }
        };
        this.m = new Runnable() { // from class: com.chartboost.sdk.impl.am.3
            @Override // java.lang.Runnable
            public void run() {
                am.this.b.setVisibility(8);
                am.this.f.setVisibility(8);
                am.this.c.setVisibility(8);
                am.this.d.setEnabled(false);
            }
        };
        this.n = new Runnable() { // from class: com.chartboost.sdk.impl.am.4
            private int b = 0;

            @Override // java.lang.Runnable
            public void run() {
                if (am.this.g.isPlaying()) {
                    int currentPosition = am.this.g.getCurrentPosition();
                    if (currentPosition > 0) {
                        am.this.h.x = currentPosition;
                    }
                    am.this.f.a(currentPosition / am.this.g.getDuration());
                    int i = currentPosition / 1000;
                    if (this.b != i) {
                        this.b = i;
                        am.this.e.setText(String.format("%02d:%02d", Integer.valueOf(i / 60), Integer.valueOf(i % 60)));
                    }
                }
                if (am.this.h.e().f() && am.this.h.e().g.getVisibility() == 8) {
                    am.this.h.a(true, (View) am.this.h.e().g);
                }
                am.k.removeCallbacks(am.this.n);
                am.k.postDelayed(am.this.n, 16L);
            }
        };
        this.h = aeVar;
        a(context);
    }

    private void a(Context context) {
        Context context2 = getContext();
        float f = getContext().getResources().getDisplayMetrics().density;
        int iRound = Math.round(f * 10.0f);
        this.g = new al(context2);
        this.h.e().a(this.g);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
        layoutParams.addRule(13);
        addView(this.g, layoutParams);
        this.a = new RelativeLayout(context2);
        this.b = new ak(context2);
        this.b.setVisibility(8);
        this.b.setGravity(21);
        com.chartboost.sdk.Libraries.i iVar = this.h.t;
        Point pointB = this.h.b("video-click-button");
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-1, Math.round((iVar.c() / iVar.g()) + (6.0f * f)));
        layoutParams2.addRule(10);
        this.a.addView(this.b, layoutParams2);
        this.d = new bh(context2) { // from class: com.chartboost.sdk.impl.am.1
            @Override // com.chartboost.sdk.impl.bh
            protected void a(MotionEvent motionEvent) {
                am.this.h.a((String) null, com.chartboost.sdk.Libraries.e.a(com.chartboost.sdk.Libraries.e.a("paused", 1)));
                com.chartboost.sdk.Tracking.a.a("install-button", am.this.h.A, am.this.h.C, Math.round(motionEvent.getX()), Math.round(motionEvent.getY()));
            }
        };
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.leftMargin = Math.round(pointB.x / iVar.g());
        layoutParams3.topMargin = Math.round(pointB.y / iVar.g());
        this.h.a(layoutParams3, iVar, 1.0f);
        this.b.addView(this.d, layoutParams3);
        this.d.a(iVar);
        this.c = new ak(context2);
        this.c.setVisibility(8);
        RelativeLayout.LayoutParams layoutParams4 = new RelativeLayout.LayoutParams(-1, Math.round(32.5f * f));
        layoutParams4.addRule(12);
        this.a.addView(this.c, layoutParams4);
        this.c.setGravity(16);
        this.c.setPadding(iRound, iRound, iRound, iRound);
        this.e = new TextView(context2);
        this.e.setTextColor(-1);
        this.e.setTextSize(2, 11.0f);
        this.e.setText("00:00");
        this.e.setGravity(17);
        this.e.setPadding(0, 0, 16, 0);
        this.e.setSingleLine();
        this.c.addView(this.e, new LinearLayout.LayoutParams(Math.round(48.0f * f), -1));
        this.f = new ah(context2);
        this.f.setVisibility(8);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, Math.round(f * 10.0f));
        layoutParams5.setMargins(iRound, iRound, iRound, iRound);
        this.c.addView(this.f, layoutParams5);
        RelativeLayout.LayoutParams layoutParams6 = new RelativeLayout.LayoutParams(-1, -1);
        layoutParams6.addRule(6, this.g.getId());
        layoutParams6.addRule(8, this.g.getId());
        layoutParams6.addRule(5, this.g.getId());
        layoutParams6.addRule(7, this.g.getId());
        addView(this.a, layoutParams6);
        a();
    }

    @Override // android.view.View
    public void setEnabled(boolean enabled) {
        super.setEnabled(enabled);
        this.d.setEnabled(enabled);
        if (enabled) {
            a(false);
        }
    }

    public void a(MediaPlayer mediaPlayer) {
        this.g.a(mediaPlayer);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        k.removeCallbacks(this.n);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent e) {
        if (!this.g.isPlaying() || e.getActionMasked() != 0) {
            return false;
        }
        if (this.h != null) {
            com.chartboost.sdk.Tracking.a.d(this.h.A, this.h.C, this.i);
        }
        d(true);
        return true;
    }

    @Override // android.media.MediaPlayer.OnCompletionListener
    public void onCompletion(MediaPlayer arg0) {
        this.h.x = this.g.getDuration();
        if (this.h.e() != null) {
            this.h.e().e();
        }
    }

    @Override // android.media.MediaPlayer.OnPreparedListener
    public void onPrepared(MediaPlayer mp) {
        a(mp);
        this.h.e().a();
    }

    @Override // android.media.MediaPlayer.OnErrorListener
    public boolean onError(MediaPlayer mp, int what, int extra) {
        CBLogging.b("VideoError", String.format("Video onError what extra: %d %d", Integer.valueOf(what), Integer.valueOf(extra)));
        this.h.e().j();
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(boolean z) {
        a(!this.i, z);
    }

    protected void a(boolean z, boolean z2) {
        k.removeCallbacks(this.l);
        k.removeCallbacks(this.m);
        if (this.h.l && this.h.n() && z != this.i) {
            this.i = z;
            AlphaAnimation alphaAnimation = this.i ? new AlphaAnimation(0.0f, 1.0f) : new AlphaAnimation(1.0f, 0.0f);
            alphaAnimation.setDuration(100 * ((long) (z2 ? 1 : 2)));
            alphaAnimation.setFillAfter(true);
            if (!this.j) {
                this.b.setVisibility(0);
                this.b.startAnimation(alphaAnimation);
                this.d.setEnabled(true);
            }
            this.f.setVisibility(0);
            this.c.setVisibility(0);
            this.c.startAnimation(alphaAnimation);
            if (this.i) {
                k.postDelayed(this.l, 3000L);
            } else {
                k.postDelayed(this.m, alphaAnimation.getDuration());
            }
        }
    }

    public void a(boolean z) {
        k.removeCallbacks(this.l);
        k.removeCallbacks(this.m);
        if (z) {
            if (!this.j) {
                this.b.setVisibility(0);
            }
            this.f.setVisibility(0);
            this.c.setVisibility(0);
            this.d.setEnabled(true);
        } else {
            this.b.clearAnimation();
            this.c.clearAnimation();
            this.b.setVisibility(8);
            this.f.setVisibility(8);
            this.c.setVisibility(8);
            this.d.setEnabled(false);
        }
        this.i = z;
    }

    public void b(boolean z) {
        setBackgroundColor(z ? ViewCompat.MEASURED_STATE_MASK : 0);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        if (!z) {
            layoutParams.addRule(6, this.g.getId());
            layoutParams.addRule(8, this.g.getId());
            layoutParams.addRule(5, this.g.getId());
            layoutParams.addRule(7, this.g.getId());
        }
        this.a.setLayoutParams(layoutParams);
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public void a() {
        b(CBPreferences.getInstance().getOrientation().isPortrait());
        requestLayout();
    }

    @Override // com.chartboost.sdk.impl.bn.a
    public View b() {
        return this;
    }

    public al c() {
        return this.g;
    }

    public ah d() {
        return this.f;
    }

    public void a(int i) {
        this.b.setBackgroundColor(i);
        this.c.setBackgroundColor(i);
    }

    public void e() {
        this.b.setVisibility(8);
        this.j = true;
        this.d.setEnabled(false);
    }

    public void c(boolean z) {
        this.e.setVisibility(z ? 0 : 8);
    }

    public void a(String str) {
        this.g.setOnCompletionListener(this);
        this.g.setOnErrorListener(this);
        this.g.setOnPreparedListener(this);
        this.g.setVideoURI(Uri.parse(str));
    }

    public void f() {
        CBLogging.e(this, String.format("starting video ad playback, 0s / %d", Integer.valueOf(this.g.getDuration())));
        this.g.start();
        k.removeCallbacks(this.n);
        k.postDelayed(this.n, 16L);
    }

    public void g() {
        CBLogging.e(this, String.format("stopping video ad playback, %d / %d", Integer.valueOf(this.g.getCurrentPosition()), Integer.valueOf(this.g.getDuration())));
        if (this.g.isPlaying()) {
            this.h.x = this.g.getCurrentPosition();
            this.g.pause();
        }
        this.h.e().c.postInvalidate();
        k.removeCallbacks(this.n);
    }

    public void h() {
        if (this.g.isPlaying()) {
            this.h.x = this.g.getCurrentPosition();
        }
        this.g.pause();
        k.removeCallbacks(this.n);
    }

    public void i() {
        this.g.setVisibility(8);
        invalidate();
    }

    public boolean j() {
        return this.g.isPlaying();
    }
}
