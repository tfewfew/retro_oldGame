package com.chartboost.sdk.Libraries;

import com.chartboost.sdk.CBPreferences;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static final f.a a = f.a(f.b(), new f.e() { // from class: com.chartboost.sdk.Libraries.a.1
        @Override // com.chartboost.sdk.Libraries.f.a
        public boolean a(Object obj) {
            int iIntValue = ((Number) obj).intValue();
            return iIntValue >= 200 && iIntValue < 300;
        }

        @Override // com.chartboost.sdk.Libraries.f.a
        public String a() {
            return "Must be a valid status code (>=200 && <300)";
        }
    });

    public static String a(CBPreferences cBPreferences) {
        return "Chartboost-Android-SDK" + cBPreferences.getUserAgentSuffix() + " 4.1.1";
    }
}
