package com.mediav.ads.sdk.view;

import android.webkit.WebChromeClient;
import android.webkit.WebView;

/* JADX INFO: loaded from: classes.dex */
final class e extends WebChromeClient {
    private /* synthetic */ b cd;

    e(b bVar) {
        this.cd = bVar;
    }

    @Override // android.webkit.WebChromeClient
    public final void onProgressChanged(WebView webView, int i) {
        this.cd.n.setVisibility(0);
    }
}
