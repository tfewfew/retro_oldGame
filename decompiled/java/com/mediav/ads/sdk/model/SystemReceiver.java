package com.mediav.ads.sdk.model;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class SystemReceiver extends BroadcastReceiver {
    private ArrayList K;

    public SystemReceiver() {
        this.K = null;
        this.K = new ArrayList();
    }

    public final void a(com.mediav.ads.sdk.f.b bVar) {
        this.K.add(bVar);
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (intent.getAction().equals("android.intent.action.PACKAGE_ADDED")) {
            try {
                String str = intent.getDataString().split(":")[1];
                int size = this.K.size();
                for (int i = 0; i < size; i++) {
                    com.mediav.ads.sdk.f.b bVar = (com.mediav.ads.sdk.f.b) this.K.get(i);
                    if (bVar.packageName.equals(str)) {
                        this.K.remove(i);
                        bVar.k.cs = bVar.cE;
                        bVar.k.ct = System.currentTimeMillis();
                        bVar.k.cu = System.currentTimeMillis();
                        k.J().F().c(bVar.k);
                        k.J().E().a(bVar.k, com.mediav.ads.sdk.c.f.INSTALL_APP);
                        break;
                    }
                }
            } catch (Exception e) {
                com.mediav.ads.sdk.e.c.p("安装信息处理失败 Error:" + e.getMessage());
            }
            context.unregisterReceiver(this);
        }
        intent.getAction().equals("android.intent.action.SCREEN_ON");
        intent.getAction().equals("android.intent.action.SCREEN_OFF");
        intent.getAction().equals("android.intent.action.USER_PRESENT");
    }
}
