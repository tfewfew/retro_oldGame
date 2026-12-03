package com.chartboost.sdk.Libraries;

import android.os.Build;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class k {
    public static boolean a = false;
    public static boolean b = true;

    public static boolean a() {
        a = b() || c() || d();
        b = false;
        return a;
    }

    private static boolean b() {
        String str = Build.TAGS;
        return str != null && str.contains("test-keys");
    }

    private static boolean c() {
        try {
            return new File("/system/app/Superuser.apk").exists();
        } catch (Exception e) {
            return false;
        }
    }

    private static boolean d() {
        return new a().a(a.EnumC0003a.check_su_binary) != null;
    }

    private static class a {
        private String a;

        private a() {
            this.a = a.class.getName();
        }

        /* JADX INFO: renamed from: com.chartboost.sdk.Libraries.k$a$a, reason: collision with other inner class name */
        public enum EnumC0003a {
            check_su_binary(new String[]{"/system/xbin/which", "su"});

            String[] b;

            EnumC0003a(String[] strArr) {
                this.b = strArr;
            }
        }

        public ArrayList<String> a(EnumC0003a enumC0003a) {
            ArrayList<String> arrayList = new ArrayList<>();
            try {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec(enumC0003a.b).getInputStream()));
                while (true) {
                    try {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        }
                        CBLogging.a(this.a, "--> Line received: " + line);
                        arrayList.add(line);
                    } catch (Exception e) {
                        CBLogging.b("Root", "error reading root status", e);
                    }
                }
                CBLogging.a(this.a, "--> Full response was: " + arrayList);
                return arrayList;
            } catch (Exception e2) {
                return null;
            }
        }
    }
}
