package com.chartboost.sdk.Libraries;

import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class b {
    public static byte[] a(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-1");
            messageDigest.update(bArr);
            return messageDigest.digest();
        } catch (NoSuchAlgorithmException e) {
            return null;
        }
    }

    public static String b(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        return String.format(Locale.US, "%0" + (bArr.length << 1) + "x", new BigInteger(1, bArr));
    }

    public static byte[] a(String str) {
        byte b;
        byte[] bytes = str.getBytes();
        int length = bytes.length;
        byte[] bArr = new byte[length / 2];
        for (int i = 0; i < length; i += 2) {
            byte b2 = bytes[i];
            byte b3 = bytes[i + 1];
            if (48 <= b2 && b2 <= 57) {
                b = (byte) (((b2 - 48) * 16) + 0);
            } else if (97 <= b2 && b2 <= 102) {
                b = (byte) ((((b2 - 97) + 10) * 16) + 0);
            } else {
                b = (65 > b2 || b2 > 70) ? (byte) 0 : (byte) ((((b2 - 65) + 10) * 16) + 0);
            }
            if (48 <= b3 && b3 <= 57) {
                b = (byte) (b + (b3 - 48));
            } else if (97 <= b3 && b3 <= 102) {
                b = (byte) (b + (b3 - 97) + 10);
            } else if (65 <= b3 && b3 <= 70) {
                b = (byte) (b + (b3 - 65) + 10);
            }
            bArr[i / 2] = b;
        }
        return bArr;
    }
}
