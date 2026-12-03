package com.mediav.ads.sdk.e;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Base64;
import java.io.ByteArrayOutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static synchronized String a(Drawable drawable) {
        String strEncodeToString;
        if (drawable != null) {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), drawable.getOpacity() != -1 ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            drawable.setBounds(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
            drawable.draw(canvas);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((bitmapCreateBitmap.getWidth() * bitmapCreateBitmap.getHeight()) << 2);
            bitmapCreateBitmap.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
            strEncodeToString = Base64.encodeToString(byteArrayOutputStream.toByteArray(), 0);
        } else {
            strEncodeToString = null;
        }
        return strEncodeToString;
    }

    private static synchronized Drawable k(String str) {
        byte[] bArrDecode;
        bArrDecode = Base64.decode(str.getBytes(), 0);
        return bArrDecode != null ? new BitmapDrawable(BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length)) : null;
    }
}
