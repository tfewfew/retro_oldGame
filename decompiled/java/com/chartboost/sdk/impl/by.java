package com.chartboost.sdk.impl;

import java.lang.reflect.Array;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.Map;
import java.util.SimpleTimeZone;
import java.util.UUID;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class by {
    public static ca a() {
        bw bwVarB = b();
        bwVarB.a(Date.class, new i(bwVarB));
        bwVarB.a(fp.class, new g(bwVarB));
        bwVarB.a(fq.class, new h());
        bwVarB.a(byte[].class, new h());
        return bwVarB;
    }

    static bw b() {
        bw bwVar = new bw();
        bwVar.a(Object[].class, new m(bwVar));
        bwVar.a(Boolean.class, new q());
        bwVar.a(fr.class, new a(bwVar));
        bwVar.a(fs.class, new b(bwVar));
        bwVar.a(bt.class, new d(bwVar));
        bwVar.a(bu.class, new e(bwVar));
        bwVar.a(Iterable.class, new f(bwVar));
        bwVar.a(Map.class, new j(bwVar));
        bwVar.a(ft.class, new k(bwVar));
        bwVar.a(fu.class, new l(bwVar));
        bwVar.a(Number.class, new q());
        bwVar.a(fv.class, new n(bwVar));
        bwVar.a(Pattern.class, new o(bwVar));
        bwVar.a(String.class, new p());
        bwVar.a(UUID.class, new r(bwVar));
        return bwVar;
    }

    private static abstract class c extends bv {
        protected final ca a;

        c(ca caVar) {
            this.a = caVar;
        }
    }

    private static class h extends bv {
        private h() {
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            sb.append("<Binary Data>");
        }
    }

    private static class m extends c {
        m(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            sb.append("[ ");
            for (int i = 0; i < Array.getLength(obj); i++) {
                if (i > 0) {
                    sb.append(" , ");
                }
                this.a.a(Array.get(obj, i), sb);
            }
            sb.append("]");
        }
    }

    private static class q extends bv {
        private q() {
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            sb.append(obj.toString());
        }
    }

    private static class g extends c {
        g(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            fp fpVar = (fp) obj;
            br brVar = new br();
            brVar.put("$ts", Integer.valueOf(fpVar.a()));
            brVar.put("$inc", Integer.valueOf(fpVar.b()));
            this.a.a(brVar, sb);
        }
    }

    private static class a extends c {
        a(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            br brVar = new br();
            brVar.put("$code", ((fr) obj).a());
            this.a.a(brVar, sb);
        }
    }

    private static class b extends c {
        b(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            fs fsVar = (fs) obj;
            br brVar = new br();
            brVar.put("$code", fsVar.a());
            brVar.put("$scope", fsVar.b());
            this.a.a(brVar, sb);
        }
    }

    private static class i extends c {
        i(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'");
            simpleDateFormat.setCalendar(new GregorianCalendar(new SimpleTimeZone(0, "GMT")));
            this.a.a(new br("$date", simpleDateFormat.format((Date) obj)), sb);
        }
    }

    private static class d extends c {
        d(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            sb.append("{ ");
            bt btVar = (bt) obj;
            boolean z = true;
            for (String str : btVar.keySet()) {
                if (z) {
                    z = false;
                } else {
                    sb.append(" , ");
                }
                bx.a(sb, str);
                sb.append(" : ");
                this.a.a(btVar.a(str), sb);
            }
            sb.append("}");
        }
    }

    private static class e extends c {
        e(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            bu buVar = (bu) obj;
            br brVar = new br();
            brVar.put("$ref", buVar.b());
            brVar.put("$id", buVar.a());
            this.a.a(brVar, sb);
        }
    }

    private static class f extends c {
        f(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            boolean z = true;
            sb.append("[ ");
            for (Object obj2 : (Iterable) obj) {
                if (z) {
                    z = false;
                } else {
                    sb.append(" , ");
                }
                this.a.a(obj2, sb);
            }
            sb.append("]");
        }
    }

    private static class j extends c {
        j(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            sb.append("{ ");
            boolean z = true;
            for (Map.Entry entry : ((Map) obj).entrySet()) {
                if (z) {
                    z = false;
                } else {
                    sb.append(" , ");
                }
                bx.a(sb, entry.getKey().toString());
                sb.append(" : ");
                this.a.a(entry.getValue(), sb);
            }
            sb.append("}");
        }
    }

    private static class k extends c {
        k(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            this.a.a(new br("$maxKey", 1), sb);
        }
    }

    private static class l extends c {
        l(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            this.a.a(new br("$minKey", 1), sb);
        }
    }

    private static class n extends c {
        n(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            this.a.a(new br("$oid", obj.toString()), sb);
        }
    }

    private static class o extends c {
        o(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            br brVar = new br();
            brVar.put("$regex", obj.toString());
            if (((Pattern) obj).flags() != 0) {
                brVar.put("$options", bs.a(((Pattern) obj).flags()));
            }
            this.a.a(brVar, sb);
        }
    }

    private static class p extends bv {
        private p() {
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            bx.a(sb, (String) obj);
        }
    }

    private static class r extends c {
        r(ca caVar) {
            super(caVar);
        }

        @Override // com.chartboost.sdk.impl.ca
        public void a(Object obj, StringBuilder sb) {
            br brVar = new br();
            brVar.put("$uuid", ((UUID) obj).toString());
            this.a.a(brVar, sb);
        }
    }
}
