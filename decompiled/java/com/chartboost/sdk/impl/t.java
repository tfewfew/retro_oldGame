package com.chartboost.sdk.impl;

import android.os.SystemClock;
import com.google.android.gms.games.GamesStatusCodes;
import java.io.IOException;
import java.io.InputStream;
import java.net.MalformedURLException;
import java.net.SocketTimeoutException;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import org.apache.http.Header;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.StatusLine;
import org.apache.http.conn.ConnectTimeoutException;
import org.apache.http.impl.cookie.DateUtils;

/* JADX INFO: loaded from: classes.dex */
public class t implements f {
    protected static final boolean a = s.b;
    private static int d = GamesStatusCodes.STATUS_ACHIEVEMENT_UNLOCK_FAILURE;
    private static int e = 4096;
    protected final x b;
    protected final u c;

    public t(x xVar) {
        this(xVar, new u(e));
    }

    public t(x xVar, u uVar) {
        this.b = xVar;
        this.c = uVar;
    }

    @Override // com.chartboost.sdk.impl.f
    public i a(k<?> kVar) throws r {
        byte[] bArrA;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        while (true) {
            HttpResponse httpResponse = null;
            Map<String, String> map = new HashMap<>();
            try {
                try {
                    HashMap map2 = new HashMap();
                    a(map2, kVar.f());
                    HttpResponse httpResponseA = this.b.a(kVar, map2);
                    try {
                        StatusLine statusLine = httpResponseA.getStatusLine();
                        int statusCode = statusLine.getStatusCode();
                        Map<String, String> mapA = a(httpResponseA.getAllHeaders());
                        try {
                            if (statusCode == 304) {
                                return new i(304, kVar.f() == null ? null : kVar.f().a, mapA, true);
                            }
                            if (httpResponseA.getEntity() != null) {
                                bArrA = a(httpResponseA.getEntity());
                            } else {
                                bArrA = new byte[0];
                            }
                            a(SystemClock.elapsedRealtime() - jElapsedRealtime, kVar, bArrA, statusLine);
                            if (statusCode < 200 || statusCode > 299) {
                                throw new IOException();
                            }
                            return new i(statusCode, bArrA, mapA, false);
                        } catch (IOException e2) {
                            e = e2;
                            map = mapA;
                            httpResponse = httpResponseA;
                            if (httpResponse != null) {
                                int statusCode2 = httpResponse.getStatusLine().getStatusCode();
                                s.c("Unexpected response code %d for %s", Integer.valueOf(statusCode2), kVar.d());
                                i iVar = new i(statusCode2, null, map, false);
                                if (0 != 0) {
                                    if (statusCode2 == 401 || statusCode2 == 403) {
                                        a("auth", kVar, new a(iVar));
                                    } else {
                                        throw new p(iVar);
                                    }
                                } else {
                                    throw new h(iVar);
                                }
                            } else {
                                throw new j(e);
                            }
                        }
                    } catch (IOException e3) {
                        e = e3;
                        httpResponse = httpResponseA;
                    }
                } catch (IOException e4) {
                    e = e4;
                }
            } catch (MalformedURLException e5) {
                throw new RuntimeException("Bad URL " + kVar.d(), e5);
            } catch (SocketTimeoutException e6) {
                a("socket", kVar, new q());
            } catch (ConnectTimeoutException e7) {
                a("connection", kVar, new q());
            }
        }
    }

    private void a(long j, k<?> kVar, byte[] bArr, StatusLine statusLine) {
        if (a || j > d) {
            Object[] objArr = new Object[5];
            objArr[0] = kVar;
            objArr[1] = Long.valueOf(j);
            objArr[2] = bArr != null ? Integer.valueOf(bArr.length) : "null";
            objArr[3] = Integer.valueOf(statusLine.getStatusCode());
            objArr[4] = Integer.valueOf(kVar.u().b());
            s.b("HTTP response for request=<%s> [lifetime=%d], [size=%s], [rc=%d], [retryCount=%s]", objArr);
        }
    }

    private static void a(String str, k<?> kVar, r rVar) throws r {
        o oVarU = kVar.u();
        int iT = kVar.t();
        try {
            oVarU.a(rVar);
            kVar.a(String.format("%s-retry [timeout=%s]", str, Integer.valueOf(iT)));
        } catch (r e2) {
            kVar.a(String.format("%s-timeout-giveup [timeout=%s]", str, Integer.valueOf(iT)));
            throw e2;
        }
    }

    private void a(Map<String, String> map, b.a aVar) {
        if (aVar != null) {
            if (aVar.b != null) {
                map.put("If-None-Match", aVar.b);
            }
            if (aVar.c > 0) {
                map.put("If-Modified-Since", DateUtils.formatDate(new Date(aVar.c)));
            }
        }
    }

    private byte[] a(HttpEntity httpEntity) throws p, IOException {
        z zVar = new z(this.c, (int) httpEntity.getContentLength());
        try {
            InputStream content = httpEntity.getContent();
            if (content == null) {
                throw new p();
            }
            byte[] bArrA = this.c.a(1024);
            while (true) {
                int i = content.read(bArrA);
                if (i == -1) {
                    break;
                }
                zVar.write(bArrA, 0, i);
            }
            byte[] byteArray = zVar.toByteArray();
            try {
                httpEntity.consumeContent();
            } catch (IOException e2) {
                s.a("Error occured when calling consumingContent", new Object[0]);
            }
            this.c.a(bArrA);
            zVar.close();
            return byteArray;
        } catch (Throwable th) {
            try {
                httpEntity.consumeContent();
            } catch (IOException e3) {
                s.a("Error occured when calling consumingContent", new Object[0]);
            }
            this.c.a((byte[]) null);
            zVar.close();
            throw th;
        }
    }

    private static Map<String, String> a(Header[] headerArr) {
        HashMap map = new HashMap();
        for (int i = 0; i < headerArr.length; i++) {
            map.put(headerArr[i].getName(), headerArr[i].getValue());
        }
        return map;
    }
}
