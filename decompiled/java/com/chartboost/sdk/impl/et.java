package com.chartboost.sdk.impl;

import android.support.v4.view.MotionEventCompat;
import android.support.v4.view.ViewCompat;
import java.io.Closeable;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.ProtocolException;
import java.util.List;
import java.util.zip.Deflater;

/* JADX INFO: loaded from: classes.dex */
final class et implements ew {
    static final byte[] a;

    et() {
    }

    static {
        try {
            a = "\u0000\u0000\u0000\u0007options\u0000\u0000\u0000\u0004head\u0000\u0000\u0000\u0004post\u0000\u0000\u0000\u0003put\u0000\u0000\u0000\u0006delete\u0000\u0000\u0000\u0005trace\u0000\u0000\u0000\u0006accept\u0000\u0000\u0000\u000eaccept-charset\u0000\u0000\u0000\u000faccept-encoding\u0000\u0000\u0000\u000faccept-language\u0000\u0000\u0000\raccept-ranges\u0000\u0000\u0000\u0003age\u0000\u0000\u0000\u0005allow\u0000\u0000\u0000\rauthorization\u0000\u0000\u0000\rcache-control\u0000\u0000\u0000\nconnection\u0000\u0000\u0000\fcontent-base\u0000\u0000\u0000\u0010content-encoding\u0000\u0000\u0000\u0010content-language\u0000\u0000\u0000\u000econtent-length\u0000\u0000\u0000\u0010content-location\u0000\u0000\u0000\u000bcontent-md5\u0000\u0000\u0000\rcontent-range\u0000\u0000\u0000\fcontent-type\u0000\u0000\u0000\u0004date\u0000\u0000\u0000\u0004etag\u0000\u0000\u0000\u0006expect\u0000\u0000\u0000\u0007expires\u0000\u0000\u0000\u0004from\u0000\u0000\u0000\u0004host\u0000\u0000\u0000\bif-match\u0000\u0000\u0000\u0011if-modified-since\u0000\u0000\u0000\rif-none-match\u0000\u0000\u0000\bif-range\u0000\u0000\u0000\u0013if-unmodified-since\u0000\u0000\u0000\rlast-modified\u0000\u0000\u0000\blocation\u0000\u0000\u0000\fmax-forwards\u0000\u0000\u0000\u0006pragma\u0000\u0000\u0000\u0012proxy-authenticate\u0000\u0000\u0000\u0013proxy-authorization\u0000\u0000\u0000\u0005range\u0000\u0000\u0000\u0007referer\u0000\u0000\u0000\u000bretry-after\u0000\u0000\u0000\u0006server\u0000\u0000\u0000\u0002te\u0000\u0000\u0000\u0007trailer\u0000\u0000\u0000\u0011transfer-encoding\u0000\u0000\u0000\u0007upgrade\u0000\u0000\u0000\nuser-agent\u0000\u0000\u0000\u0004vary\u0000\u0000\u0000\u0003via\u0000\u0000\u0000\u0007warning\u0000\u0000\u0000\u0010www-authenticate\u0000\u0000\u0000\u0006method\u0000\u0000\u0000\u0003get\u0000\u0000\u0000\u0006status\u0000\u0000\u0000\u0006200 OK\u0000\u0000\u0000\u0007version\u0000\u0000\u0000\bHTTP/1.1\u0000\u0000\u0000\u0003url\u0000\u0000\u0000\u0006public\u0000\u0000\u0000\nset-cookie\u0000\u0000\u0000\nkeep-alive\u0000\u0000\u0000\u0006origin100101201202205206300302303304305306307402405406407408409410411412413414415416417502504505203 Non-Authoritative Information204 No Content301 Moved Permanently400 Bad Request401 Unauthorized403 Forbidden404 Not Found500 Internal Server Error501 Not Implemented503 Service UnavailableJan Feb Mar Apr May Jun Jul Aug Sept Oct Nov Dec 00:00:00 Mon, Tue, Wed, Thu, Fri, Sat, Sun, GMTchunked,text/html,image/png,image/jpg,image/gif,application/xml,application/xhtml+xml,text/plain,text/javascript,publicprivatemax-age=gzip,deflate,sdchcharset=utf-8charset=iso-8859-1,utf-,*,enq=0.".getBytes(cs.e.name());
        } catch (UnsupportedEncodingException e) {
            throw new AssertionError();
        }
    }

    @Override // com.chartboost.sdk.impl.ew
    public eh a(dr drVar, boolean z) {
        return new a(drVar, z);
    }

    @Override // com.chartboost.sdk.impl.ew
    public ei a(dq dqVar, boolean z) {
        return new b(dqVar, z);
    }

    @Override // com.chartboost.sdk.impl.ew
    public int a() {
        return 16383;
    }

    static final class a implements eh {
        private final dr a;
        private final boolean b;
        private final ep c;

        a(dr drVar, boolean z) {
            this.a = drVar;
            this.c = new ep(this.a);
            this.b = z;
        }

        @Override // com.chartboost.sdk.impl.eh
        public void a() {
        }

        @Override // com.chartboost.sdk.impl.eh
        public boolean a(eh.a aVar) throws IOException {
            try {
                int i = this.a.i();
                int i2 = this.a.i();
                boolean z = (Integer.MIN_VALUE & i) != 0;
                int i3 = ((-16777216) & i2) >>> 24;
                int i4 = i2 & ViewCompat.MEASURED_SIZE_MASK;
                if (z) {
                    int i5 = (2147418112 & i) >>> 16;
                    int i6 = 65535 & i;
                    if (i5 != 3) {
                        throw new ProtocolException("version != 3: " + i5);
                    }
                    switch (i6) {
                        case 1:
                            a(aVar, i3, i4);
                            return true;
                        case 2:
                            b(aVar, i3, i4);
                            return true;
                        case 3:
                            c(aVar, i3, i4);
                            return true;
                        case 4:
                            h(aVar, i3, i4);
                            return true;
                        case 5:
                        default:
                            this.a.b(i4);
                            return true;
                        case 6:
                            f(aVar, i3, i4);
                            return true;
                        case 7:
                            g(aVar, i3, i4);
                            return true;
                        case 8:
                            d(aVar, i3, i4);
                            return true;
                        case 9:
                            e(aVar, i3, i4);
                            return true;
                    }
                }
                aVar.a((i3 & 1) != 0, Integer.MAX_VALUE & i, this.a, i4);
                return true;
            } catch (IOException e) {
                return false;
            }
        }

        private void a(eh.a aVar, int i, int i2) throws IOException {
            aVar.a((i & 2) != 0, (i & 1) != 0, this.a.i() & Integer.MAX_VALUE, this.a.i() & Integer.MAX_VALUE, (57344 & this.a.g()) >>> 13, this.c.a(i2 - 10), ek.SPDY_SYN_STREAM);
        }

        private void b(eh.a aVar, int i, int i2) throws IOException {
            aVar.a(false, (i & 1) != 0, this.a.i() & Integer.MAX_VALUE, -1, -1, this.c.a(i2 - 4), ek.SPDY_REPLY);
        }

        private void c(eh.a aVar, int i, int i2) throws IOException {
            if (i2 != 8) {
                throw a("TYPE_RST_STREAM length: %d != 8", Integer.valueOf(i2));
            }
            int i3 = this.a.i() & Integer.MAX_VALUE;
            int i4 = this.a.i();
            eg egVarA = eg.a(i4);
            if (egVarA == null) {
                throw a("TYPE_RST_STREAM unexpected error code: %d", Integer.valueOf(i4));
            }
            aVar.a(i3, egVarA);
        }

        private void d(eh.a aVar, int i, int i2) throws IOException {
            aVar.a(false, false, this.a.i() & Integer.MAX_VALUE, -1, -1, this.c.a(i2 - 4), ek.SPDY_HEADERS);
        }

        private void e(eh.a aVar, int i, int i2) throws IOException {
            if (i2 != 8) {
                throw a("TYPE_WINDOW_UPDATE length: %d != 8", Integer.valueOf(i2));
            }
            int i3 = this.a.i() & Integer.MAX_VALUE;
            long jI = this.a.i() & Integer.MAX_VALUE;
            if (jI == 0) {
                throw a("windowSizeIncrement was 0", Long.valueOf(jI));
            }
            aVar.a(i3, jI);
        }

        private void f(eh.a aVar, int i, int i2) throws IOException {
            if (i2 != 4) {
                throw a("TYPE_PING length: %d != 4", Integer.valueOf(i2));
            }
            int i3 = this.a.i();
            aVar.a(this.b == ((i3 & 1) == 1), i3, 0);
        }

        private void g(eh.a aVar, int i, int i2) throws IOException {
            if (i2 != 8) {
                throw a("TYPE_GOAWAY length: %d != 8", Integer.valueOf(i2));
            }
            int i3 = this.a.i() & Integer.MAX_VALUE;
            int i4 = this.a.i();
            eg egVarC = eg.c(i4);
            if (egVarC == null) {
                throw a("TYPE_GOAWAY unexpected error code: %d", Integer.valueOf(i4));
            }
            aVar.a(i3, egVarC, ds.a);
        }

        private void h(eh.a aVar, int i, int i2) throws IOException {
            int i3 = this.a.i();
            if (i2 != (i3 * 8) + 4) {
                throw a("TYPE_SETTINGS length: %d != 4 + 8 * %d", Integer.valueOf(i2), Integer.valueOf(i3));
            }
            es esVar = new es();
            for (int i4 = 0; i4 < i3; i4++) {
                int i5 = this.a.i();
                esVar.a(i5 & ViewCompat.MEASURED_SIZE_MASK, ((-16777216) & i5) >>> 24, this.a.i());
            }
            aVar.a((i & 1) != 0, esVar);
        }

        private static IOException a(String str, Object... objArr) throws IOException {
            throw new IOException(String.format(str, objArr));
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.c.a();
        }
    }

    static final class b implements ei {
        private final dq a;
        private final dx b;
        private final dq c;
        private final boolean d;
        private boolean e;

        b(dq dqVar, boolean z) {
            this.a = dqVar;
            this.d = z;
            Deflater deflater = new Deflater();
            deflater.setDictionary(et.a);
            this.b = new dx();
            this.c = dy.a(new du(this.b, deflater));
        }

        @Override // com.chartboost.sdk.impl.ei
        public void b() {
        }

        @Override // com.chartboost.sdk.impl.ei
        public void a(int i, int i2, List<ej> list) throws IOException {
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a() {
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void c() throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(boolean z, boolean z2, int i, int i2, int i3, int i4, List<ej> list) throws IOException {
            synchronized (this) {
                if (this.e) {
                    throw new IOException("closed");
                }
                a(list);
                int iL = (int) (10 + this.b.l());
                int i5 = (z2 ? 2 : 0) | (z ? 1 : 0);
                this.a.b(-2147287039);
                this.a.b(((i5 & MotionEventCompat.ACTION_MASK) << 24) | (iL & ViewCompat.MEASURED_SIZE_MASK));
                this.a.b(i & Integer.MAX_VALUE);
                this.a.b(i2 & Integer.MAX_VALUE);
                this.a.a(((i3 & 7) << 13) | 0 | (i4 & MotionEventCompat.ACTION_MASK));
                this.a.a(this.b, this.b.l());
                this.a.a();
            }
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(int i, eg egVar) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (egVar.p == -1) {
                throw new IllegalArgumentException();
            }
            this.a.b(-2147287037);
            this.a.b(8);
            this.a.b(Integer.MAX_VALUE & i);
            this.a.b(egVar.p);
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(boolean z, int i, dx dxVar, int i2) throws IOException {
            a(i, z ? 1 : 0, dxVar, i2);
        }

        void a(int i, int i2, dx dxVar, int i3) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (i3 > 16777215) {
                throw new IllegalArgumentException("FRAME_TOO_LARGE max size is 16Mib: " + i3);
            }
            this.a.b(Integer.MAX_VALUE & i);
            this.a.b(((i2 & MotionEventCompat.ACTION_MASK) << 24) | (16777215 & i3));
            if (i3 > 0) {
                this.a.a(dxVar, i3);
            }
        }

        private void a(List<ej> list) throws IOException {
            if (this.b.l() != 0) {
                throw new IllegalStateException();
            }
            this.c.b(list.size());
            int size = list.size();
            for (int i = 0; i < size; i++) {
                ds dsVar = list.get(i).h;
                this.c.b(dsVar.e());
                this.c.a(dsVar);
                ds dsVar2 = list.get(i).i;
                this.c.b(dsVar2.e());
                this.c.a(dsVar2);
            }
            this.c.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(es esVar) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            int iB = esVar.b();
            this.a.b(-2147287036);
            this.a.b((((iB * 8) + 4) & ViewCompat.MEASURED_SIZE_MASK) | 0);
            this.a.b(iB);
            for (int i = 0; i <= 10; i++) {
                if (esVar.a(i)) {
                    this.a.b(((esVar.c(i) & MotionEventCompat.ACTION_MASK) << 24) | (i & ViewCompat.MEASURED_SIZE_MASK));
                    this.a.b(esVar.b(i));
                }
            }
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(boolean z, int i, int i2) throws IOException {
            synchronized (this) {
                if (this.e) {
                    throw new IOException("closed");
                }
                if (z != (this.d != ((i & 1) == 1))) {
                    throw new IllegalArgumentException("payload != reply");
                }
                this.a.b(-2147287034);
                this.a.b(4);
                this.a.b(i);
                this.a.a();
            }
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(int i, eg egVar, byte[] bArr) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (egVar.q == -1) {
                throw new IllegalArgumentException("errorCode.spdyGoAwayCode == -1");
            }
            this.a.b(-2147287033);
            this.a.b(8);
            this.a.b(i);
            this.a.b(egVar.q);
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(int i, long j) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (j == 0 || j > 2147483647L) {
                throw new IllegalArgumentException("windowSizeIncrement must be between 1 and 0x7fffffff: " + j);
            }
            this.a.b(-2147287031);
            this.a.b(8);
            this.a.b(i);
            this.a.b((int) j);
            this.a.a();
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public synchronized void close() throws IOException {
            this.e = true;
            cs.a((Closeable) this.a, (Closeable) this.c);
        }
    }
}
