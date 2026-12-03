package com.chartboost.sdk.impl;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.CacheRequest;
import java.net.CacheResponse;
import java.net.HttpURLConnection;
import java.net.ProtocolException;
import java.net.ResponseCache;
import java.net.SecureCacheResponse;
import java.security.cert.Certificate;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: loaded from: classes.dex */
public class dj implements ci {
    private final ResponseCache a;

    public dj(ResponseCache responseCache) {
        this.a = responseCache;
    }

    @Override // com.chartboost.sdk.impl.ci
    public di a(dg dgVar) throws IOException {
        List<Certificate> listEmptyList;
        CacheResponse cacheResponseC = c(dgVar);
        if (cacheResponseC == null) {
            return null;
        }
        di.b bVar = new di.b();
        bVar.a(dgVar);
        bVar.a(b(cacheResponseC));
        cw cwVarA = a(cacheResponseC);
        bVar.a(cwVarA);
        bVar.a(ck.CACHE);
        bVar.a(a(cwVarA, cacheResponseC.getBody()));
        if (cacheResponseC instanceof SecureCacheResponse) {
            SecureCacheResponse secureCacheResponse = (SecureCacheResponse) cacheResponseC;
            try {
                listEmptyList = secureCacheResponse.getServerCertificateChain();
            } catch (SSLPeerUnverifiedException e) {
                listEmptyList = Collections.emptyList();
            }
            List<Certificate> localCertificateChain = secureCacheResponse.getLocalCertificateChain();
            if (localCertificateChain == null) {
                localCertificateChain = Collections.emptyList();
            }
            bVar.a(cf.a(secureCacheResponse.getCipherSuite(), listEmptyList, localCertificateChain));
        }
        return bVar.a();
    }

    @Override // com.chartboost.sdk.impl.ci
    public CacheRequest a(di diVar) throws IOException {
        return this.a.put(diVar.a().b(), b(diVar));
    }

    @Override // com.chartboost.sdk.impl.ci
    public boolean b(dg dgVar) throws IOException {
        return false;
    }

    @Override // com.chartboost.sdk.impl.ci
    public void a(di diVar, di diVar2) throws IOException {
    }

    @Override // com.chartboost.sdk.impl.ci
    public void a() {
    }

    @Override // com.chartboost.sdk.impl.ci
    public void a(ck ckVar) {
    }

    private CacheResponse c(dg dgVar) throws IOException {
        return this.a.get(dgVar.b(), dgVar.c(), d(dgVar));
    }

    private static HttpURLConnection b(di diVar) {
        return diVar.a().k() ? new b(new a(diVar)) : new a(diVar);
    }

    private static cw a(CacheResponse cacheResponse) throws IOException {
        Map<String, List<String>> headers = cacheResponse.getHeaders();
        cw.a aVar = new cw.a();
        for (Map.Entry<String, List<String>> entry : headers.entrySet()) {
            String key = entry.getKey();
            if (key != null) {
                Iterator<String> it = entry.getValue().iterator();
                while (it.hasNext()) {
                    aVar.a(key, it.next());
                }
            }
        }
        return aVar.a();
    }

    private static String b(CacheResponse cacheResponse) throws IOException {
        List<String> list = cacheResponse.getHeaders().get(null);
        if (list == null || list.size() == 0) {
            return null;
        }
        return list.get(0);
    }

    private static Map<String, List<String>> d(dg dgVar) {
        return df.a(dgVar.d(), (String) null);
    }

    private static di.a a(final cw cwVar, final InputStream inputStream) {
        return new di.a() { // from class: com.chartboost.sdk.impl.dj.1
            @Override // com.chartboost.sdk.impl.di.a
            public InputStream a() {
                return inputStream;
            }
        };
    }

    private static final class a extends HttpURLConnection {
        private final dg a;
        private final di b;

        public a(di diVar) {
            super(diVar.a().a());
            this.a = diVar.a();
            this.b = diVar;
            this.connected = true;
            this.doOutput = diVar.h() == null;
            this.method = this.a.c();
        }

        @Override // java.net.URLConnection
        public void connect() throws IOException {
            throw dj.f();
        }

        @Override // java.net.HttpURLConnection
        public void disconnect() {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public void setRequestProperty(String key, String value) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public void addRequestProperty(String key, String value) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public String getRequestProperty(String key) {
            return this.a.a(key);
        }

        @Override // java.net.URLConnection
        public Map<String, List<String>> getRequestProperties() {
            throw dj.g();
        }

        @Override // java.net.HttpURLConnection
        public void setFixedLengthStreamingMode(int contentLength) {
            throw dj.f();
        }

        @Override // java.net.HttpURLConnection
        public void setChunkedStreamingMode(int chunklen) {
            throw dj.f();
        }

        @Override // java.net.HttpURLConnection
        public void setInstanceFollowRedirects(boolean followRedirects) {
            throw dj.f();
        }

        @Override // java.net.HttpURLConnection
        public boolean getInstanceFollowRedirects() {
            return super.getInstanceFollowRedirects();
        }

        @Override // java.net.HttpURLConnection
        public void setRequestMethod(String method) throws ProtocolException {
            throw dj.f();
        }

        @Override // java.net.HttpURLConnection
        public String getRequestMethod() {
            return this.a.c();
        }

        @Override // java.net.HttpURLConnection, java.net.URLConnection
        public String getHeaderFieldKey(int position) {
            if (position < 0) {
                throw new IllegalArgumentException("Invalid header index: " + position);
            }
            if (position == 0) {
                return null;
            }
            return this.b.g().a(position - 1);
        }

        @Override // java.net.HttpURLConnection, java.net.URLConnection
        public String getHeaderField(int position) {
            if (position < 0) {
                throw new IllegalArgumentException("Invalid header index: " + position);
            }
            return position == 0 ? this.b.b() : this.b.g().b(position - 1);
        }

        @Override // java.net.URLConnection
        public String getHeaderField(String fieldName) {
            return fieldName == null ? this.b.b() : this.b.g().a(fieldName);
        }

        @Override // java.net.URLConnection
        public Map<String, List<String>> getHeaderFields() {
            return df.a(this.b.g(), this.b.b());
        }

        @Override // java.net.HttpURLConnection
        public int getResponseCode() throws IOException {
            return this.b.c();
        }

        @Override // java.net.HttpURLConnection
        public String getResponseMessage() throws IOException {
            return this.b.d();
        }

        @Override // java.net.HttpURLConnection
        public InputStream getErrorStream() {
            return null;
        }

        @Override // java.net.HttpURLConnection
        public boolean usingProxy() {
            return false;
        }

        @Override // java.net.URLConnection
        public void setConnectTimeout(int timeout) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public int getConnectTimeout() {
            return 0;
        }

        @Override // java.net.URLConnection
        public void setReadTimeout(int timeout) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public int getReadTimeout() {
            return 0;
        }

        @Override // java.net.URLConnection
        public Object getContent() throws IOException {
            throw dj.i();
        }

        @Override // java.net.URLConnection
        public Object getContent(Class[] classes) throws IOException {
            throw dj.i();
        }

        @Override // java.net.URLConnection
        public InputStream getInputStream() throws IOException {
            throw dj.i();
        }

        @Override // java.net.URLConnection
        public OutputStream getOutputStream() throws IOException {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public void setDoInput(boolean doInput) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public boolean getDoInput() {
            return true;
        }

        @Override // java.net.URLConnection
        public void setDoOutput(boolean doOutput) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public boolean getDoOutput() {
            return this.a.e() != null;
        }

        @Override // java.net.URLConnection
        public void setAllowUserInteraction(boolean allowUserInteraction) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public boolean getAllowUserInteraction() {
            return false;
        }

        @Override // java.net.URLConnection
        public void setUseCaches(boolean useCaches) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public boolean getUseCaches() {
            return super.getUseCaches();
        }

        @Override // java.net.URLConnection
        public void setIfModifiedSince(long ifModifiedSince) {
            throw dj.f();
        }

        @Override // java.net.URLConnection
        public long getIfModifiedSince() {
            return 0L;
        }

        @Override // java.net.URLConnection
        public boolean getDefaultUseCaches() {
            return super.getDefaultUseCaches();
        }

        @Override // java.net.URLConnection
        public void setDefaultUseCaches(boolean defaultUseCaches) {
            super.setDefaultUseCaches(defaultUseCaches);
        }
    }

    private static final class b extends cu {
        private final a a;

        public b(a aVar) {
            super(aVar);
            this.a = aVar;
        }

        @Override // com.chartboost.sdk.impl.cu
        protected cf a() {
            return this.a.b.f();
        }

        @Override // javax.net.ssl.HttpsURLConnection
        public void setHostnameVerifier(HostnameVerifier hostnameVerifier) {
            throw dj.f();
        }

        @Override // javax.net.ssl.HttpsURLConnection
        public HostnameVerifier getHostnameVerifier() {
            throw dj.h();
        }

        @Override // javax.net.ssl.HttpsURLConnection
        public void setSSLSocketFactory(SSLSocketFactory socketFactory) {
            throw dj.f();
        }

        @Override // javax.net.ssl.HttpsURLConnection
        public SSLSocketFactory getSSLSocketFactory() {
            throw dj.h();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static RuntimeException f() {
        throw new UnsupportedOperationException("ResponseCache cannot modify the request.");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static RuntimeException g() {
        throw new UnsupportedOperationException("ResponseCache cannot access request headers");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static RuntimeException h() {
        throw new UnsupportedOperationException("ResponseCache cannot access SSL internals");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static RuntimeException i() {
        throw new UnsupportedOperationException("ResponseCache cannot access the response body.");
    }
}
