package com.chartboost.sdk.impl;

import java.io.EOFException;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.SocketTimeoutException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class ev {
    static final /* synthetic */ boolean d;
    long b;
    final a c;
    private final int e;
    private final eu f;
    private final int g;
    private final List<ej> i;
    private List<ej> j;
    private final b k;
    long a = 0;
    private long h = 0;
    private eg l = null;

    static {
        d = !ev.class.desiredAssertionStatus();
    }

    ev(int i, eu euVar, boolean z, boolean z2, int i2, List<ej> list) {
        if (euVar == null) {
            throw new NullPointerException("connection == null");
        }
        if (list == null) {
            throw new NullPointerException("requestHeaders == null");
        }
        this.e = i;
        this.f = euVar;
        this.b = euVar.f.d(65536);
        this.k = new b(euVar.e.d(65536));
        this.c = new a();
        this.k.g = z2;
        this.c.d = z;
        this.g = i2;
        this.i = list;
    }

    public synchronized boolean a() {
        boolean z = false;
        synchronized (this) {
            if (this.l == null && ((!this.k.g && !this.k.f) || ((!this.c.d && !this.c.c) || this.j == null))) {
                z = true;
            }
        }
        return z;
    }

    public boolean b() {
        return this.f.b == ((this.e & 1) == 1);
    }

    public synchronized List<ej> c() throws IOException {
        long jNanoTime;
        long jNanoTime2;
        if (this.h != 0) {
            jNanoTime = System.nanoTime() / 1000000;
            jNanoTime2 = this.h;
        } else {
            jNanoTime = 0;
            jNanoTime2 = 0;
        }
        while (this.j == null && this.l == null) {
            try {
                if (this.h == 0) {
                    wait();
                } else if (jNanoTime2 > 0) {
                    wait(jNanoTime2);
                    jNanoTime2 = (this.h + jNanoTime) - (System.nanoTime() / 1000000);
                } else {
                    throw new SocketTimeoutException("Read response header timeout. readTimeoutMillis: " + this.h);
                }
            } catch (InterruptedException e) {
                InterruptedIOException interruptedIOException = new InterruptedIOException();
                interruptedIOException.initCause(e);
                throw interruptedIOException;
            }
        }
        if (this.j != null) {
        } else {
            throw new IOException("stream was reset: " + this.l);
        }
        return this.j;
    }

    public void a(long j) {
        this.h = j;
    }

    public long d() {
        return this.h;
    }

    public ee e() {
        return this.k;
    }

    public ed f() {
        synchronized (this) {
            if (this.j == null && !b()) {
                throw new IllegalStateException("reply before requesting the sink");
            }
        }
        return this.c;
    }

    public void a(eg egVar) throws IOException {
        if (d(egVar)) {
            this.f.b(this.e, egVar);
        }
    }

    public void b(eg egVar) {
        if (d(egVar)) {
            this.f.a(this.e, egVar);
        }
    }

    private boolean d(eg egVar) {
        if (!d && Thread.holdsLock(this)) {
            throw new AssertionError();
        }
        synchronized (this) {
            if (this.l != null) {
                return false;
            }
            if (this.k.g && this.c.d) {
                return false;
            }
            this.l = egVar;
            notifyAll();
            this.f.b(this.e);
            return true;
        }
    }

    void a(List<ej> list, ek ekVar) {
        if (!d && Thread.holdsLock(this)) {
            throw new AssertionError();
        }
        eg egVar = null;
        boolean zA = true;
        synchronized (this) {
            if (this.j == null) {
                if (ekVar.c()) {
                    egVar = eg.PROTOCOL_ERROR;
                } else {
                    this.j = list;
                    zA = a();
                    notifyAll();
                }
            } else if (ekVar.d()) {
                egVar = eg.STREAM_IN_USE;
            } else {
                ArrayList arrayList = new ArrayList();
                arrayList.addAll(this.j);
                arrayList.addAll(list);
                this.j = arrayList;
            }
        }
        if (egVar != null) {
            b(egVar);
        } else if (!zA) {
            this.f.b(this.e);
        }
    }

    void a(dr drVar, int i) throws IOException {
        if (!d && Thread.holdsLock(this)) {
            throw new AssertionError();
        }
        this.k.a(drVar, i);
    }

    void g() {
        boolean zA;
        if (!d && Thread.holdsLock(this)) {
            throw new AssertionError();
        }
        synchronized (this) {
            this.k.g = true;
            zA = a();
            notifyAll();
        }
        if (!zA) {
            this.f.b(this.e);
        }
    }

    synchronized void c(eg egVar) {
        if (this.l == null) {
            this.l = egVar;
            notifyAll();
        }
    }

    private final class b implements ee {
        static final /* synthetic */ boolean a;
        private final dx c;
        private final dx d;
        private final long e;
        private boolean f;
        private boolean g;

        static {
            a = !ev.class.desiredAssertionStatus();
        }

        private b(long j) {
            this.c = new dx();
            this.d = new dx();
            this.e = j;
        }

        @Override // com.chartboost.sdk.impl.ee
        public long b(dx dxVar, long j) throws IOException {
            long jB;
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            synchronized (ev.this) {
                a();
                b();
                if (this.d.l() == 0) {
                    jB = -1;
                } else {
                    jB = this.d.b(dxVar, Math.min(j, this.d.l()));
                    ev.this.a += jB;
                    if (ev.this.a >= ev.this.f.f.d(65536) / 2) {
                        ev.this.f.a(ev.this.e, ev.this.a);
                        ev.this.a = 0L;
                    }
                    synchronized (ev.this.f) {
                        ev.this.f.c += jB;
                        if (ev.this.f.c >= ev.this.f.f.d(65536) / 2) {
                            ev.this.f.a(0, ev.this.f.c);
                            ev.this.f.c = 0L;
                        }
                    }
                }
            }
            return jB;
        }

        private void a() throws IOException {
            long jNanoTime;
            long jNanoTime2;
            if (ev.this.h != 0) {
                jNanoTime2 = System.nanoTime() / 1000000;
                jNanoTime = ev.this.h;
            } else {
                jNanoTime = 0;
                jNanoTime2 = 0;
            }
            while (this.d.l() == 0 && !this.g && !this.f && ev.this.l == null) {
                try {
                    if (ev.this.h == 0) {
                        ev.this.wait();
                    } else if (jNanoTime > 0) {
                        ev.this.wait(jNanoTime);
                        jNanoTime = (ev.this.h + jNanoTime2) - (System.nanoTime() / 1000000);
                    } else {
                        throw new SocketTimeoutException("Read timed out");
                    }
                } catch (InterruptedException e) {
                    throw new InterruptedIOException();
                }
            }
        }

        void a(dr drVar, long j) throws IOException {
            boolean z;
            boolean z2;
            if (!a && Thread.holdsLock(ev.this)) {
                throw new AssertionError();
            }
            while (j > 0) {
                synchronized (ev.this) {
                    z = this.g;
                    z2 = this.d.l() + j > this.e;
                }
                if (z2) {
                    drVar.b(j);
                    ev.this.b(eg.FLOW_CONTROL_ERROR);
                    return;
                }
                if (z) {
                    drVar.b(j);
                    return;
                }
                long jB = drVar.b(this.c, j);
                if (jB == -1) {
                    throw new EOFException();
                }
                j -= jB;
                synchronized (ev.this) {
                    boolean z3 = this.d.l() == 0;
                    this.d.a(this.c, this.c.l());
                    if (z3) {
                        ev.this.notifyAll();
                    }
                }
            }
        }

        @Override // com.chartboost.sdk.impl.ee, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            synchronized (ev.this) {
                this.f = true;
                this.d.o();
                ev.this.notifyAll();
            }
            ev.this.h();
        }

        private void b() throws IOException {
            if (!this.f) {
                if (ev.this.l != null) {
                    throw new IOException("stream was reset: " + ev.this.l);
                }
                return;
            }
            throw new IOException("stream closed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() throws IOException {
        boolean z;
        boolean zA;
        if (!d && Thread.holdsLock(this)) {
            throw new AssertionError();
        }
        synchronized (this) {
            z = !this.k.g && this.k.f && (this.c.d || this.c.c);
            zA = a();
        }
        if (z) {
            a(eg.CANCEL);
        } else if (!zA) {
            this.f.b(this.e);
        }
    }

    final class a implements ed {
        static final /* synthetic */ boolean a;
        private boolean c;
        private boolean d;

        static {
            a = !ev.class.desiredAssertionStatus();
        }

        a() {
        }

        @Override // com.chartboost.sdk.impl.ed
        public void a(dx dxVar, long j) throws IOException {
            long jMin;
            if (!a && Thread.holdsLock(ev.this)) {
                throw new AssertionError();
            }
            while (j > 0) {
                synchronized (ev.this) {
                    while (ev.this.b <= 0) {
                        try {
                            ev.this.wait();
                        } catch (InterruptedException e) {
                            throw new InterruptedIOException();
                        }
                    }
                    ev.this.i();
                    jMin = Math.min(ev.this.b, j);
                    ev.this.b -= jMin;
                }
                j -= jMin;
                ev.this.f.a(ev.this.e, false, dxVar, jMin);
            }
        }

        @Override // com.chartboost.sdk.impl.ed
        public void a() throws IOException {
            if (!a && Thread.holdsLock(ev.this)) {
                throw new AssertionError();
            }
            synchronized (ev.this) {
                ev.this.i();
            }
            ev.this.f.d();
        }

        @Override // com.chartboost.sdk.impl.ed, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (!a && Thread.holdsLock(ev.this)) {
                throw new AssertionError();
            }
            synchronized (ev.this) {
                if (!this.c) {
                    if (!ev.this.c.d) {
                        ev.this.f.a(ev.this.e, true, (dx) null, 0L);
                    }
                    synchronized (ev.this) {
                        this.c = true;
                    }
                    ev.this.f.d();
                    ev.this.h();
                }
            }
        }
    }

    void b(long j) {
        this.b += j;
        if (j > 0) {
            notifyAll();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() throws IOException {
        if (!this.c.c) {
            if (this.c.d) {
                throw new IOException("stream finished");
            }
            if (this.l != null) {
                throw new IOException("stream was reset: " + this.l);
            }
            return;
        }
        throw new IOException("stream closed");
    }
}
