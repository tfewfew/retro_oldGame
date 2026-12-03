package com.chartboost.sdk.impl;

import java.io.IOException;
import java.io.InputStream;
import java.util.Date;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class ct {
    private static final di.a d = new di.a() { // from class: com.chartboost.sdk.impl.ct.1
        @Override // com.chartboost.sdk.impl.di.a
        public InputStream a() {
            return cs.c;
        }
    };
    private static final dn e;
    public final dg a;
    public final di b;
    public final ck c;

    static {
        try {
            e = new dn("HTTP/1.1 504 Gateway Timeout");
        } catch (IOException e2) {
            throw new AssertionError();
        }
    }

    private ct(dg dgVar, di diVar, ck ckVar) {
        this.a = dgVar;
        this.b = diVar;
        this.c = ckVar;
    }

    public static boolean a(di diVar, dg dgVar) {
        int iC = diVar.c();
        if (iC != 200 && iC != 203 && iC != 300 && iC != 301 && iC != 410) {
            return false;
        }
        cc ccVarJ = diVar.j();
        return (dgVar.a("Authorization") == null || ccVarJ.e() || ccVarJ.f() || ccVarJ.d() != -1) && !ccVarJ.b();
    }

    public static class a {
        final long a;
        final dg b;
        final di c;
        private Date d;
        private String e;
        private Date f;
        private String g;
        private Date h;
        private long i;
        private long j;
        private String k;
        private int l;

        public a(long j, dg dgVar, di diVar) {
            this.l = -1;
            this.a = j;
            this.b = dgVar;
            this.c = diVar;
            if (diVar != null) {
                for (int i = 0; i < diVar.g().a(); i++) {
                    String strA = diVar.g().a(i);
                    String strB = diVar.g().b(i);
                    if ("Date".equalsIgnoreCase(strA)) {
                        this.d = cz.a(strB);
                        this.e = strB;
                    } else if ("Expires".equalsIgnoreCase(strA)) {
                        this.h = cz.a(strB);
                    } else if ("Last-Modified".equalsIgnoreCase(strA)) {
                        this.f = cz.a(strB);
                        this.g = strB;
                    } else if ("ETag".equalsIgnoreCase(strA)) {
                        this.k = strB;
                    } else if ("Age".equalsIgnoreCase(strA)) {
                        this.l = cv.a(strB);
                    } else if (df.b.equalsIgnoreCase(strA)) {
                        this.i = Long.parseLong(strB);
                    } else if (df.c.equalsIgnoreCase(strA)) {
                        this.j = Long.parseLong(strB);
                    }
                }
            }
        }

        public ct a() {
            ct ctVarB = b();
            if (ctVarB.c == ck.CACHE || !this.b.j().i()) {
                return ctVarB;
            }
            return new ct(ctVarB.a, new di.b().a(ctVarB.a).a(ct.e).a(ck.NONE).a(ct.d).a(), ck.NONE);
        }

        private ct b() {
            long millis = 0;
            if (this.c == null) {
                return new ct(this.b, this.c, ck.NETWORK);
            }
            if (this.b.k() && this.c.f() == null) {
                return new ct(this.b, this.c, ck.NETWORK);
            }
            if (!ct.a(this.c, this.b)) {
                return new ct(this.b, this.c, ck.NETWORK);
            }
            cc ccVarJ = this.b.j();
            if (ccVarJ.a() || a(this.b)) {
                return new ct(this.b, this.c, ck.NETWORK);
            }
            long jD = d();
            long jC = c();
            if (ccVarJ.c() != -1) {
                jC = Math.min(jC, TimeUnit.SECONDS.toMillis(ccVarJ.c()));
            }
            long millis2 = ccVarJ.h() != -1 ? TimeUnit.SECONDS.toMillis(ccVarJ.h()) : 0L;
            cc ccVarJ2 = this.c.j();
            if (!ccVarJ2.f() && ccVarJ.g() != -1) {
                millis = TimeUnit.SECONDS.toMillis(ccVarJ.g());
            }
            if (!ccVarJ2.a() && jD + millis2 < millis + jC) {
                di.b bVarA = this.c.i().a(ck.CACHE);
                if (millis2 + jD >= jC) {
                    bVarA.b("Warning", "110 HttpURLConnection \"Response is stale\"");
                }
                if (jD > 86400000 && e()) {
                    bVarA.b("Warning", "113 HttpURLConnection \"Heuristic expiration\"");
                }
                return new ct(this.b, bVarA.a(), ck.CACHE);
            }
            dg.b bVarF = this.b.f();
            if (this.f != null) {
                bVarF.a("If-Modified-Since", this.g);
            } else if (this.d != null) {
                bVarF.a("If-Modified-Since", this.e);
            }
            if (this.k != null) {
                bVarF.a("If-None-Match", this.k);
            }
            dg dgVarA = bVarF.a();
            return new ct(dgVarA, this.c, a(dgVarA) ? ck.CONDITIONAL_CACHE : ck.NETWORK);
        }

        private long c() {
            cc ccVarJ = this.c.j();
            if (ccVarJ.c() != -1) {
                return TimeUnit.SECONDS.toMillis(ccVarJ.c());
            }
            if (this.h != null) {
                long time = this.h.getTime() - (this.d != null ? this.d.getTime() : this.j);
                if (time <= 0) {
                    time = 0;
                }
                return time;
            }
            if (this.f == null || this.c.a().a().getQuery() != null) {
                return 0L;
            }
            long time2 = (this.d != null ? this.d.getTime() : this.i) - this.f.getTime();
            if (time2 > 0) {
                return time2 / 10;
            }
            return 0L;
        }

        private long d() {
            long jMax = this.d != null ? Math.max(0L, this.j - this.d.getTime()) : 0L;
            if (this.l != -1) {
                jMax = Math.max(jMax, TimeUnit.SECONDS.toMillis(this.l));
            }
            return jMax + (this.j - this.i) + (this.a - this.j);
        }

        private boolean e() {
            return this.c.j().c() == -1 && this.h == null;
        }

        private static boolean a(dg dgVar) {
            return (dgVar.a("If-Modified-Since") == null && dgVar.a("If-None-Match") == null) ? false : true;
        }
    }
}
