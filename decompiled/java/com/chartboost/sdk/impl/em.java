package com.chartboost.sdk.impl;

import android.support.v4.view.MotionEventCompat;
import android.support.v4.view.ViewCompat;
import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class em implements ew {
    private static final ds a = ds.a("PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n");

    @Override // com.chartboost.sdk.impl.ew
    public eh a(dr drVar, boolean z) {
        return new b(drVar, 4096, z);
    }

    @Override // com.chartboost.sdk.impl.ew
    public ei a(dq dqVar, boolean z) {
        return new c(dqVar, z);
    }

    @Override // com.chartboost.sdk.impl.ew
    public int a() {
        return 16383;
    }

    static final class b implements eh {
        final el.a a;
        private final dr b;
        private final a c;
        private final boolean d;

        b(dr drVar, int i, boolean z) {
            this.b = drVar;
            this.d = z;
            this.c = new a(this.b);
            this.a = new el.a(z, i, this.c);
        }

        @Override // com.chartboost.sdk.impl.eh
        public void a() throws IOException {
            if (!this.d) {
                ds dsVarC = this.b.c(em.a.e());
                if (!em.a.equals(dsVarC)) {
                    throw em.d("Expected a connection header but was %s", dsVarC.a());
                }
            }
        }

        @Override // com.chartboost.sdk.impl.eh
        public boolean a(eh.a aVar) throws IOException {
            try {
                int i = this.b.i();
                int i2 = this.b.i();
                short s = (short) ((1073676288 & i) >> 16);
                byte b = (byte) ((65280 & i) >> 8);
                byte b2 = (byte) (i & MotionEventCompat.ACTION_MASK);
                int i3 = i2 & Integer.MAX_VALUE;
                switch (b) {
                    case 0:
                        b(aVar, s, b2, i3);
                        return true;
                    case 1:
                        a(aVar, s, b2, i3);
                        return true;
                    case 2:
                        c(aVar, s, b2, i3);
                        return true;
                    case 3:
                        d(aVar, s, b2, i3);
                        return true;
                    case 4:
                        e(aVar, s, b2, i3);
                        return true;
                    case 5:
                        f(aVar, s, b2, i3);
                        return true;
                    case 6:
                        g(aVar, s, b2, i3);
                        return true;
                    case 7:
                        h(aVar, s, b2, i3);
                        return true;
                    case 8:
                    default:
                        this.b.b(s);
                        return true;
                    case 9:
                        i(aVar, s, b2, i3);
                        return true;
                }
            } catch (IOException e) {
                return false;
            }
        }

        private void a(eh.a aVar, short s, byte b, int i) throws IOException {
            int i2;
            if (i == 0) {
                throw em.d("PROTOCOL_ERROR: TYPE_HEADERS streamId == 0", new Object[0]);
            }
            boolean z = (b & 1) != 0;
            if ((b & 8) != 0) {
                i2 = this.b.i() & Integer.MAX_VALUE;
                s = (short) (s - 4);
            } else {
                i2 = -1;
            }
            aVar.a(false, z, i, -1, i2, a(s, b, i), ek.HTTP_20_HEADERS);
        }

        private List<ej> a(short s, byte b, int i) throws IOException {
            a aVar = this.c;
            this.c.d = s;
            aVar.a = s;
            this.c.b = b;
            this.c.c = i;
            this.a.a();
            this.a.b();
            return this.a.c();
        }

        private void b(eh.a aVar, short s, byte b, int i) throws IOException {
            aVar.a((b & 1) != 0, i, this.b, s);
        }

        private void c(eh.a aVar, short s, byte b, int i) throws IOException {
            if (s != 4) {
                throw em.d("TYPE_PRIORITY length: %d != 4", Short.valueOf(s));
            }
            if (i == 0) {
                throw em.d("TYPE_PRIORITY streamId == 0", new Object[0]);
            }
            aVar.a(i, this.b.i() & Integer.MAX_VALUE);
        }

        private void d(eh.a aVar, short s, byte b, int i) throws IOException {
            if (s != 4) {
                throw em.d("TYPE_RST_STREAM length: %d != 4", Short.valueOf(s));
            }
            if (i == 0) {
                throw em.d("TYPE_RST_STREAM streamId == 0", new Object[0]);
            }
            int i2 = this.b.i();
            eg egVarB = eg.b(i2);
            if (egVarB == null) {
                throw em.d("TYPE_RST_STREAM unexpected error code: %d", Integer.valueOf(i2));
            }
            aVar.a(i, egVarB);
        }

        private void e(eh.a aVar, short s, byte b, int i) throws IOException {
            if (i != 0) {
                throw em.d("TYPE_SETTINGS streamId != 0", new Object[0]);
            }
            if ((b & 1) != 0) {
                if (s != 0) {
                    throw em.d("FRAME_SIZE_ERROR ack frame should be empty!", new Object[0]);
                }
                aVar.b();
            } else {
                if (s % 8 != 0) {
                    throw em.d("TYPE_SETTINGS length %% 8 != 0: %s", Short.valueOf(s));
                }
                es esVar = new es();
                for (int i2 = 0; i2 < s; i2 += 8) {
                    esVar.a(this.b.i() & ViewCompat.MEASURED_SIZE_MASK, 0, this.b.i());
                }
                aVar.a(false, esVar);
                if (esVar.c() >= 0) {
                    this.a.a(esVar.c());
                }
            }
        }

        private void f(eh.a aVar, short s, byte b, int i) throws IOException {
            if (i == 0) {
                throw em.d("PROTOCOL_ERROR: TYPE_PUSH_PROMISE streamId == 0", new Object[0]);
            }
            aVar.a(i, this.b.i() & Integer.MAX_VALUE, a((short) (s - 4), b, i));
        }

        private void g(eh.a aVar, short s, byte b, int i) throws IOException {
            if (s != 8) {
                throw em.d("TYPE_PING length != 8: %s", Short.valueOf(s));
            }
            if (i != 0) {
                throw em.d("TYPE_PING streamId != 0", new Object[0]);
            }
            aVar.a((b & 1) != 0, this.b.i(), this.b.i());
        }

        private void h(eh.a aVar, short s, byte b, int i) throws IOException {
            if (s < 8) {
                throw em.d("TYPE_GOAWAY length < 8: %s", Short.valueOf(s));
            }
            if (i != 0) {
                throw em.d("TYPE_GOAWAY streamId != 0", new Object[0]);
            }
            int i2 = this.b.i();
            int i3 = this.b.i();
            int i4 = s - 8;
            eg egVarB = eg.b(i3);
            if (egVarB == null) {
                throw em.d("TYPE_GOAWAY unexpected error code: %d", Integer.valueOf(i3));
            }
            ds dsVarC = ds.a;
            if (i4 > 0) {
                dsVarC = this.b.c(i4);
            }
            aVar.a(i2, egVarB, dsVarC);
        }

        private void i(eh.a aVar, short s, byte b, int i) throws IOException {
            if (s != 4) {
                throw em.d("TYPE_WINDOW_UPDATE length !=4: %s", Short.valueOf(s));
            }
            long jI = this.b.i() & Integer.MAX_VALUE;
            if (jI == 0) {
                throw em.d("windowSizeIncrement was 0", Long.valueOf(jI));
            }
            aVar.a(i, jI);
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.b.close();
        }
    }

    static final class c implements ei {
        private final dq a;
        private final boolean b;
        private final dx c = new dx();
        private final el.b d = new el.b(this.c);
        private boolean e;

        c(dq dqVar, boolean z) {
            this.a = dqVar;
            this.b = z;
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void c() throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void b() throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            a(0, (byte) 4, (byte) 1, 0);
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a() throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (this.b) {
                this.a.a(em.a.f());
                this.a.a();
            }
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(boolean z, boolean z2, int i, int i2, int i3, int i4, List<ej> list) throws IOException {
            try {
                if (z2) {
                    throw new UnsupportedOperationException();
                }
                if (this.e) {
                    throw new IOException("closed");
                }
                a(z, i, i3, list);
            } catch (Throwable th) {
                throw th;
            }
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(int i, int i2, List<ej> list) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (this.c.l() != 0) {
                throw new IllegalStateException();
            }
            this.d.a(list);
            a((int) (4 + this.c.l()), (byte) 5, (byte) 4, i);
            this.a.b(Integer.MAX_VALUE & i2);
            this.a.a(this.c, this.c.l());
        }

        private void a(boolean z, int i, int i2, List<ej> list) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (this.c.l() != 0) {
                throw new IllegalStateException();
            }
            this.d.a(list);
            int iL = (int) this.c.l();
            byte b = z ? (byte) 5 : (byte) 4;
            if (i2 != -1) {
                b = (byte) (b | 8);
            }
            if (i2 != -1) {
                iL += 4;
            }
            a(iL, (byte) 1, b, i);
            if (i2 != -1) {
                this.a.b(Integer.MAX_VALUE & i2);
            }
            this.a.a(this.c, this.c.l());
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(int i, eg egVar) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (egVar.p == -1) {
                throw new IllegalArgumentException();
            }
            a(4, (byte) 3, (byte) 0, i);
            this.a.b(egVar.o);
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(boolean z, int i, dx dxVar, int i2) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            a(i, z ? (byte) 1 : (byte) 0, dxVar, i2);
        }

        void a(int i, byte b, dx dxVar, int i2) throws IOException {
            a(i2, (byte) 0, b, i);
            if (i2 > 0) {
                this.a.a(dxVar, i2);
            }
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(es esVar) throws IOException {
            synchronized (this) {
                if (this.e) {
                    throw new IOException("closed");
                }
                a(esVar.b() * 8, (byte) 4, (byte) 0, 0);
                for (int i = 0; i < 10; i++) {
                    if (esVar.a(i)) {
                        this.a.b(16777215 & i);
                        this.a.b(esVar.b(i));
                    }
                }
                this.a.a();
            }
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(boolean z, int i, int i2) throws IOException {
            synchronized (this) {
                if (this.e) {
                    throw new IOException("closed");
                }
                a(8, (byte) 6, z ? (byte) 1 : (byte) 0, 0);
                this.a.b(i);
                this.a.b(i2);
                this.a.a();
            }
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(int i, eg egVar, byte[] bArr) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (egVar.o == -1) {
                throw em.c("errorCode.httpCode == -1", new Object[0]);
            }
            a(bArr.length + 8, (byte) 7, (byte) 0, 0);
            this.a.b(i);
            this.a.b(egVar.o);
            if (bArr.length > 0) {
                this.a.a(bArr);
            }
            this.a.a();
        }

        @Override // com.chartboost.sdk.impl.ei
        public synchronized void a(int i, long j) throws IOException {
            if (this.e) {
                throw new IOException("closed");
            }
            if (j == 0 || j > 2147483647L) {
                throw em.c("windowSizeIncrement == 0 || windowSizeIncrement > 0x7fffffffL: %s", Long.valueOf(j));
            }
            a(4, (byte) 9, (byte) 0, i);
            this.a.b((int) j);
            this.a.a();
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public synchronized void close() throws IOException {
            this.e = true;
            this.a.close();
        }

        void a(int i, byte b, byte b2, int i2) throws IOException {
            if (i > 16383) {
                throw em.c("FRAME_SIZE_ERROR length > 16383: %s", Integer.valueOf(i));
            }
            if ((Integer.MIN_VALUE & i2) != 0) {
                throw em.c("reserved bit set: %s", Integer.valueOf(i2));
            }
            this.a.b(((i & 16383) << 16) | ((b & 255) << 8) | (b2 & 255));
            this.a.b(Integer.MAX_VALUE & i2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static IllegalArgumentException c(String str, Object... objArr) {
        throw new IllegalArgumentException(String.format(str, objArr));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static IOException d(String str, Object... objArr) throws IOException {
        throw new IOException(String.format(str, objArr));
    }

    static final class a implements ee {
        int a;
        byte b;
        int c;
        int d;
        private final dr e;

        public a(dr drVar) {
            this.e = drVar;
        }

        @Override // com.chartboost.sdk.impl.ee
        public long b(dx dxVar, long j) throws IOException {
            while (this.d == 0) {
                if ((this.b & 4) != 0) {
                    return -1L;
                }
                a();
            }
            long jB = this.e.b(dxVar, Math.min(j, this.d));
            if (jB == -1) {
                return -1L;
            }
            this.d = (int) (((long) this.d) - jB);
            return jB;
        }

        @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
        }

        private void a() throws IOException {
            int i = this.c;
            int i2 = this.e.i();
            int i3 = this.e.i();
            short s = (short) ((1073676288 & i2) >> 16);
            this.d = s;
            this.a = s;
            byte b = (byte) ((65280 & i2) >> 8);
            this.b = (byte) (i2 & MotionEventCompat.ACTION_MASK);
            this.c = Integer.MAX_VALUE & i3;
            if (b != 10) {
                throw em.d("%s != TYPE_CONTINUATION", Byte.valueOf(b));
            }
            if (this.c != i) {
                throw em.d("TYPE_CONTINUATION streamId changed", new Object[0]);
            }
        }
    }
}
