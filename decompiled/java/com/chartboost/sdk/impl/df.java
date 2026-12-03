package com.chartboost.sdk.impl;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class df {
    private static final Comparator<String> f = new Comparator<String>() { // from class: com.chartboost.sdk.impl.df.1
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(String str, String str2) {
            if (str == str2) {
                return 0;
            }
            if (str == null) {
                return -1;
            }
            if (str2 == null) {
                return 1;
            }
            return String.CASE_INSENSITIVE_ORDER.compare(str, str2);
        }
    };
    static final String a = cr.a().b();
    public static final String b = a + "-Sent-Millis";
    public static final String c = a + "-Received-Millis";
    public static final String d = a + "-Response-Source";
    public static final String e = a + "-Selected-Protocol";

    public static long a(dg dgVar) {
        return a(dgVar.d());
    }

    public static long a(di diVar) {
        return a(diVar.g());
    }

    public static long a(cw cwVar) {
        return a(cwVar.a("Content-Length"));
    }

    private static long a(String str) {
        if (str == null) {
            return -1L;
        }
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException e2) {
            return -1L;
        }
    }

    public static Map<String, List<String>> a(cw cwVar, String str) {
        TreeMap treeMap = new TreeMap(f);
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= cwVar.a()) {
                break;
            }
            String strA = cwVar.a(i2);
            String strB = cwVar.b(i2);
            ArrayList arrayList = new ArrayList();
            List list = (List) treeMap.get(strA);
            if (list != null) {
                arrayList.addAll(list);
            }
            arrayList.add(strB);
            treeMap.put(strA, Collections.unmodifiableList(arrayList));
            i = i2 + 1;
        }
        if (str != null) {
            treeMap.put(null, Collections.unmodifiableList(Collections.singletonList(str)));
        }
        return Collections.unmodifiableMap(treeMap);
    }

    public static void a(dg.b bVar, Map<String, List<String>> map) {
        for (Map.Entry<String, List<String>> entry : map.entrySet()) {
            String key = entry.getKey();
            if ("Cookie".equalsIgnoreCase(key) || "Cookie2".equalsIgnoreCase(key)) {
                if (!entry.getValue().isEmpty()) {
                    bVar.b(key, a(entry.getValue()));
                }
            }
        }
    }

    private static String a(List<String> list) {
        int i = 0;
        if (list.size() == 1) {
            return list.get(0);
        }
        StringBuilder sb = new StringBuilder();
        while (true) {
            int i2 = i;
            if (i2 < list.size()) {
                if (i2 > 0) {
                    sb.append("; ");
                }
                sb.append(list.get(i2));
                i = i2 + 1;
            } else {
                return sb.toString();
            }
        }
    }
}
