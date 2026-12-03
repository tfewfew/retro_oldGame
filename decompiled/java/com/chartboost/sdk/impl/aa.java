package com.chartboost.sdk.impl;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.http.AndroidHttpClient;
import android.os.Build;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class aa {
    public static l a(Context context, x xVar) {
        File file = new File(context.getCacheDir(), "volley");
        String str = "volley/0";
        try {
            String packageName = context.getPackageName();
            str = String.valueOf(packageName) + "/" + context.getPackageManager().getPackageInfo(packageName, 0).versionCode;
        } catch (PackageManager.NameNotFoundException e) {
        }
        if (xVar == null) {
            if (Build.VERSION.SDK_INT >= 9) {
                xVar = new y();
            } else {
                xVar = new w(AndroidHttpClient.newInstance(str));
            }
        }
        l lVar = new l(new v(file), new t(xVar));
        lVar.a();
        return lVar;
    }
}
