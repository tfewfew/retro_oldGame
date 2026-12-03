package com.chartboost.sdk.impl;

import android.annotation.SuppressLint;
import android.content.Context;
import android.view.KeyEvent;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.RelativeLayout;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Model.CBError;
import java.net.URI;
import java.net.URLDecoder;
import org.json.JSONObject;
import org.json.JSONTokener;

/* JADX INFO: loaded from: classes.dex */
public final class bq extends com.chartboost.sdk.d {
    private String j;

    public class a extends com.chartboost.sdk.d.a {
        public WebView c;

        public a(Context context, String str) {
            super(context);
            setFocusable(false);
            this.c = bq.this.new b(context);
            this.c.setWebViewClient(new c());
            addView(this.c);
            this.c.loadDataWithBaseURL("file:///android_asset/", str, "text/html", "utf-8", null);
        }

        @Override // com.chartboost.sdk.d.a
        protected void a(int i, int i2) {
        }
    }

    public bq(com.chartboost.sdk.Model.a aVar) {
        super(aVar);
        this.j = null;
    }

    @Override // com.chartboost.sdk.d
    protected com.chartboost.sdk.d.a a(Context context) {
        return new a(context, this.j);
    }

    @Override // com.chartboost.sdk.d
    public boolean a(com.chartboost.sdk.Libraries.e.a aVar) {
        String strE = aVar.e("html");
        if (strE == null) {
            a(CBError.CBImpressionError.INTERNAL);
            return false;
        }
        this.j = strE;
        b();
        return true;
    }

    @SuppressLint({"SetJavaScriptEnabled"})
    private class b extends WebView {
        public b(Context context) {
            super(context);
            setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
            setBackgroundColor(0);
            getSettings().setJavaScriptEnabled(true);
        }

        @Override // android.webkit.WebView, android.view.View, android.view.KeyEvent.Callback
        public boolean onKeyDown(int keyCode, KeyEvent event) {
            if (keyCode == 4 || keyCode == 3) {
                bq.this.h();
            }
            return super.onKeyDown(keyCode, event);
        }
    }

    private class c extends WebViewClient {
        private c() {
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView view, String url) {
            super.onPageFinished(view, url);
            bq.this.i();
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedError(WebView view, int errorCode, String description, String failingUrl) {
            bq.this.a(CBError.CBImpressionError.INTERNAL);
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String url) {
            Exception exc;
            String str;
            JSONObject jSONObject = null;
            CBLogging.e("CBWebViewProtocol", "loading url: " + url);
            try {
                if (new URI(url).getScheme().equals("chartboost")) {
                    String[] strArrSplit = url.split("/");
                    Integer numValueOf = Integer.valueOf(strArrSplit.length);
                    if (numValueOf.intValue() < 3) {
                        bq.this.h();
                        return false;
                    }
                    String str2 = strArrSplit[2];
                    if (str2.equals("close")) {
                        bq.this.h();
                    } else if (str2.equals("link")) {
                        if (numValueOf.intValue() < 4) {
                            bq.this.h();
                            return false;
                        }
                        try {
                            String strDecode = URLDecoder.decode(strArrSplit[3], "UTF-8");
                            try {
                                jSONObject = numValueOf.intValue() > 4 ? new JSONObject(new JSONTokener(URLDecoder.decode(strArrSplit[4], "UTF-8"))) : null;
                                str = strDecode;
                            } catch (Exception e) {
                                str = strDecode;
                                exc = e;
                                CBLogging.b("CBWebViewProtocol", "Error decoding URL or JSON", exc);
                            }
                        } catch (Exception e2) {
                            exc = e2;
                            str = null;
                        }
                        bq.this.a(str, com.chartboost.sdk.Libraries.e.a.a(jSONObject));
                    }
                }
                return true;
            } catch (Exception e3) {
                bq.this.h();
                return false;
            }
        }
    }
}
