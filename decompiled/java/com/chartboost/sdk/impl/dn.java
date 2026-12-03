package com.chartboost.sdk.impl;

import java.io.IOException;
import java.net.ProtocolException;

/* JADX INFO: loaded from: classes.dex */
public final class dn {
    private final String a;
    private final int b;
    private final int c;
    private final String d;

    public dn(String str) throws IOException {
        int iCharAt;
        String strSubstring;
        int i = 9;
        if (str.startsWith("HTTP/1.")) {
            if (str.length() < 9 || str.charAt(8) != ' ') {
                throw new ProtocolException("Unexpected status line: " + str);
            }
            iCharAt = str.charAt(7) - '0';
            if (iCharAt < 0 || iCharAt > 9) {
                throw new ProtocolException("Unexpected status line: " + str);
            }
        } else if (str.startsWith("ICY ")) {
            iCharAt = 0;
            i = 4;
        } else {
            throw new ProtocolException("Unexpected status line: " + str);
        }
        if (str.length() < i + 3) {
            throw new ProtocolException("Unexpected status line: " + str);
        }
        try {
            int i2 = Integer.parseInt(str.substring(i, i + 3));
            if (str.length() <= i + 3) {
                strSubstring = "";
            } else {
                if (str.charAt(i + 3) != ' ') {
                    throw new ProtocolException("Unexpected status line: " + str);
                }
                strSubstring = str.substring(i + 4);
            }
            this.d = strSubstring;
            this.c = i2;
            this.a = str;
            this.b = iCharAt;
        } catch (NumberFormatException e) {
            throw new ProtocolException("Unexpected status line: " + str);
        }
    }

    public String a() {
        return this.a;
    }

    public int b() {
        if (this.b != -1) {
            return this.b;
        }
        return 1;
    }

    public int c() {
        return this.c;
    }

    public String d() {
        return this.d;
    }
}
