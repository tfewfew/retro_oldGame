package com.mediav.ads.sdk.c;

/* JADX INFO: loaded from: classes.dex */
public enum f {
    IMP_AD,
    CLICK_AD,
    OPEN_APP,
    DOWNLOAD_APP,
    INSTALL_APP,
    ACTIVE_APP;

    public static f[] O() {
        f[] fVarArrValues = values();
        int length = fVarArrValues.length;
        f[] fVarArr = new f[length];
        System.arraycopy(fVarArrValues, 0, fVarArr, 0, length);
        return fVarArr;
    }
}
