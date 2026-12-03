package com.chartboost.sdk.impl;

import java.net.Proxy;
import java.net.URL;

/* JADX INFO: loaded from: classes.dex */
public final class dh {
    static String a(dg dgVar, Proxy.Type type, int i) {
        StringBuilder sb = new StringBuilder();
        sb.append(dgVar.c());
        sb.append(" ");
        if (a(dgVar, type)) {
            sb.append(dgVar.a());
        } else {
            sb.append(a(dgVar.a()));
        }
        sb.append(" ");
        sb.append(a(i));
        return sb.toString();
    }

    private static boolean a(dg dgVar, Proxy.Type type) {
        return !dgVar.k() && type == Proxy.Type.HTTP;
    }

    public static String a(URL url) {
        String file = url.getFile();
        if (file == null) {
            return "/";
        }
        return !file.startsWith("/") ? "/" + file : file;
    }

    public static String a(int i) {
        return i == 1 ? "HTTP/1.1" : "HTTP/1.0";
    }
}
