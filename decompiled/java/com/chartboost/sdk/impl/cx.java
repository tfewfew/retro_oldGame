package com.chartboost.sdk.impl;

import java.io.IOException;
import java.net.Authenticator;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.PasswordAuthentication;
import java.net.Proxy;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class cx {
    public static final cg a = new cg() { // from class: com.chartboost.sdk.impl.cx.1
        @Override // com.chartboost.sdk.impl.cg
        public cg.b a(Proxy proxy, URL url, List<cg.a> list) throws IOException {
            PasswordAuthentication passwordAuthenticationRequestPasswordAuthentication;
            int size = list.size();
            for (int i = 0; i < size; i++) {
                cg.a aVar = list.get(i);
                if ("Basic".equalsIgnoreCase(aVar.a()) && (passwordAuthenticationRequestPasswordAuthentication = Authenticator.requestPasswordAuthentication(url.getHost(), a(proxy, url), url.getPort(), url.getProtocol(), aVar.b(), aVar.a(), url, Authenticator.RequestorType.SERVER)) != null) {
                    return cg.b.a(passwordAuthenticationRequestPasswordAuthentication.getUserName(), new String(passwordAuthenticationRequestPasswordAuthentication.getPassword()));
                }
            }
            return null;
        }

        @Override // com.chartboost.sdk.impl.cg
        public cg.b b(Proxy proxy, URL url, List<cg.a> list) throws IOException {
            int size = list.size();
            for (int i = 0; i < size; i++) {
                cg.a aVar = list.get(i);
                if ("Basic".equalsIgnoreCase(aVar.a())) {
                    InetSocketAddress inetSocketAddress = (InetSocketAddress) proxy.address();
                    PasswordAuthentication passwordAuthenticationRequestPasswordAuthentication = Authenticator.requestPasswordAuthentication(inetSocketAddress.getHostName(), a(proxy, url), inetSocketAddress.getPort(), url.getProtocol(), aVar.b(), aVar.a(), url, Authenticator.RequestorType.PROXY);
                    if (passwordAuthenticationRequestPasswordAuthentication != null) {
                        return cg.b.a(passwordAuthenticationRequestPasswordAuthentication.getUserName(), new String(passwordAuthenticationRequestPasswordAuthentication.getPassword()));
                    }
                }
            }
            return null;
        }

        private InetAddress a(Proxy proxy, URL url) throws IOException {
            return (proxy == null || proxy.type() == Proxy.Type.DIRECT) ? InetAddress.getByName(url.getHost()) : ((InetSocketAddress) proxy.address()).getAddress();
        }
    };

    public static dg a(cg cgVar, di diVar, Proxy proxy) throws IOException {
        String str;
        String str2;
        if (diVar.c() == 401) {
            str = "WWW-Authenticate";
            str2 = "Authorization";
        } else if (diVar.c() == 407) {
            str = "Proxy-Authenticate";
            str2 = "Proxy-Authorization";
        } else {
            throw new IllegalArgumentException();
        }
        List<cg.a> listA = a(diVar.g(), str);
        if (listA.isEmpty()) {
            return null;
        }
        dg dgVarA = diVar.a();
        cg.b bVarB = diVar.c() == 407 ? cgVar.b(proxy, dgVarA.a(), listA) : cgVar.a(proxy, dgVarA.a(), listA);
        if (bVarB == null) {
            return null;
        }
        return dgVarA.f().a(str2, bVarB.a()).a();
    }

    private static List<cg.a> a(cw cwVar, String str) {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < cwVar.a(); i++) {
            if (str.equalsIgnoreCase(cwVar.a(i))) {
                String strB = cwVar.b(i);
                int iA = 0;
                while (iA < strB.length()) {
                    int iA2 = cv.a(strB, iA, " ");
                    String strTrim = strB.substring(iA, iA2).trim();
                    int iA3 = cv.a(strB, iA2);
                    if (!strB.regionMatches(true, iA3, "realm=\"", 0, "realm=\"".length())) {
                        break;
                    }
                    int length = "realm=\"".length() + iA3;
                    int iA4 = cv.a(strB, length, "\"");
                    String strSubstring = strB.substring(length, iA4);
                    iA = cv.a(strB, cv.a(strB, iA4 + 1, ",") + 1);
                    arrayList.add(new cg.a(strTrim, strSubstring));
                }
            }
        }
        return arrayList;
    }
}
