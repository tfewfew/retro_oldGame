package com.chartboost.sdk.impl;

import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class ds {
    final byte[] b;
    private transient int d;
    private transient String e;
    private static final char[] c = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    public static final ds a = a(new byte[0]);

    ds(byte[] bArr) {
        this.b = bArr;
    }

    public static ds a(byte... bArr) {
        return new ds((byte[]) bArr.clone());
    }

    public static ds a(String str) {
        try {
            ds dsVar = new ds(str.getBytes("UTF-8"));
            dsVar.e = str;
            return dsVar;
        } catch (UnsupportedEncodingException e) {
            throw new AssertionError(e);
        }
    }

    public String a() {
        String str = this.e;
        if (str != null) {
            return str;
        }
        try {
            String str2 = new String(this.b, "UTF-8");
            this.e = str2;
            return str2;
        } catch (UnsupportedEncodingException e) {
            throw new AssertionError(e);
        }
    }

    public String b() {
        return dp.a(this.b);
    }

    public String c() {
        char[] cArr = new char[this.b.length * 2];
        int i = 0;
        for (byte b : this.b) {
            int i2 = i + 1;
            cArr[i] = c[(b >> 4) & 15];
            i = i2 + 1;
            cArr[i2] = c[b & 15];
        }
        return new String(cArr);
    }

    public boolean b(String str) {
        if (str == null || this.b.length != str.length()) {
            return false;
        }
        if (str == this.e) {
            return true;
        }
        for (int i = 0; i < this.b.length; i++) {
            if (this.b[i] != str.charAt(i)) {
                return false;
            }
        }
        return true;
    }

    public ds d() {
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.b.length) {
                byte b = this.b[i2];
                if (b < 65 || b > 90) {
                    i = i2 + 1;
                } else {
                    byte[] bArr = (byte[]) this.b.clone();
                    bArr[i2] = (byte) (b + 32);
                    for (int i3 = i2 + 1; i3 < bArr.length; i3++) {
                        byte b2 = bArr[i3];
                        if (b2 >= 65 && b2 <= 90) {
                            bArr[i3] = (byte) (b2 + 32);
                        }
                    }
                    return new ds(bArr);
                }
            } else {
                return this;
            }
        }
    }

    public int e() {
        return this.b.length;
    }

    public byte[] f() {
        return (byte[]) this.b.clone();
    }

    public boolean equals(Object o) {
        return o == this || ((o instanceof ds) && Arrays.equals(((ds) o).b, this.b));
    }

    public int hashCode() {
        int i = this.d;
        if (i != 0) {
            return i;
        }
        int iHashCode = Arrays.hashCode(this.b);
        this.d = iHashCode;
        return iHashCode;
    }

    public String toString() {
        if (this.b.length == 0) {
            return "ByteString[size=0]";
        }
        if (this.b.length <= 16) {
            return String.format("ByteString[size=%s data=%s]", Integer.valueOf(this.b.length), c());
        }
        try {
            return String.format("ByteString[size=%s md5=%s]", Integer.valueOf(this.b.length), a(MessageDigest.getInstance("MD5").digest(this.b)).c());
        } catch (NoSuchAlgorithmException e) {
            throw new AssertionError();
        }
    }
}
