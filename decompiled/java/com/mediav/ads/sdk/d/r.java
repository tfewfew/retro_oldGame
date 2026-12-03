package com.mediav.ads.sdk.d;

import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.net.URLEncoder;

/* JADX INFO: loaded from: classes.dex */
final class r implements Runnable {
    private /* synthetic */ q bz;

    r(q qVar) {
        this.bz = qVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str = "";
        try {
            str = "?os=" + com.mediav.ads.sdk.e.f.ae() + "&imei=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ai(), "utf-8") + "&imsi=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aj(), "utf-8") + "&mac=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ad(), "utf-8") + "&model=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ak(), "utf-8").replace("+", "%20") + "&sdkv=" + URLEncoder.encode("1.3", "utf-8") + "&appv=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ac(), "utf-8") + "&density=" + com.mediav.ads.sdk.e.f.ap() + "&appname=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.ab(), "utf-8") + "&apppkg=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aa(), "utf-8") + "&net=" + URLEncoder.encode(com.mediav.ads.sdk.e.f.aq(), "utf-8") + "&loc=" + URLEncoder.encode(com.mediav.ads.sdk.c.d.aO, "utf-8");
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.o("更新配置:URL编码失败");
        }
        String strB = com.mediav.ads.sdk.adcore.f.b("http://show.m.mediav.com/s?switch=1" + str);
        if (strB == null) {
            com.mediav.ads.sdk.e.c.o("更新配置:失败");
            return;
        }
        if (!this.bz.l(strB).booleanValue()) {
            try {
                String strA = q.a("mv_swich.cfg", this.bz.j);
                if (strA.equals("")) {
                    com.mediav.ads.sdk.e.c.o("更新配置:读错误 本地无数据");
                } else {
                    this.bz.l(strA);
                }
                return;
            } catch (Exception e2) {
                com.mediav.ads.sdk.e.c.p("更新配置:读错误 Error=" + e2.getMessage());
                return;
            }
        }
        try {
            try {
                try {
                    FileOutputStream fileOutputStreamOpenFileOutput = this.bz.j.openFileOutput("mv_swich.cfg", 0);
                    fileOutputStreamOpenFileOutput.write(strB.getBytes());
                    fileOutputStreamOpenFileOutput.close();
                } catch (IOException e3) {
                    com.mediav.ads.sdk.e.c.p("写文件错误" + e3.getMessage());
                }
            } catch (FileNotFoundException e4) {
                com.mediav.ads.sdk.e.c.p("写文件错误" + e4.getMessage());
            }
        } catch (Exception e5) {
            com.mediav.ads.sdk.e.c.p("更新配置:写错误 Error=" + e5.getMessage());
        }
    }
}
