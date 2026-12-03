package com.mediav.ads.sdk.model;

import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public final class p {
    private static /* synthetic */ int[] aq;
    private final int am;
    private final int an;
    private final int ao;
    private final int ap;

    private static String K() {
        try {
            return new StringBuilder().append(System.currentTimeMillis()).append(new Random(System.currentTimeMillis()).nextInt()).append(com.mediav.ads.sdk.e.f.ai().hashCode()).toString().replace("-", "");
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("Hash随机数失败");
            return "";
        }
    }

    private static /* synthetic */ int[] L() {
        int[] iArr = aq;
        if (iArr == null) {
            iArr = new int[com.mediav.ads.sdk.c.f.O().length];
            try {
                iArr[com.mediav.ads.sdk.c.f.ACTIVE_APP.ordinal()] = 6;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.f.CLICK_AD.ordinal()] = 2;
            } catch (NoSuchFieldError e2) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.f.DOWNLOAD_APP.ordinal()] = 4;
            } catch (NoSuchFieldError e3) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.f.IMP_AD.ordinal()] = 1;
            } catch (NoSuchFieldError e4) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.f.INSTALL_APP.ordinal()] = 5;
            } catch (NoSuchFieldError e5) {
            }
            try {
                iArr[com.mediav.ads.sdk.c.f.OPEN_APP.ordinal()] = 3;
            } catch (NoSuchFieldError e6) {
            }
            aq = iArr;
        }
        return iArr;
    }

    private void a(com.mediav.ads.sdk.f.a aVar, int i) {
        String str;
        ArrayList arrayList = new ArrayList();
        String str2 = "";
        try {
            str2 = "?jzqt=tran&type=3&db=none&jzqo=" + K() + "&jzqot=&jzqc=&jzqs=&jzqv=&jzqrd=&jzqopt=&jzqosr=" + URLEncoder.encode(aVar.cq, "utf-8") + "&impid=" + URLEncoder.encode(aVar.cm, "utf-8") + "&jzqotp=" + i + "&mimei=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ai(), "utf-8") + "&mimsi=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aj(), "utf-8") + "&mmac=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ad(), "utf-8") + "&mmodel=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ak(), "utf-8").replace("+", "%20") + "&msdkv=" + URLEncoder.encode("1.3", "utf-8") + "&mappv=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ac(), "utf-8") + "&mappname=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ab(), "utf-8") + "&mapppkg=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aa(), "utf-8") + "&mloc=" + URLEncoder.encode(com.mediav.ads.sdk.c.d.aO, "utf-8") + "&mos=" + com.mediav.ads.sdk.e.f.ae() + "&mnet=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aq(), "utf-8");
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.o("URL编码失败");
        }
        String str3 = "http://mvp.mediav.com/t" + str2;
        if (i == 8) {
            str = "&jzqo1=" + aVar.cs + "&jzqo2=" + aVar.ct;
        } else {
            str = i == 9 ? "&jzqo1=" + aVar.cu + "&jzqo2=" + aVar.cv : "&jzqo1=&jzqo2=";
        }
        String str4 = String.valueOf(str3) + str;
        arrayList.add(str4);
        com.mediav.ads.sdk.e.c.o(str4);
        new Thread(new com.mediav.ads.sdk.d.p(arrayList)).start();
    }

    public final void a(com.mediav.ads.sdk.f.a aVar, com.mediav.ads.sdk.c.f fVar) {
        switch (L()[fVar.ordinal()]) {
            case 1:
                com.mediav.ads.sdk.e.c.o("\t监测节点:曝光");
                new Thread(new com.mediav.ads.sdk.d.p(aVar.co)).start();
                break;
            case 2:
                com.mediav.ads.sdk.e.c.o("\t监测节点:点击");
                new Thread(new com.mediav.ads.sdk.d.p(aVar.cn)).start();
                break;
            case 3:
                com.mediav.ads.sdk.e.c.o("\t监测节点:应用已安装，直接打开");
                a(aVar, 6);
                break;
            case 4:
                com.mediav.ads.sdk.e.c.o("\t监测节点:应用下载完成");
                a(aVar, 7);
                break;
            case 5:
                com.mediav.ads.sdk.e.c.o("\t监测节点:安装成功");
                a(aVar, 8);
                break;
            case 6:
                com.mediav.ads.sdk.e.c.o("\t监测节点:激活成功");
                a(aVar, 9);
                break;
        }
    }
}
