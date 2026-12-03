package com.chartboost.sdk.impl;

import android.content.Context;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.LinearLayout;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBUtility;

/* JADX INFO: loaded from: classes.dex */
public class aq extends an implements at.b {
    private WebView b;

    public aq(Context context) {
        super(context);
        this.b = new WebView(context);
        addView(this.b, new LinearLayout.LayoutParams(-1, -1));
        this.b.setBackgroundColor(0);
        this.b.setWebViewClient(new WebViewClient() { // from class: com.chartboost.sdk.impl.aq.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView view, String url) {
                if (url == null) {
                    return false;
                }
                if (url.contains("chartboost") && url.contains("click") && aq.this.a != null) {
                    aq.this.a.onClick(aq.this);
                }
                return true;
            }
        });
    }

    @Override // com.chartboost.sdk.impl.at.b
    public void a(com.chartboost.sdk.Libraries.e.a aVar, int i) {
        String strE = aVar.e("html");
        if (strE != null) {
            try {
                this.b.loadDataWithBaseURL("file:///android_res/", strE, "text/html", "UTF-8", null);
            } catch (Exception e) {
                CBLogging.b("CBNativeMoreAppsWebViewCell", "Exception raised loading data into webview", e);
            }
        }
    }

    @Override // com.chartboost.sdk.impl.at.b
    public int a() {
        return CBUtility.a(100, getContext());
    }
}
