package com.mediav.ads.sdk.view;

import android.graphics.Bitmap;
import android.webkit.WebView;
import android.webkit.WebViewClient;

/* JADX INFO: loaded from: classes.dex */
final class d extends WebViewClient {
    private /* synthetic */ b cd;

    d(b bVar) {
        this.cd = bVar;
    }

    @Override // android.webkit.WebViewClient
    public final void onPageFinished(WebView webView, String str) {
        this.cd.n.loadUrl("javascript:window.mraid.mraid.bridgeInit()");
        this.cd.n.loadUrl("javascript:window.mraid.deviceInit(\"android\")");
    }

    @Override // android.webkit.WebViewClient
    public final void onPageStarted(WebView webView, String str, Bitmap bitmap) {
    }
}
