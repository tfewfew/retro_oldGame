package com.chartboost.sdk.impl;

import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocketFactory;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.ProtocolVersion;
import org.apache.http.entity.BasicHttpEntity;
import org.apache.http.message.BasicHeader;
import org.apache.http.message.BasicHttpResponse;
import org.apache.http.message.BasicStatusLine;

/* JADX INFO: loaded from: classes.dex */
public class y implements x {
    private final a a;
    private final SSLSocketFactory b;

    public interface a {
        String a(String str);
    }

    public y() {
        this(null);
    }

    public y(a aVar) {
        this(aVar, null);
    }

    public y(a aVar, SSLSocketFactory sSLSocketFactory) {
        this.a = aVar;
        this.b = sSLSocketFactory;
    }

    @Override // com.chartboost.sdk.impl.x
    public HttpResponse a(k<?> kVar, Map<String, String> map) throws com.chartboost.sdk.impl.a, IOException {
        String strA;
        String strD = kVar.d();
        HashMap map2 = new HashMap();
        map2.putAll(kVar.i());
        map2.putAll(map);
        if (this.a != null) {
            strA = this.a.a(strD);
            if (strA == null) {
                throw new IOException("URL blocked by rewriter: " + strD);
            }
        } else {
            strA = strD;
        }
        HttpURLConnection httpURLConnectionA = a(new URL(strA), kVar);
        for (String str : map2.keySet()) {
            httpURLConnectionA.addRequestProperty(str, (String) map2.get(str));
        }
        a(httpURLConnectionA, kVar);
        ProtocolVersion protocolVersion = new ProtocolVersion("HTTP", 1, 1);
        if (httpURLConnectionA.getResponseCode() == -1) {
            throw new IOException("Could not retrieve response code from HttpUrlConnection.");
        }
        BasicHttpResponse basicHttpResponse = new BasicHttpResponse(new BasicStatusLine(protocolVersion, httpURLConnectionA.getResponseCode(), httpURLConnectionA.getResponseMessage()));
        basicHttpResponse.setEntity(a(httpURLConnectionA));
        for (Map.Entry<String, List<String>> entry : httpURLConnectionA.getHeaderFields().entrySet()) {
            if (entry.getKey() != null) {
                basicHttpResponse.addHeader(new BasicHeader(entry.getKey(), entry.getValue().get(0)));
            }
        }
        return basicHttpResponse;
    }

    private static HttpEntity a(HttpURLConnection httpURLConnection) {
        InputStream errorStream;
        BasicHttpEntity basicHttpEntity = new BasicHttpEntity();
        try {
            errorStream = httpURLConnection.getInputStream();
        } catch (IOException e) {
            errorStream = httpURLConnection.getErrorStream();
        }
        basicHttpEntity.setContent(errorStream);
        basicHttpEntity.setContentLength(httpURLConnection.getContentLength());
        basicHttpEntity.setContentEncoding(httpURLConnection.getContentEncoding());
        basicHttpEntity.setContentType(httpURLConnection.getContentType());
        return basicHttpEntity;
    }

    protected HttpURLConnection a(URL url) throws IOException {
        return (HttpURLConnection) url.openConnection();
    }

    private HttpURLConnection a(URL url, k<?> kVar) throws IOException {
        HttpURLConnection httpURLConnectionA = a(url);
        int iT = kVar.t();
        httpURLConnectionA.setConnectTimeout(iT);
        httpURLConnectionA.setReadTimeout(iT);
        httpURLConnectionA.setUseCaches(false);
        httpURLConnectionA.setDoInput(true);
        if ("https".equals(url.getProtocol()) && this.b != null) {
            ((HttpsURLConnection) httpURLConnectionA).setSSLSocketFactory(this.b);
        }
        return httpURLConnectionA;
    }

    static void a(HttpURLConnection httpURLConnection, k<?> kVar) throws com.chartboost.sdk.impl.a, IOException {
        switch (kVar.a()) {
            case -1:
                byte[] bArrM = kVar.m();
                if (bArrM != null) {
                    httpURLConnection.setDoOutput(true);
                    httpURLConnection.setRequestMethod("POST");
                    httpURLConnection.addRequestProperty("Content-Type", kVar.l());
                    DataOutputStream dataOutputStream = new DataOutputStream(httpURLConnection.getOutputStream());
                    dataOutputStream.write(bArrM);
                    dataOutputStream.close();
                    return;
                }
                return;
            case 0:
                httpURLConnection.setRequestMethod("GET");
                return;
            case 1:
                httpURLConnection.setRequestMethod("POST");
                b(httpURLConnection, kVar);
                return;
            case 2:
                httpURLConnection.setRequestMethod("PUT");
                b(httpURLConnection, kVar);
                return;
            case 3:
                httpURLConnection.setRequestMethod("DELETE");
                return;
            case 4:
                httpURLConnection.setRequestMethod("HEAD");
                return;
            case 5:
                httpURLConnection.setRequestMethod("OPTIONS");
                return;
            case 6:
                httpURLConnection.setRequestMethod("TRACE");
                return;
            case 7:
                b(httpURLConnection, kVar);
                httpURLConnection.setRequestMethod("PATCH");
                return;
            default:
                throw new IllegalStateException("Unknown method type.");
        }
    }

    private static void b(HttpURLConnection httpURLConnection, k<?> kVar) throws com.chartboost.sdk.impl.a, IOException {
        byte[] bArrQ = kVar.q();
        if (bArrQ != null) {
            httpURLConnection.setDoOutput(true);
            httpURLConnection.addRequestProperty("Content-Type", kVar.p());
            DataOutputStream dataOutputStream = new DataOutputStream(httpURLConnection.getOutputStream());
            dataOutputStream.write(bArrQ);
            dataOutputStream.close();
        }
    }
}
