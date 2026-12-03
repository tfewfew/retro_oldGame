package com.mediav.ads.sdk.f;

import android.content.ContentValues;
import android.graphics.Bitmap;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public com.mediav.ads.sdk.c.c cA;
    public Bitmap cC;
    public String cD;
    public long cj;
    public long cs;
    public long ct;
    public long cu;
    public long cv;
    public com.mediav.ads.sdk.c.a cw;
    public String ck = null;
    public String cl = null;
    public String cm = null;
    public ArrayList cn = new ArrayList();
    public ArrayList co = new ArrayList();
    public HashMap cp = new HashMap();
    public String cq = "";
    public String cr = null;
    public String cx = null;
    public String cy = null;
    public String cz = null;
    public String cB = null;

    private static String a(ArrayList arrayList) throws UnsupportedEncodingException {
        StringBuilder sb = new StringBuilder();
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            String strEncode = URLEncoder.encode((String) arrayList.get(i), "UTF-8");
            if (i != size - 1) {
                sb.append(String.valueOf(strEncode) + ",");
            } else {
                sb.append(strEncode);
            }
        }
        return sb.toString();
    }

    private ContentValues ax() {
        ContentValues contentValues = new ContentValues();
        contentValues.put("mid", Long.valueOf(this.cj));
        contentValues.put("adspaceid", this.cl);
        contentValues.put("bannerid", this.ck);
        contentValues.put("impid", this.cm);
        contentValues.put("imp", a(this.co));
        contentValues.put("click_tk", a(this.cn));
        return contentValues;
    }
}
