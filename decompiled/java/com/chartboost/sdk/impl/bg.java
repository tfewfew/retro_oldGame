package com.chartboost.sdk.impl;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.widget.ImageView;

/* JADX INFO: loaded from: classes.dex */
public class bg extends ImageView {
    private com.chartboost.sdk.Libraries.i a;

    public bg(Context context) {
        super(context);
        this.a = null;
    }

    public void a(com.chartboost.sdk.Libraries.i iVar) {
        if (this.a != iVar) {
            this.a = iVar;
            setImageDrawable(new BitmapDrawable(iVar.f()));
        }
    }

    @Override // android.widget.ImageView
    public void setImageBitmap(Bitmap adImage) {
        this.a = null;
        setImageDrawable(new BitmapDrawable(adImage));
    }
}
