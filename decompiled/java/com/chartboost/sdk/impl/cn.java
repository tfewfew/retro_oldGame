package com.chartboost.sdk.impl;

import java.io.IOException;
import java.net.URL;

/* JADX INFO: loaded from: classes.dex */
public final class cn {
    final String a;
    final int b;
    final String c;
    final String d;

    public cn(String str, int i, String str2, String str3) {
        if (str == null) {
            throw new NullPointerException("host == null");
        }
        if (str2 == null) {
            throw new NullPointerException("userAgent == null");
        }
        this.a = str;
        this.b = i;
        this.c = str2;
        this.d = str3;
    }

    String a() {
        return "CONNECT " + this.a + ":" + this.b + " HTTP/1.1";
    }

    dg b() throws IOException {
        dg.b bVarA = new dg.b().a(new URL("https", this.a, this.b, "/"));
        bVarA.a("Host", this.b == cs.a("https") ? this.a : this.a + ":" + this.b);
        bVarA.a("User-Agent", this.c);
        if (this.d != null) {
            bVarA.a("Proxy-Authorization", this.d);
        }
        bVarA.a("Proxy-Connection", "Keep-Alive");
        return bVarA.a();
    }
}
