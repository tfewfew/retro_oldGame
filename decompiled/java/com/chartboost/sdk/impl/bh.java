package com.chartboost.sdk.impl;

import android.content.Context;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class bh extends bg {
    private boolean a;
    private Rect b;

    protected abstract void a(MotionEvent motionEvent);

    public bh(Context context) {
        super(context);
        this.a = false;
        this.b = new Rect();
        a();
    }

    private void a() {
        this.a = false;
        setOnTouchListener(new View.OnTouchListener() { // from class: com.chartboost.sdk.impl.bh.1
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View v, MotionEvent event) {
                boolean zA = a(v, event);
                switch (event.getActionMasked()) {
                    case 0:
                        a(zA);
                        return zA;
                    case 1:
                        if (bh.this.getVisibility() == 0 && bh.this.isEnabled() && zA) {
                            bh.this.a(event);
                        }
                        a(false);
                        return true;
                    case 2:
                        a(zA);
                        return true;
                    case 3:
                    case 4:
                        a(false);
                        return true;
                    default:
                        return true;
                }
            }

            private boolean a(View view, MotionEvent motionEvent) {
                view.getLocalVisibleRect(bh.this.b);
                bh.this.b.left += view.getPaddingLeft();
                bh.this.b.top += view.getPaddingTop();
                bh.this.b.right -= view.getPaddingRight();
                bh.this.b.bottom -= view.getPaddingBottom();
                return bh.this.b.contains(Math.round(motionEvent.getX()), Math.round(motionEvent.getY()));
            }

            private void a(boolean z) {
                if (z) {
                    if (!bh.this.a) {
                        if (bh.this.getDrawable() != null) {
                            bh.this.getDrawable().setColorFilter(1996488704, PorterDuff.Mode.SRC_ATOP);
                        } else if (bh.this.getBackground() != null) {
                            bh.this.getBackground().setColorFilter(1996488704, PorterDuff.Mode.SRC_ATOP);
                        }
                        bh.this.invalidate();
                        bh.this.a = true;
                        return;
                    }
                    return;
                }
                if (bh.this.a) {
                    if (bh.this.getDrawable() != null) {
                        bh.this.getDrawable().clearColorFilter();
                    } else if (bh.this.getBackground() != null) {
                        bh.this.getBackground().clearColorFilter();
                    }
                    bh.this.invalidate();
                    bh.this.a = false;
                }
            }
        });
    }
}
