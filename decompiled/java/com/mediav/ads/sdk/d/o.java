package com.mediav.ads.sdk.d;

import android.os.Message;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
final class o implements Runnable {
    private Message bx;

    public o(Message message) {
        this.bx = null;
        this.bx = message;
    }

    @Override // java.lang.Runnable
    public final void run() {
        HashMap map = (HashMap) this.bx.obj;
        c cVar = (c) map.get("listener");
        if (this.bx.what == 0) {
            cVar.l();
        } else if (this.bx.what == 1) {
            cVar.b((com.mediav.ads.sdk.f.a) map.get("vo"));
        }
    }
}
