package com.mediav.ads.sdk.d;

import android.os.Handler;
import android.os.Message;

/* JADX INFO: loaded from: classes.dex */
final class b extends Handler {
    b() {
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        a.handler.post(new o(message));
    }
}
