package com.mediav.ads.sdk.c;

/* JADX INFO: loaded from: classes.dex */
public enum a {
    UNKOWN,
    PAGE,
    SYS_BROWSER,
    DOWNLAND;

    public static a[] M() {
        a[] aVarArrValues = values();
        int length = aVarArrValues.length;
        a[] aVarArr = new a[length];
        System.arraycopy(aVarArrValues, 0, aVarArr, 0, length);
        return aVarArr;
    }
}
