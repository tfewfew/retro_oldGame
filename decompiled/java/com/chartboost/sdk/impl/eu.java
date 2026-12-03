package com.chartboost.sdk.impl;

import android.support.v4.view.ViewCompat;
import java.io.Closeable;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class eu implements Closeable {
    static final /* synthetic */ boolean k;
    private static final ExecutorService l;
    final cj a;
    final boolean b;
    long c;
    long d;
    final es e;
    final es f;
    final eh g;
    final ei h;
    final long i;
    final b j;
    private final eo m;
    private final Map<Integer, ev> n;
    private final String o;
    private int p;
    private int q;
    private boolean r;
    private long s;
    private Map<Integer, eq> t;
    private final er u;
    private int v;
    private boolean w;
    private final Set<Integer> x;

    static {
        k = !eu.class.desiredAssertionStatus();
        l = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 60L, TimeUnit.SECONDS, new SynchronousQueue(), cs.a("OkHttp SpdyConnection", true));
    }

    private eu(a aVar) {
        ew etVar;
        this.n = new HashMap();
        this.s = System.nanoTime();
        this.c = 0L;
        this.e = new es();
        this.f = new es();
        this.w = false;
        this.x = new LinkedHashSet();
        this.a = aVar.e;
        this.u = aVar.f;
        this.b = aVar.g;
        this.m = aVar.d;
        this.q = aVar.g ? 1 : 2;
        this.v = aVar.g ? 1 : 2;
        if (aVar.g) {
            this.e.a(7, 0, ViewCompat.MEASURED_STATE_TOO_SMALL);
        }
        this.o = aVar.a;
        if (this.a == cj.HTTP_2) {
            etVar = new em();
        } else if (this.a == cj.SPDY_3) {
            etVar = new et();
        } else {
            throw new AssertionError(this.a);
        }
        this.d = this.f.d(65536);
        this.g = etVar.a(aVar.b, this.b);
        this.h = etVar.a(aVar.c, this.b);
        this.i = etVar.a();
        this.j = new b();
        new Thread(this.j).start();
    }

    public cj a() {
        return this.a;
    }

    synchronized ev a(int i) {
        return this.n.get(Integer.valueOf(i));
    }

    synchronized ev b(int i) {
        ev evVarRemove;
        evVarRemove = this.n.remove(Integer.valueOf(i));
        if (evVarRemove != null && this.n.isEmpty()) {
            a(true);
        }
        return evVarRemove;
    }

    private synchronized void a(boolean z) {
        this.s = z ? System.nanoTime() : Long.MAX_VALUE;
    }

    public synchronized boolean b() {
        return this.s != Long.MAX_VALUE;
    }

    public synchronized long c() {
        return this.s;
    }

    public ev a(List<ej> list, boolean z, boolean z2) throws IOException {
        return a(0, list, z, z2);
    }

    private ev a(int i, List<ej> list, boolean z, boolean z2) throws IOException {
        int i2;
        ev evVar;
        boolean z3 = !z;
        boolean z4 = !z2;
        synchronized (this.h) {
            synchronized (this) {
                if (this.r) {
                    throw new IOException("shutdown");
                }
                i2 = this.q;
                this.q += 2;
                evVar = new ev(i2, this, z3, z4, -1, list);
                if (evVar.a()) {
                    this.n.put(Integer.valueOf(i2), evVar);
                    a(false);
                }
            }
            if (i == 0) {
                this.h.a(z3, z4, i2, i, -1, 0, list);
            } else {
                if (this.b) {
                    throw new IllegalArgumentException("client streams shouldn't have associated stream IDs");
                }
                this.h.a(i, i2, list);
            }
        }
        if (!z) {
            this.h.c();
        }
        return evVar;
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0045 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void a(int i, boolean z, dx dxVar, long j) throws IOException {
        int iMin;
        if (j == 0) {
            this.h.a(z, i, dxVar, 0);
            return;
        }
        while (j > 0) {
            synchronized (this) {
                while (this.d <= 0) {
                    try {
                        wait();
                    } catch (InterruptedException e) {
                        throw new InterruptedIOException();
                    }
                }
                iMin = (int) Math.min(Math.min(j, this.d), this.i);
                this.d -= (long) iMin;
            }
            j -= (long) iMin;
            this.h.a(z && j == 0, i, dxVar, iMin);
        }
    }

    void a(long j) {
        this.d += j;
        if (j > 0) {
            notifyAll();
        }
    }

    void a(final int i, final eg egVar) {
        l.submit(new cq("OkHttp %s stream %d", new Object[]{this.o, Integer.valueOf(i)}) { // from class: com.chartboost.sdk.impl.eu.1
            @Override // com.chartboost.sdk.impl.cq
            public void a() {
                try {
                    eu.this.b(i, egVar);
                } catch (IOException e) {
                }
            }
        });
    }

    void b(int i, eg egVar) throws IOException {
        this.h.a(i, egVar);
    }

    void a(final int i, final long j) {
        l.submit(new cq("OkHttp Window Update %s stream %d", new Object[]{this.o, Integer.valueOf(i)}) { // from class: com.chartboost.sdk.impl.eu.2
            @Override // com.chartboost.sdk.impl.cq
            public void a() {
                try {
                    eu.this.h.a(i, j);
                } catch (IOException e) {
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final boolean z, final int i, final int i2, final eq eqVar) {
        l.submit(new cq("OkHttp %s ping %08x%08x", new Object[]{this.o, Integer.valueOf(i), Integer.valueOf(i2)}) { // from class: com.chartboost.sdk.impl.eu.3
            @Override // com.chartboost.sdk.impl.cq
            public void a() {
                try {
                    eu.this.b(z, i, i2, eqVar);
                } catch (IOException e) {
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(boolean z, int i, int i2, eq eqVar) throws IOException {
        synchronized (this.h) {
            if (eqVar != null) {
                eqVar.a();
                this.h.a(z, i, i2);
            } else {
                this.h.a(z, i, i2);
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized eq c(int i) {
        return this.t != null ? this.t.remove(Integer.valueOf(i)) : null;
    }

    public void d() throws IOException {
        this.h.c();
    }

    public void a(eg egVar) throws IOException {
        synchronized (this.h) {
            synchronized (this) {
                if (!this.r) {
                    this.r = true;
                    this.h.a(this.p, egVar, cs.a);
                }
            }
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        a(eg.NO_ERROR, eg.CANCEL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(eg egVar, eg egVar2) throws IOException {
        IOException iOException;
        ev[] evVarArr;
        eq[] eqVarArr;
        if (!k && Thread.holdsLock(this)) {
            throw new AssertionError();
        }
        try {
            a(egVar);
            iOException = null;
        } catch (IOException e) {
            iOException = e;
        }
        synchronized (this) {
            if (this.n.isEmpty()) {
                evVarArr = null;
            } else {
                ev[] evVarArr2 = (ev[]) this.n.values().toArray(new ev[this.n.size()]);
                this.n.clear();
                a(false);
                evVarArr = evVarArr2;
            }
            if (this.t != null) {
                eq[] eqVarArr2 = (eq[]) this.t.values().toArray(new eq[this.t.size()]);
                this.t = null;
                eqVarArr = eqVarArr2;
            } else {
                eqVarArr = null;
            }
        }
        if (evVarArr != null) {
            IOException iOException2 = iOException;
            for (ev evVar : evVarArr) {
                try {
                    evVar.a(egVar2);
                } catch (IOException e2) {
                    if (iOException2 != null) {
                        iOException2 = e2;
                    }
                }
            }
            iOException = iOException2;
        }
        if (eqVarArr != null) {
            for (eq eqVar : eqVarArr) {
                eqVar.c();
            }
        }
        try {
            this.g.close();
        } catch (IOException e3) {
            iOException = e3;
        }
        try {
            this.h.close();
            e = iOException;
        } catch (IOException e4) {
            e = e4;
            if (iOException != null) {
                e = iOException;
            }
        }
        if (e != null) {
            throw e;
        }
    }

    public void e() throws IOException {
        this.h.a();
        this.h.a(this.e);
    }

    public static class a {
        private String a;
        private dr b;
        private dq c;
        private eo d = eo.a;
        private cj e = cj.SPDY_3;
        private er f = er.a;
        private boolean g;

        public a(String str, boolean z, dr drVar, dq dqVar) {
            this.a = str;
            this.g = z;
            this.b = drVar;
            this.c = dqVar;
        }

        public a a(cj cjVar) {
            this.e = cjVar;
            return this;
        }

        public eu a() {
            return new eu(this);
        }
    }

    class b extends cq implements eh.a {
        private b() {
            super("OkHttp %s", eu.this.o);
        }

        @Override // com.chartboost.sdk.impl.cq
        protected void a() throws Throwable {
            eg egVar;
            eg egVar2 = eg.INTERNAL_ERROR;
            eg egVar3 = eg.INTERNAL_ERROR;
            try {
                try {
                    if (!eu.this.b) {
                        eu.this.g.a();
                    }
                    while (eu.this.g.a(this)) {
                    }
                    egVar2 = eg.NO_ERROR;
                    try {
                        eu.this.a(egVar2, eg.CANCEL);
                    } catch (IOException e) {
                    }
                } catch (IOException e2) {
                    egVar = eg.PROTOCOL_ERROR;
                    try {
                        try {
                            eu.this.a(egVar, eg.PROTOCOL_ERROR);
                        } catch (IOException e3) {
                        }
                    } catch (Throwable th) {
                        th = th;
                        try {
                            eu.this.a(egVar, egVar3);
                        } catch (IOException e4) {
                        }
                        throw th;
                    }
                }
            } catch (Throwable th2) {
                egVar = egVar2;
                th = th2;
                eu.this.a(egVar, egVar3);
                throw th;
            }
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(boolean z, int i, dr drVar, int i2) throws IOException {
            if (eu.this.d(i)) {
                eu.this.a(i, drVar, i2, z);
                return;
            }
            ev evVarA = eu.this.a(i);
            if (evVarA == null) {
                eu.this.a(i, eg.INVALID_STREAM);
                drVar.b(i2);
            } else {
                evVarA.a(drVar, i2);
                if (z) {
                    evVarA.g();
                }
            }
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(boolean z, boolean z2, int i, int i2, int i3, List<ej> list, ek ekVar) {
            if (eu.this.d(i)) {
                eu.this.a(i, list, z2);
                return;
            }
            synchronized (eu.this) {
                if (!eu.this.r) {
                    ev evVarA = eu.this.a(i);
                    if (evVarA == null) {
                        if (!ekVar.a()) {
                            if (i > eu.this.p) {
                                if (i % 2 != eu.this.q % 2) {
                                    final ev evVar = new ev(i, eu.this, z, z2, i3, list);
                                    eu.this.p = i;
                                    eu.this.n.put(Integer.valueOf(i), evVar);
                                    eu.l.submit(new cq("OkHttp %s stream %d", new Object[]{eu.this.o, Integer.valueOf(i)}) { // from class: com.chartboost.sdk.impl.eu.b.1
                                        @Override // com.chartboost.sdk.impl.cq
                                        public void a() {
                                            try {
                                                eu.this.m.a(evVar);
                                            } catch (IOException e) {
                                                throw new RuntimeException(e);
                                            }
                                        }
                                    });
                                }
                            }
                        } else {
                            eu.this.a(i, eg.INVALID_STREAM);
                        }
                    } else if (ekVar.b()) {
                        evVarA.b(eg.PROTOCOL_ERROR);
                        eu.this.b(i);
                    } else {
                        evVarA.a(list, ekVar);
                        if (z2) {
                            evVarA.g();
                        }
                    }
                }
            }
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(int i, eg egVar) {
            if (eu.this.d(i)) {
                eu.this.c(i, egVar);
                return;
            }
            ev evVarB = eu.this.b(i);
            if (evVarB != null) {
                evVarB.c(egVar);
            }
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(boolean z, es esVar) {
            long j;
            ev[] evVarArr = null;
            synchronized (eu.this) {
                int iD = eu.this.f.d(65536);
                if (z) {
                    eu.this.f.a();
                }
                eu.this.f.a(esVar);
                if (eu.this.a() == cj.HTTP_2) {
                    c();
                }
                int iD2 = eu.this.f.d(65536);
                if (iD2 == -1 || iD2 == iD) {
                    j = 0;
                } else {
                    j = iD2 - iD;
                    if (!eu.this.w) {
                        eu.this.a(j);
                        eu.this.w = true;
                    }
                    if (!eu.this.n.isEmpty()) {
                        evVarArr = (ev[]) eu.this.n.values().toArray(new ev[eu.this.n.size()]);
                    }
                }
            }
            if (evVarArr != null && j != 0) {
                for (ev evVar : eu.this.n.values()) {
                    synchronized (evVar) {
                        evVar.b(j);
                    }
                }
            }
        }

        private void c() {
            eu.l.submit(new cq("OkHttp %s ACK Settings", eu.this.o) { // from class: com.chartboost.sdk.impl.eu.b.2
                @Override // com.chartboost.sdk.impl.cq
                public void a() {
                    try {
                        eu.this.h.b();
                    } catch (IOException e) {
                    }
                }
            });
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void b() {
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(boolean z, int i, int i2) {
            if (z) {
                eq eqVarC = eu.this.c(i);
                if (eqVarC != null) {
                    eqVarC.b();
                    return;
                }
                return;
            }
            eu.this.a(true, i, i2, (eq) null);
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(int i, eg egVar, ds dsVar) {
            if (dsVar.e() > 0) {
            }
            synchronized (eu.this) {
                eu.this.r = true;
                Iterator it = eu.this.n.entrySet().iterator();
                while (it.hasNext()) {
                    Map.Entry entry = (Map.Entry) it.next();
                    if (((Integer) entry.getKey()).intValue() > i && ((ev) entry.getValue()).b()) {
                        ((ev) entry.getValue()).c(eg.REFUSED_STREAM);
                        it.remove();
                    }
                }
            }
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(int i, long j) {
            if (i == 0) {
                synchronized (eu.this) {
                    eu.this.d += j;
                    eu.this.notifyAll();
                }
                return;
            }
            ev evVarA = eu.this.a(i);
            if (evVarA != null) {
                synchronized (evVarA) {
                    evVarA.b(j);
                }
            }
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(int i, int i2) {
        }

        @Override // com.chartboost.sdk.impl.eh.a
        public void a(int i, int i2, List<ej> list) {
            eu.this.a(i2, list);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean d(int i) {
        return this.a == cj.HTTP_2 && i != 0 && (i & 1) == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final int i, final List<ej> list) {
        synchronized (this) {
            if (this.x.contains(Integer.valueOf(i))) {
                a(i, eg.PROTOCOL_ERROR);
            } else {
                this.x.add(Integer.valueOf(i));
                l.submit(new cq("OkHttp %s Push Request[%s]", new Object[]{this.o, Integer.valueOf(i)}) { // from class: com.chartboost.sdk.impl.eu.4
                    @Override // com.chartboost.sdk.impl.cq
                    public void a() {
                        if (eu.this.u.a(i, list)) {
                            try {
                                eu.this.h.a(i, eg.CANCEL);
                                synchronized (eu.this) {
                                    eu.this.x.remove(Integer.valueOf(i));
                                }
                            } catch (IOException e) {
                            }
                        }
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final int i, final List<ej> list, final boolean z) {
        l.submit(new cq("OkHttp %s Push Headers[%s]", new Object[]{this.o, Integer.valueOf(i)}) { // from class: com.chartboost.sdk.impl.eu.5
            @Override // com.chartboost.sdk.impl.cq
            public void a() {
                boolean zA = eu.this.u.a(i, list, z);
                if (zA) {
                    try {
                        eu.this.h.a(i, eg.CANCEL);
                    } catch (IOException e) {
                        return;
                    }
                }
                if (zA || z) {
                    synchronized (eu.this) {
                        eu.this.x.remove(Integer.valueOf(i));
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final int i, dr drVar, final int i2, final boolean z) throws IOException {
        final dx dxVar = new dx();
        drVar.a(i2);
        drVar.b(dxVar, i2);
        if (dxVar.l() != i2) {
            throw new IOException(dxVar.l() + " != " + i2);
        }
        l.submit(new cq("OkHttp %s Push Data[%s]", new Object[]{this.o, Integer.valueOf(i)}) { // from class: com.chartboost.sdk.impl.eu.6
            @Override // com.chartboost.sdk.impl.cq
            public void a() {
                try {
                    boolean zA = eu.this.u.a(i, dxVar, i2, z);
                    if (zA) {
                        eu.this.h.a(i, eg.CANCEL);
                    }
                    if (zA || z) {
                        synchronized (eu.this) {
                            try {
                                eu.this.x.remove(Integer.valueOf(i));
                            } catch (Throwable th) {
                                throw th;
                            }
                        }
                    }
                } catch (IOException e) {
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(final int i, final eg egVar) {
        l.submit(new cq("OkHttp %s Push Reset[%s]", new Object[]{this.o, Integer.valueOf(i)}) { // from class: com.chartboost.sdk.impl.eu.7
            @Override // com.chartboost.sdk.impl.cq
            public void a() {
                eu.this.u.a(i, egVar);
                synchronized (eu.this) {
                    eu.this.x.remove(Integer.valueOf(i));
                }
            }
        });
    }
}
