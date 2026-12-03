package com.chartboost.sdk.Libraries;

import com.chartboost.sdk.CBPreferences;

/* JADX INFO: loaded from: classes.dex */
public class NaCl {
    private static boolean a;

    public static native byte[] decrypt(byte[] bArr, byte[] bArr2, byte[] bArr3, byte[] bArr4);

    public static native byte[] encrypt(byte[] bArr, byte[] bArr2, byte[] bArr3, byte[] bArr4);

    public static native j keypair();

    public static native byte[] randombytes(int i);

    static {
        System.loadLibrary("chartboost");
        a = false;
    }

    public static byte[] a() {
        String appPublicKey = CBPreferences.getInstance().getAppPublicKey();
        if (appPublicKey == null) {
            if (a) {
                return null;
            }
            CBLogging.a("The Chartboost public key is *not* set. The Store requires this to be set.");
            a = true;
            return null;
        }
        if (appPublicKey.length() == 64) {
            return b.a(appPublicKey);
        }
        if (a) {
            return null;
        }
        CBLogging.a("The Chartboost public key is *not* valid. The Store requires this to be properly set.");
        a = true;
        return null;
    }
}
