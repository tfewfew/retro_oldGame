package com.mediav.ads.sdk.adcore;

/* JADX INFO: loaded from: classes.dex */
public enum AD_TYPE {
    BANNER,
    INTERSTITIAL;

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static AD_TYPE[] valuesCustom() {
        AD_TYPE[] ad_typeArrValuesCustom = values();
        int length = ad_typeArrValuesCustom.length;
        AD_TYPE[] ad_typeArr = new AD_TYPE[length];
        System.arraycopy(ad_typeArrValuesCustom, 0, ad_typeArr, 0, length);
        return ad_typeArr;
    }
}
