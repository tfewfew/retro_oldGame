package com.mediav.ads.sdk.c;

/* JADX INFO: loaded from: classes.dex */
public enum c {
    UNKOWN,
    IMAGE,
    MRAID;

    public static c[] N() {
        c[] cVarArrValues = values();
        int length = cVarArrValues.length;
        c[] cVarArr = new c[length];
        System.arraycopy(cVarArrValues, 0, cVarArr, 0, length);
        return cVarArr;
    }
}
