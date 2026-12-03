package com.chartboost.sdk.impl;

import android.support.v4.media.TransportMediator;
import com.swd3emozillaonline.providers.downloads.Constants;
import com.swd3emozillaonline.providers.downloads.Downloads;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class el {
    private static final ej[] a = {new ej(ej.e, ""), new ej(ej.b, "GET"), new ej(ej.b, "POST"), new ej(ej.c, "/"), new ej(ej.c, "/index.html"), new ej(ej.d, "http"), new ej(ej.d, "https"), new ej(ej.a, "200"), new ej(ej.a, "500"), new ej(ej.a, "404"), new ej(ej.a, "403"), new ej(ej.a, "400"), new ej(ej.a, "401"), new ej("accept-charset", ""), new ej("accept-encoding", ""), new ej("accept-language", ""), new ej("accept-ranges", ""), new ej("accept", ""), new ej("access-control-allow-origin", ""), new ej("age", ""), new ej("allow", ""), new ej("authorization", ""), new ej("cache-control", ""), new ej("content-disposition", ""), new ej("content-encoding", ""), new ej("content-language", ""), new ej("content-length", ""), new ej("content-location", ""), new ej("content-range", ""), new ej("content-type", ""), new ej("cookie", ""), new ej("date", ""), new ej(Constants.ETAG, ""), new ej("expect", ""), new ej("expires", ""), new ej("from", ""), new ej("host", ""), new ej("if-match", ""), new ej("if-modified-since", ""), new ej("if-none-match", ""), new ej("if-range", ""), new ej("if-unmodified-since", ""), new ej("last-modified", ""), new ej("link", ""), new ej("location", ""), new ej("max-forwards", ""), new ej("proxy-authenticate", ""), new ej("proxy-authorization", ""), new ej("range", ""), new ej(Downloads.COLUMN_REFERER, ""), new ej("refresh", ""), new ej("retry-after", ""), new ej("server", ""), new ej("set-cookie", ""), new ej("strict-transport-security", ""), new ej("transfer-encoding", ""), new ej("user-agent", ""), new ej("vary", ""), new ej("via", ""), new ej("www-authenticate", "")};
    private static final Map<ds, Integer> b = c();

    static final class a {
        private final en.a g;
        private final dr i;
        private int j;
        private final List<ej> h = new ArrayList();
        ej[] a = new ej[8];
        int b = this.a.length - 1;
        int c = 0;
        co d = new co.a();
        co e = new co.a();
        int f = 0;

        a(boolean z, int i, ee eeVar) {
            this.g = z ? en.a.RESPONSE : en.a.REQUEST;
            this.j = i;
            this.i = dy.a(eeVar);
        }

        void a(int i) {
            this.j = i;
            if (this.j < this.f) {
                if (this.j == 0) {
                    d();
                } else {
                    b(this.f - this.j);
                }
            }
        }

        private void d() {
            e();
            Arrays.fill(this.a, (Object) null);
            this.b = this.a.length - 1;
            this.c = 0;
            this.f = 0;
        }

        private int b(int i) {
            int i2 = 0;
            if (i > 0) {
                int length = this.a.length;
                while (true) {
                    length--;
                    if (length < this.b || i <= 0) {
                        break;
                    }
                    i -= this.a[length].j;
                    this.f -= this.a[length].j;
                    this.c--;
                    i2++;
                }
                this.d.d(i2);
                this.e.d(i2);
                System.arraycopy(this.a, this.b + 1, this.a, this.b + 1 + i2, this.c);
                this.b += i2;
            }
            return i2;
        }

        void a() throws IOException {
            while (!this.i.e()) {
                int iF = this.i.f() & 255;
                if (iF == 128) {
                    e();
                } else if ((iF & 128) == 128) {
                    c(a(iF, TransportMediator.KEYCODE_MEDIA_PAUSE) - 1);
                } else if (iF == 64) {
                    f();
                } else if ((iF & 64) == 64) {
                    e(a(iF, 63) - 1);
                } else if (iF == 0) {
                    g();
                } else if ((iF & 192) == 0) {
                    f(a(iF, 63) - 1);
                } else {
                    throw new AssertionError("unhandled byte: " + Integer.toBinaryString(iF));
                }
            }
        }

        private void e() {
            this.d.a();
            this.e.a();
        }

        void b() {
            int length = this.a.length;
            while (true) {
                length--;
                if (length != this.b) {
                    if (this.d.c(length) && !this.e.c(length)) {
                        this.h.add(this.a[length]);
                    }
                } else {
                    return;
                }
            }
        }

        List<ej> c() {
            ArrayList arrayList = new ArrayList(this.h);
            this.h.clear();
            this.e.a();
            return arrayList;
        }

        private void c(int i) {
            if (h(i)) {
                ej ejVar = el.a[i - this.c];
                if (this.j == 0) {
                    this.h.add(ejVar);
                    return;
                } else {
                    a(-1, ejVar);
                    return;
                }
            }
            int iD = d(i);
            if (!this.d.c(iD)) {
                this.h.add(this.a[iD]);
                this.e.a(iD);
            }
            this.d.b(iD);
        }

        private int d(int i) {
            return this.b + 1 + i;
        }

        private void e(int i) throws IOException {
            this.h.add(new ej(g(i), a(false)));
        }

        private void f() throws IOException {
            this.h.add(new ej(a(true), a(false)));
        }

        private void f(int i) throws IOException {
            a(-1, new ej(g(i), a(false)));
        }

        private void g() throws IOException {
            a(-1, new ej(a(true), a(false)));
        }

        private ds g(int i) {
            return h(i) ? el.a[i - this.c].h : this.a[d(i)].h;
        }

        private boolean h(int i) {
            return i >= this.c;
        }

        private void a(int i, ej ejVar) {
            int i2 = ejVar.j;
            int i3 = i != -1 ? i2 - this.a[d(i)].j : i2;
            if (i3 > this.j) {
                d();
                this.h.add(ejVar);
                return;
            }
            int iB = b((this.f + i3) - this.j);
            if (i == -1) {
                if (this.c + 1 > this.a.length) {
                    ej[] ejVarArr = new ej[this.a.length * 2];
                    System.arraycopy(this.a, 0, ejVarArr, this.a.length, this.a.length);
                    if (ejVarArr.length == 64) {
                        this.d = ((co.a) this.d).b();
                        this.e = ((co.a) this.e).b();
                    }
                    this.d.d(this.a.length);
                    this.e.d(this.a.length);
                    this.b = this.a.length - 1;
                    this.a = ejVarArr;
                }
                int i4 = this.b;
                this.b = i4 - 1;
                this.d.a(i4);
                this.a[i4] = ejVar;
                this.c++;
            } else {
                int iD = iB + d(i) + i;
                this.d.a(iD);
                this.a[iD] = ejVar;
            }
            this.f += i3;
        }

        private int h() throws IOException {
            return this.i.f() & 255;
        }

        int a(int i, int i2) throws IOException {
            int i3 = i & i2;
            if (i3 >= i2) {
                int i4 = 0;
                while (true) {
                    int iH = h();
                    if ((iH & 128) != 0) {
                        i2 += (iH & TransportMediator.KEYCODE_MEDIA_PAUSE) << i4;
                        i4 += 7;
                    } else {
                        return (iH << i4) + i2;
                    }
                }
            } else {
                return i3;
            }
        }

        ds a(boolean z) throws IOException {
            int iH = h();
            boolean z2 = (iH & 128) == 128;
            ds dsVarC = this.i.c(a(iH, TransportMediator.KEYCODE_MEDIA_PAUSE));
            ds dsVarA = z2 ? this.g.a(dsVarC) : dsVarC;
            if (z) {
                return dsVarA.d();
            }
            return dsVarA;
        }
    }

    private static Map<ds, Integer> c() {
        LinkedHashMap linkedHashMap = new LinkedHashMap(a.length);
        for (int i = 0; i < a.length; i++) {
            if (!linkedHashMap.containsKey(a[i].h)) {
                linkedHashMap.put(a[i].h, Integer.valueOf(i));
            }
        }
        return Collections.unmodifiableMap(linkedHashMap);
    }

    static final class b {
        private final dx a;

        b(dx dxVar) {
            this.a = dxVar;
        }

        void a(List<ej> list) throws IOException {
            int size = list.size();
            for (int i = 0; i < size; i++) {
                ds dsVar = list.get(i).h;
                Integer num = (Integer) el.b.get(dsVar);
                if (num != null) {
                    a(num.intValue() + 1, 63, 64);
                    a(list.get(i).i);
                } else {
                    this.a.c(64);
                    a(dsVar);
                    a(list.get(i).i);
                }
            }
        }

        void a(int i, int i2, int i3) throws IOException {
            if (i < i2) {
                this.a.c(i3 | i);
                return;
            }
            this.a.c(i3 | i2);
            int i4 = i - i2;
            while (i4 >= 128) {
                this.a.c((i4 & TransportMediator.KEYCODE_MEDIA_PAUSE) | 128);
                i4 >>>= 7;
            }
            this.a.c(i4);
        }

        void a(ds dsVar) throws IOException {
            a(dsVar.e(), TransportMediator.KEYCODE_MEDIA_PAUSE, 0);
            this.a.a(dsVar);
        }
    }
}
