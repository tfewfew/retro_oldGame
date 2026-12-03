package com.mediav.ads.sdk.act;

import android.webkit.WebChromeClient;
import android.webkit.WebView;

/* JADX INFO: loaded from: classes.dex */
final class a extends WebChromeClient {
    private /* synthetic */ MVLandingPage e;

    a(MVLandingPage mVLandingPage) {
        this.e = mVLandingPage;
    }

    @Override // android.webkit.WebChromeClient
    public final void onProgressChanged(WebView webView, int i) {
        super.onProgressChanged(webView, i);
        this.e.d.setProgress(i);
    }
}
