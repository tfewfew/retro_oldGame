package com.chartboost.sdk.impl;

import android.content.Context;
import android.media.MediaPlayer;
import android.widget.VideoView;

/* JADX INFO: loaded from: classes.dex */
public class al extends VideoView {
    private int a;
    private int b;

    public al(Context context) {
        super(context);
        this.a = 0;
        this.b = 0;
    }

    @Override // android.widget.VideoView, android.view.SurfaceView, android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int iMin;
        int iMin2;
        int defaultSize = getDefaultSize(0, widthMeasureSpec);
        int defaultSize2 = getDefaultSize(0, heightMeasureSpec);
        if (this.a <= 0 || this.b <= 0) {
            iMin = defaultSize2;
            iMin2 = defaultSize;
        } else {
            iMin = Math.min(defaultSize2, Math.round((this.b / this.a) * defaultSize));
            iMin2 = Math.min(defaultSize, Math.round(defaultSize2 * (this.a / this.b)));
        }
        setMeasuredDimension(iMin2, iMin);
    }

    public void a(MediaPlayer mediaPlayer) {
        this.a = mediaPlayer.getVideoWidth();
        this.b = mediaPlayer.getVideoHeight();
    }
}
