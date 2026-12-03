package com.chartboost.sdk.impl;

import java.io.IOException;
import java.net.URI;
import java.util.Map;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpDelete;
import org.apache.http.client.methods.HttpEntityEnclosingRequestBase;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.methods.HttpHead;
import org.apache.http.client.methods.HttpOptions;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.client.methods.HttpPut;
import org.apache.http.client.methods.HttpTrace;
import org.apache.http.client.methods.HttpUriRequest;
import org.apache.http.entity.ByteArrayEntity;
import org.apache.http.params.HttpConnectionParams;
import org.apache.http.params.HttpParams;

/* JADX INFO: loaded from: classes.dex */
public class w implements x {
    protected final HttpClient a;

    public w(HttpClient httpClient) {
        this.a = httpClient;
    }

    private static void a(HttpUriRequest httpUriRequest, Map<String, String> map) {
        for (String str : map.keySet()) {
            httpUriRequest.setHeader(str, map.get(str));
        }
    }

    @Override // com.chartboost.sdk.impl.x
    public HttpResponse a(k<?> kVar, Map<String, String> map) throws com.chartboost.sdk.impl.a, IOException {
        HttpUriRequest httpUriRequestB = b(kVar, map);
        a(httpUriRequestB, map);
        a(httpUriRequestB, kVar.i());
        a(httpUriRequestB);
        HttpParams params = httpUriRequestB.getParams();
        int iT = kVar.t();
        HttpConnectionParams.setConnectionTimeout(params, 5000);
        HttpConnectionParams.setSoTimeout(params, iT);
        return this.a.execute(httpUriRequestB);
    }

    static HttpUriRequest b(k<?> kVar, Map<String, String> map) throws com.chartboost.sdk.impl.a {
        switch (kVar.a()) {
            case -1:
                byte[] bArrM = kVar.m();
                if (bArrM != null) {
                    HttpPost httpPost = new HttpPost(kVar.d());
                    httpPost.addHeader("Content-Type", kVar.l());
                    httpPost.setEntity(new ByteArrayEntity(bArrM));
                    return httpPost;
                }
                return new HttpGet(kVar.d());
            case 0:
                return new HttpGet(kVar.d());
            case 1:
                HttpPost httpPost2 = new HttpPost(kVar.d());
                httpPost2.addHeader("Content-Type", kVar.p());
                a(httpPost2, kVar);
                return httpPost2;
            case 2:
                HttpPut httpPut = new HttpPut(kVar.d());
                httpPut.addHeader("Content-Type", kVar.p());
                a(httpPut, kVar);
                return httpPut;
            case 3:
                return new HttpDelete(kVar.d());
            case 4:
                return new HttpHead(kVar.d());
            case 5:
                return new HttpOptions(kVar.d());
            case 6:
                return new HttpTrace(kVar.d());
            case 7:
                a aVar = new a(kVar.d());
                aVar.addHeader("Content-Type", kVar.p());
                a(aVar, kVar);
                return aVar;
            default:
                throw new IllegalStateException("Unknown request method.");
        }
    }

    private static void a(HttpEntityEnclosingRequestBase httpEntityEnclosingRequestBase, k<?> kVar) throws com.chartboost.sdk.impl.a {
        byte[] bArrQ = kVar.q();
        if (bArrQ != null) {
            httpEntityEnclosingRequestBase.setEntity(new ByteArrayEntity(bArrQ));
        }
    }

    protected void a(HttpUriRequest httpUriRequest) throws IOException {
    }

    public static final class a extends HttpEntityEnclosingRequestBase {
        public a() {
        }

        public a(String str) {
            setURI(URI.create(str));
        }

        @Override // org.apache.http.client.methods.HttpRequestBase, org.apache.http.client.methods.HttpUriRequest
        public String getMethod() {
            return "PATCH";
        }
    }
}
