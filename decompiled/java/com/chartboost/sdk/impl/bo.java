package com.chartboost.sdk.impl;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.Handler;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Libraries.CBOrientation;

/* JADX INFO: loaded from: classes.dex */
public final class bo extends bk {
    private Handler a;
    private float b;
    private long c;
    private Paint d;
    private Paint e;
    private Path f;
    private Path g;
    private RectF h;
    private RectF i;
    private Runnable j;

    static /* synthetic */ float a(bo boVar, float f) {
        float f2 = boVar.b + f;
        boVar.b = f2;
        return f2;
    }

    static /* synthetic */ float b(bo boVar, float f) {
        float f2 = boVar.b - f;
        boVar.b = f2;
        return f2;
    }

    public bo(Context context) {
        super(context);
        this.j = new Runnable() { // from class: com.chartboost.sdk.impl.bo.1
            @Override // java.lang.Runnable
            public void run() {
                CBOrientation.Difference forcedOrientationDifference = CBPreferences.getInstance().getForcedOrientationDifference();
                float f = bo.this.getContext().getResources().getDisplayMetrics().density;
                bo.a(bo.this, 60.0f * f * 0.016666668f);
                float width = (forcedOrientationDifference.isOdd() ? bo.this.getWidth() : bo.this.getHeight()) - (f * 9.0f);
                if (bo.this.b > width) {
                    bo.b(bo.this, width * 2.0f);
                }
                if (bo.this.getWindowVisibility() == 0) {
                    bo.this.invalidate();
                }
            }
        };
        a(context);
    }

    private void a(Context context) {
        float f = context.getResources().getDisplayMetrics().density;
        this.b = 0.0f;
        this.a = new Handler();
        this.c = (long) (System.nanoTime() / 1000000.0d);
        this.d = new Paint();
        this.d.setColor(-1);
        this.d.setStyle(Paint.Style.STROKE);
        this.d.setStrokeWidth(f * 3.0f);
        this.d.setAntiAlias(true);
        this.e = new Paint();
        this.e.setColor(-1);
        this.e.setStyle(Paint.Style.FILL);
        this.e.setAntiAlias(true);
        this.f = new Path();
        this.g = new Path();
        this.i = new RectF();
        this.h = new RectF();
    }

    @Override // com.chartboost.sdk.impl.bk
    protected void a(Canvas canvas) {
        float f = getContext().getResources().getDisplayMetrics().density;
        CBOrientation.Difference forcedOrientationDifference = CBPreferences.getInstance().getForcedOrientationDifference();
        canvas.save();
        if (forcedOrientationDifference.isReverse()) {
            canvas.rotate(180.0f, getWidth() / 2.0f, getHeight() / 2.0f);
        }
        this.h.set(0.0f, 0.0f, getWidth(), getHeight());
        this.h.inset(1.5f * f, 1.5f * f);
        float width = (forcedOrientationDifference.isOdd() ? getWidth() : getHeight()) / 2.0f;
        canvas.drawRoundRect(this.h, width, width, this.d);
        this.i.set(this.h);
        this.i.inset(3.0f * f, f * 3.0f);
        float fWidth = (forcedOrientationDifference.isOdd() ? this.i.width() : this.i.height()) / 2.0f;
        this.f.reset();
        this.f.addRoundRect(this.i, fWidth, fWidth, Path.Direction.CW);
        float fWidth2 = forcedOrientationDifference.isOdd() ? this.i.width() : this.i.height();
        this.g.reset();
        if (forcedOrientationDifference.isOdd()) {
            this.g.moveTo(fWidth2, 0.0f);
            this.g.lineTo(fWidth2, fWidth2);
            this.g.lineTo(0.0f, fWidth2 * 2.0f);
            this.g.lineTo(0.0f, fWidth2);
        } else {
            this.g.moveTo(0.0f, fWidth2);
            this.g.lineTo(fWidth2, fWidth2);
            this.g.lineTo(fWidth2 * 2.0f, 0.0f);
            this.g.lineTo(fWidth2, 0.0f);
        }
        this.g.close();
        canvas.save();
        boolean z = true;
        try {
            canvas.clipPath(this.f);
        } catch (UnsupportedOperationException e) {
            z = false;
        }
        if (z) {
            float f2 = -fWidth2;
            float f3 = this.b;
            while (true) {
                f2 += f3;
                if (f2 >= (forcedOrientationDifference.isOdd() ? this.i.height() : this.i.width()) + fWidth2) {
                    break;
                }
                float f4 = (forcedOrientationDifference.isOdd() ? this.i.top : this.i.left) + f2;
                canvas.save();
                if (forcedOrientationDifference.isOdd()) {
                    canvas.translate(this.i.left, f4);
                } else {
                    canvas.translate(f4, this.i.top);
                }
                canvas.drawPath(this.g, this.e);
                canvas.restore();
                f3 = 2.0f * fWidth2;
            }
        }
        canvas.restore();
        canvas.restore();
        long jMax = Math.max(0L, 16 - (((long) (System.nanoTime() / 1000000.0d)) - this.c));
        this.a.removeCallbacks(this.j);
        this.a.postDelayed(this.j, jMax);
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        this.a.removeCallbacks(this.j);
        if (visibility == 0) {
            this.a.post(this.j);
        }
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.a.removeCallbacks(this.j);
        this.a.post(this.j);
    }

    @Override // com.chartboost.sdk.impl.bk, android.view.View
    protected void onDetachedFromWindow() {
        this.a.removeCallbacks(this.j);
        super.onDetachedFromWindow();
    }
}
