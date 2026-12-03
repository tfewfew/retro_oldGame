package com.chartboost.sdk.impl;

/* JADX INFO: loaded from: classes.dex */
public final class cc {
    private final boolean a;
    private final boolean b;
    private final int c;
    private final int d;
    private final boolean e;
    private final boolean f;
    private final int g;
    private final int h;
    private final boolean i;

    private cc(boolean z, boolean z2, int i, int i2, boolean z3, boolean z4, int i3, int i4, boolean z5) {
        this.a = z;
        this.b = z2;
        this.c = i;
        this.d = i2;
        this.e = z3;
        this.f = z4;
        this.g = i3;
        this.h = i4;
        this.i = z5;
    }

    public boolean a() {
        return this.a;
    }

    public boolean b() {
        return this.b;
    }

    public int c() {
        return this.c;
    }

    public int d() {
        return this.d;
    }

    public boolean e() {
        return this.e;
    }

    public boolean f() {
        return this.f;
    }

    public int g() {
        return this.g;
    }

    public int h() {
        return this.h;
    }

    public boolean i() {
        return this.i;
    }

    public static cc a(cw cwVar) {
        String str;
        boolean z = false;
        boolean z2 = false;
        int iA = -1;
        int iA2 = -1;
        boolean z3 = false;
        boolean z4 = false;
        int iA3 = -1;
        int iA4 = -1;
        boolean z5 = false;
        for (int i = 0; i < cwVar.a(); i++) {
            if (cwVar.a(i).equalsIgnoreCase("Cache-Control") || cwVar.a(i).equalsIgnoreCase("Pragma")) {
                String strB = cwVar.b(i);
                boolean z6 = z;
                int i2 = 0;
                while (i2 < strB.length()) {
                    int iA5 = cv.a(strB, i2, "=,;");
                    String strTrim = strB.substring(i2, iA5).trim();
                    if (iA5 == strB.length() || strB.charAt(iA5) == ',' || strB.charAt(iA5) == ';') {
                        i2 = iA5 + 1;
                        str = null;
                    } else {
                        int iA6 = cv.a(strB, iA5 + 1);
                        if (iA6 < strB.length() && strB.charAt(iA6) == '\"') {
                            int i3 = iA6 + 1;
                            int iA7 = cv.a(strB, i3, "\"");
                            String strSubstring = strB.substring(i3, iA7);
                            i2 = iA7 + 1;
                            str = strSubstring;
                        } else {
                            int iA8 = cv.a(strB, iA6, ",;");
                            String strTrim2 = strB.substring(iA6, iA8).trim();
                            i2 = iA8;
                            str = strTrim2;
                        }
                    }
                    if ("no-cache".equalsIgnoreCase(strTrim)) {
                        z6 = true;
                    } else if ("no-store".equalsIgnoreCase(strTrim)) {
                        z2 = true;
                    } else if ("max-age".equalsIgnoreCase(strTrim)) {
                        iA = cv.a(str);
                    } else if ("s-maxage".equalsIgnoreCase(strTrim)) {
                        iA2 = cv.a(str);
                    } else if ("public".equalsIgnoreCase(strTrim)) {
                        z3 = true;
                    } else if ("must-revalidate".equalsIgnoreCase(strTrim)) {
                        z4 = true;
                    } else if ("max-stale".equalsIgnoreCase(strTrim)) {
                        iA3 = cv.a(str);
                    } else if ("min-fresh".equalsIgnoreCase(strTrim)) {
                        iA4 = cv.a(str);
                    } else if ("only-if-cached".equalsIgnoreCase(strTrim)) {
                        z5 = true;
                    }
                }
                z = z6;
            }
        }
        return new cc(z, z2, iA, iA2, z3, z4, iA3, iA4, z5);
    }
}
