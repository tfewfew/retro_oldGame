package com.mediav.ads.sdk.act;

import android.graphics.Bitmap;
import android.webkit.WebView;
import android.webkit.WebViewClient;

/* JADX INFO: loaded from: classes.dex */
final class b extends WebViewClient {
    private /* synthetic */ MVLandingPage e;

    b(MVLandingPage mVLandingPage) {
        this.e = mVLandingPage;
    }

    @Override // android.webkit.WebViewClient
    public final void onPageFinished(WebView webView, String str) {
        super.onPageFinished(webView, str);
        this.e.d.setVisibility(8);
    }

    @Override // android.webkit.WebViewClient
    public final void onPageStarted(WebView webView, String str, Bitmap bitmap) {
        super.onPageStarted(webView, str, bitmap);
        com.mediav.ads.sdk.e.c.n(str);
        this.e.d.setVisibility(0);
    }
}
