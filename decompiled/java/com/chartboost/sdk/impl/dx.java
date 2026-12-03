package com.chartboost.sdk.impl;

import android.support.v4.view.MotionEventCompat;
import java.io.EOFException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes.dex */
public final class dx implements dq, dr, Cloneable {
    eb a;
    long b;

    public long l() {
        return this.b;
    }

    @Override // com.chartboost.sdk.impl.dq, com.chartboost.sdk.impl.dr
    public dx b() {
        return this;
    }

    @Override // com.chartboost.sdk.impl.dq
    public OutputStream d() {
        return new OutputStream() { // from class: com.chartboost.sdk.impl.dx.1
            @Override // java.io.OutputStream
            public void write(int b) {
                dx.this.c((int) ((byte) b));
            }

            @Override // java.io.OutputStream
            public void write(byte[] data, int offset, int byteCount) {
                dx.this.a(data, offset, byteCount);
            }

            @Override // java.io.OutputStream, java.io.Flushable
            public void flush() {
            }

            @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
            }

            public String toString() {
                return this + ".outputStream()";
            }
        };
    }

    @Override // com.chartboost.sdk.impl.dq
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public dx c() {
        return this;
    }

    @Override // com.chartboost.sdk.impl.dr
    public boolean e() {
        return this.b == 0;
    }

    @Override // com.chartboost.sdk.impl.dr
    public void a(long j) throws EOFException {
        if (this.b < j) {
            throw new EOFException();
        }
    }

    @Override // com.chartboost.sdk.impl.dr
    public long a(byte b) throws EOFException {
        long jB = b(b);
        if (jB == -1) {
            throw new EOFException();
        }
        return jB;
    }

    @Override // com.chartboost.sdk.impl.dr
    public InputStream k() {
        return new InputStream() { // from class: com.chartboost.sdk.impl.dx.2
            @Override // java.io.InputStream
            public int read() {
                return dx.this.f() & 255;
            }

            @Override // java.io.InputStream
            public int read(byte[] sink, int offset, int byteCount) {
                return dx.this.b(sink, offset, byteCount);
            }

            @Override // java.io.InputStream
            public int available() {
                return (int) Math.min(dx.this.b, 2147483647L);
            }

            @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
            }

            public String toString() {
                return dx.this + ".inputStream()";
            }
        };
    }

    public long n() {
        long j = this.b;
        if (j == 0) {
            return 0L;
        }
        eb ebVar = this.a.e;
        if (ebVar.c < 2048) {
            return j - ((long) (ebVar.c - ebVar.b));
        }
        return j;
    }

    @Override // com.chartboost.sdk.impl.dr
    public byte f() {
        if (this.b == 0) {
            throw new IllegalStateException("size == 0");
        }
        eb ebVar = this.a;
        int i = ebVar.b;
        int i2 = ebVar.c;
        int i3 = i + 1;
        byte b = ebVar.a[i];
        this.b--;
        if (i3 == i2) {
            this.a = ebVar.a();
            ec.a.a(ebVar);
        } else {
            ebVar.b = i3;
        }
        return b;
    }

    public byte d(long j) {
        ef.a(this.b, j, 1L);
        eb ebVar = this.a;
        while (true) {
            int i = ebVar.c - ebVar.b;
            if (j < i) {
                return ebVar.a[ebVar.b + ((int) j)];
            }
            j -= (long) i;
            ebVar = ebVar.d;
        }
    }

    @Override // com.chartboost.sdk.impl.dr
    public short g() {
        if (this.b < 2) {
            throw new IllegalArgumentException("size < 2: " + this.b);
        }
        eb ebVar = this.a;
        int i = ebVar.b;
        int i2 = ebVar.c;
        if (i2 - i < 2) {
            return (short) (((f() & 255) << 8) | (f() & 255));
        }
        byte[] bArr = ebVar.a;
        int i3 = i + 1;
        int i4 = i3 + 1;
        int i5 = ((bArr[i] & 255) << 8) | (bArr[i3] & 255);
        this.b -= 2;
        if (i4 == i2) {
            this.a = ebVar.a();
            ec.a.a(ebVar);
        } else {
            ebVar.b = i4;
        }
        return (short) i5;
    }

    @Override // com.chartboost.sdk.impl.dr
    public int i() {
        if (this.b < 4) {
            throw new IllegalArgumentException("size < 4: " + this.b);
        }
        eb ebVar = this.a;
        int i = ebVar.b;
        int i2 = ebVar.c;
        if (i2 - i < 4) {
            return ((f() & 255) << 24) | ((f() & 255) << 16) | ((f() & 255) << 8) | (f() & 255);
        }
        byte[] bArr = ebVar.a;
        int i3 = i + 1;
        int i4 = i3 + 1;
        int i5 = ((bArr[i] & 255) << 24) | ((bArr[i3] & 255) << 16);
        int i6 = i4 + 1;
        int i7 = i5 | ((bArr[i4] & 255) << 8);
        int i8 = i6 + 1;
        int i9 = i7 | (bArr[i6] & 255);
        this.b -= 4;
        if (i8 == i2) {
            this.a = ebVar.a();
            ec.a.a(ebVar);
            return i9;
        }
        ebVar.b = i8;
        return i9;
    }

    @Override // com.chartboost.sdk.impl.dr
    public int h() {
        return ef.a(g());
    }

    @Override // com.chartboost.sdk.impl.dr
    public int j() {
        return ef.a(i());
    }

    @Override // com.chartboost.sdk.impl.dr
    public ds c(long j) {
        return new ds(f(j));
    }

    public String e(long j) {
        ef.a(this.b, 0L, j);
        if (j > 2147483647L) {
            throw new IllegalArgumentException("byteCount > Integer.MAX_VALUE: " + j);
        }
        if (j == 0) {
            return "";
        }
        eb ebVar = this.a;
        if (((long) ebVar.b) + j > ebVar.c) {
            try {
                return new String(f(j), "UTF-8");
            } catch (UnsupportedEncodingException e) {
                throw new AssertionError(e);
            }
        }
        try {
            String str = new String(ebVar.a, ebVar.b, (int) j, "UTF-8");
            ebVar.b = (int) (((long) ebVar.b) + j);
            this.b -= j;
            if (ebVar.b == ebVar.c) {
                this.a = ebVar.a();
                ec.a.a(ebVar);
                return str;
            }
            return str;
        } catch (UnsupportedEncodingException e2) {
            throw new AssertionError(e2);
        }
    }

    @Override // com.chartboost.sdk.impl.dr
    public String a(boolean z) throws EOFException {
        long jB = b((byte) 10);
        if (jB == -1) {
            if (z) {
                throw new EOFException();
            }
            if (this.b != 0) {
                return e(this.b);
            }
            return null;
        }
        if (jB > 0 && d(jB - 1) == 13) {
            String strE = e(jB - 1);
            b(2L);
            return strE;
        }
        String strE2 = e(jB);
        b(1L);
        return strE2;
    }

    private byte[] f(long j) {
        ef.a(this.b, 0L, j);
        if (j > 2147483647L) {
            throw new IllegalArgumentException("byteCount > Integer.MAX_VALUE: " + j);
        }
        int i = 0;
        byte[] bArr = new byte[(int) j];
        while (i < j) {
            int iMin = (int) Math.min(j - ((long) i), this.a.c - this.a.b);
            System.arraycopy(this.a.a, this.a.b, bArr, i, iMin);
            i += iMin;
            eb ebVar = this.a;
            ebVar.b = iMin + ebVar.b;
            if (this.a.b == this.a.c) {
                eb ebVar2 = this.a;
                this.a = ebVar2.a();
                ec.a.a(ebVar2);
            }
        }
        this.b -= j;
        return bArr;
    }

    int b(byte[] bArr, int i, int i2) {
        eb ebVar = this.a;
        if (ebVar == null) {
            return -1;
        }
        int iMin = Math.min(i2, ebVar.c - ebVar.b);
        System.arraycopy(ebVar.a, ebVar.b, bArr, i, iMin);
        ebVar.b += iMin;
        this.b -= (long) iMin;
        if (ebVar.b == ebVar.c) {
            this.a = ebVar.a();
            ec.a.a(ebVar);
            return iMin;
        }
        return iMin;
    }

    public void o() {
        b(this.b);
    }

    @Override // com.chartboost.sdk.impl.dr
    public void b(long j) {
        ef.a(this.b, 0L, j);
        this.b -= j;
        while (j > 0) {
            int iMin = (int) Math.min(j, this.a.c - this.a.b);
            j -= (long) iMin;
            eb ebVar = this.a;
            ebVar.b = iMin + ebVar.b;
            if (this.a.b == this.a.c) {
                eb ebVar2 = this.a;
                this.a = ebVar2.a();
                ec.a.a(ebVar2);
            }
        }
    }

    @Override // com.chartboost.sdk.impl.dq
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public dx a(ds dsVar) {
        return a(dsVar.b, 0, dsVar.b.length);
    }

    @Override // com.chartboost.sdk.impl.dq
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public dx a(String str) {
        try {
            byte[] bytes = str.getBytes("UTF-8");
            return a(bytes, 0, bytes.length);
        } catch (UnsupportedEncodingException e) {
            throw new AssertionError(e);
        }
    }

    @Override // com.chartboost.sdk.impl.dq
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public dx a(byte[] bArr) {
        return a(bArr, 0, bArr.length);
    }

    @Override // com.chartboost.sdk.impl.dq
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public dx a(byte[] bArr, int i, int i2) {
        int i3 = i + i2;
        while (i < i3) {
            eb ebVarF = f(1);
            int iMin = Math.min(i3 - i, 2048 - ebVarF.c);
            System.arraycopy(bArr, i, ebVarF.a, ebVarF.c, iMin);
            i += iMin;
            ebVarF.c = iMin + ebVarF.c;
        }
        this.b += (long) i2;
        return this;
    }

    public dx c(int i) {
        eb ebVarF = f(1);
        byte[] bArr = ebVarF.a;
        int i2 = ebVarF.c;
        ebVarF.c = i2 + 1;
        bArr[i2] = (byte) i;
        this.b++;
        return this;
    }

    @Override // com.chartboost.sdk.impl.dq
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public dx a(int i) {
        eb ebVarF = f(2);
        byte[] bArr = ebVarF.a;
        int i2 = ebVarF.c;
        int i3 = i2 + 1;
        bArr[i2] = (byte) ((i >> 8) & MotionEventCompat.ACTION_MASK);
        bArr[i3] = (byte) (i & MotionEventCompat.ACTION_MASK);
        ebVarF.c = i3 + 1;
        this.b += 2;
        return this;
    }

    @Override // com.chartboost.sdk.impl.dq
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public dx b(int i) {
        eb ebVarF = f(4);
        byte[] bArr = ebVarF.a;
        int i2 = ebVarF.c;
        int i3 = i2 + 1;
        bArr[i2] = (byte) ((i >> 24) & MotionEventCompat.ACTION_MASK);
        int i4 = i3 + 1;
        bArr[i3] = (byte) ((i >> 16) & MotionEventCompat.ACTION_MASK);
        int i5 = i4 + 1;
        bArr[i4] = (byte) ((i >> 8) & MotionEventCompat.ACTION_MASK);
        bArr[i5] = (byte) (i & MotionEventCompat.ACTION_MASK);
        ebVarF.c = i5 + 1;
        this.b += 4;
        return this;
    }

    eb f(int i) {
        if (i < 1 || i > 2048) {
            throw new IllegalArgumentException();
        }
        if (this.a == null) {
            this.a = ec.a.a();
            eb ebVar = this.a;
            eb ebVar2 = this.a;
            eb ebVar3 = this.a;
            ebVar2.e = ebVar3;
            ebVar.d = ebVar3;
            return ebVar3;
        }
        eb ebVar4 = this.a.e;
        if (ebVar4.c + i > 2048) {
            return ebVar4.a(ec.a.a());
        }
        return ebVar4;
    }

    @Override // com.chartboost.sdk.impl.ed
    public void a(dx dxVar, long j) {
        if (dxVar == this) {
            throw new IllegalArgumentException("source == this");
        }
        ef.a(dxVar.b, 0L, j);
        while (j > 0) {
            if (j < dxVar.a.c - dxVar.a.b) {
                eb ebVar = this.a != null ? this.a.e : null;
                if (ebVar == null || ((long) (ebVar.c - ebVar.b)) + j > 2048) {
                    dxVar.a = dxVar.a.a((int) j);
                } else {
                    dxVar.a.a(ebVar, (int) j);
                    dxVar.b -= j;
                    this.b += j;
                    return;
                }
            }
            eb ebVar2 = dxVar.a;
            long j2 = ebVar2.c - ebVar2.b;
            dxVar.a = ebVar2.a();
            if (this.a == null) {
                this.a = ebVar2;
                eb ebVar3 = this.a;
                eb ebVar4 = this.a;
                eb ebVar5 = this.a;
                ebVar4.e = ebVar5;
                ebVar3.d = ebVar5;
            } else {
                this.a.e.a(ebVar2).b();
            }
            dxVar.b -= j2;
            this.b += j2;
            j -= j2;
        }
    }

    @Override // com.chartboost.sdk.impl.ee
    public long b(dx dxVar, long j) {
        if (this.b == 0) {
            return -1L;
        }
        if (j > this.b) {
            j = this.b;
        }
        dxVar.a(this, j);
        return j;
    }

    public long b(byte b) {
        return a(b, 0L);
    }

    public long a(byte b, long j) {
        eb ebVar = this.a;
        if (ebVar == null) {
            return -1L;
        }
        long j2 = 0;
        do {
            int i = ebVar.c - ebVar.b;
            if (j > i) {
                j -= (long) i;
            } else {
                byte[] bArr = ebVar.a;
                long j3 = ebVar.c;
                for (long j4 = ((long) ebVar.b) + j; j4 < j3; j4++) {
                    if (bArr[(int) j4] == b) {
                        return (j2 + j4) - ((long) ebVar.b);
                    }
                }
                j = 0;
            }
            j2 += (long) i;
            ebVar = ebVar.d;
        } while (ebVar != this.a);
        return -1L;
    }

    @Override // com.chartboost.sdk.impl.ed
    public void a() {
    }

    @Override // com.chartboost.sdk.impl.ed, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
    }

    public boolean equals(Object o) {
        long j = 0;
        if (!(o instanceof dx)) {
            return false;
        }
        dx dxVar = (dx) o;
        if (this.b != dxVar.b) {
            return false;
        }
        if (this.b == 0) {
            return true;
        }
        eb ebVar = this.a;
        eb ebVar2 = dxVar.a;
        int i = ebVar.b;
        int i2 = ebVar2.b;
        while (j < this.b) {
            long jMin = Math.min(ebVar.c - i, ebVar2.c - i2);
            int i3 = 0;
            while (i3 < jMin) {
                int i4 = i + 1;
                byte b = ebVar.a[i];
                int i5 = i2 + 1;
                if (b != ebVar2.a[i2]) {
                    return false;
                }
                i3++;
                i2 = i5;
                i = i4;
            }
            if (i == ebVar.c) {
                ebVar = ebVar.d;
                i = ebVar.b;
            }
            if (i2 == ebVar2.c) {
                ebVar2 = ebVar2.d;
                i2 = ebVar2.b;
            }
            j += jMin;
        }
        return true;
    }

    public int hashCode() {
        eb ebVar = this.a;
        if (ebVar == null) {
            return 0;
        }
        int i = 1;
        do {
            int i2 = ebVar.b;
            int i3 = ebVar.c;
            while (i2 < i3) {
                int i4 = ebVar.a[i2] + (i * 31);
                i2++;
                i = i4;
            }
            ebVar = ebVar.d;
        } while (ebVar != this.a);
        return i;
    }

    public String toString() {
        if (this.b == 0) {
            return "OkBuffer[size=0]";
        }
        if (this.b <= 16) {
            return String.format("OkBuffer[size=%s data=%s]", Long.valueOf(this.b), clone().c(this.b).c());
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(this.a.a, this.a.b, this.a.c - this.a.b);
            for (eb ebVar = this.a.d; ebVar != this.a; ebVar = ebVar.d) {
                messageDigest.update(ebVar.a, ebVar.b, ebVar.c - ebVar.b);
            }
            return String.format("OkBuffer[size=%s md5=%s]", Long.valueOf(this.b), ds.a(messageDigest.digest()).c());
        } catch (NoSuchAlgorithmException e) {
            throw new AssertionError();
        }
    }

    /* JADX INFO: renamed from: p, reason: merged with bridge method [inline-methods] */
    public dx clone() {
        dx dxVar = new dx();
        if (l() == 0) {
            return dxVar;
        }
        dxVar.a(this.a.a, this.a.b, this.a.c - this.a.b);
        for (eb ebVar = this.a.d; ebVar != this.a; ebVar = ebVar.d) {
            dxVar.a(ebVar.a, ebVar.b, ebVar.c - ebVar.b);
        }
        return dxVar;
    }
}
