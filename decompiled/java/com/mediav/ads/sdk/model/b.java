package com.mediav.ads.sdk.model;

import java.util.Iterator;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
final class b extends TimerTask {
    private /* synthetic */ a M;

    b(a aVar) {
        this.M = aVar;
    }

    @Override // java.util.TimerTask, java.lang.Runnable
    public final void run() {
        if (this.M.K.size() == 0) {
            this.M.p.cancel();
            return;
        }
        try {
            Boolean bool = false;
            for (com.mediav.ads.sdk.f.a aVar : this.M.K) {
                Iterator it = i.a(this.M.j).iterator();
                Boolean bool2 = bool;
                while (true) {
                    if (!it.hasNext()) {
                        bool = bool2;
                        break;
                    }
                    String[] strArr = ((com.mediav.ads.sdk.f.c) it.next()).cG;
                    int length = strArr.length;
                    int i = 0;
                    while (true) {
                        if (i >= length) {
                            bool = bool2;
                            break;
                        }
                        if (aVar.cz.equals(strArr[i])) {
                            aVar.cv = System.currentTimeMillis();
                            k.J().E().a(aVar, com.mediav.ads.sdk.c.f.ACTIVE_APP);
                            this.M.K.remove(aVar);
                            bool = true;
                            break;
                        }
                        i++;
                    }
                    if (bool.booleanValue()) {
                        break;
                    } else {
                        bool2 = bool;
                    }
                }
            }
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p(e.getMessage());
        }
    }
}
