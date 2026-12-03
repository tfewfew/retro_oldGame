package com.mediav.ads.sdk.d;

import android.content.Context;
import android.os.Environment;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import org.apache.http.util.EncodingUtils;
import org.json.JSONObject;
import org.json.JSONTokener;

/* JADX INFO: loaded from: classes.dex */
public class q {
    private Context j;

    public q() {
    }

    public q(Context context) {
        this.j = context;
        try {
            l(a("mv_swich.cfg", this.j));
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("更新配置:读错误 Error=" + e.getMessage());
        }
        new Thread(new r(this)).start();
    }

    public static String W() {
        return Environment.getExternalStorageState().equals("mounted") ? Environment.getExternalStorageDirectory().toString() : "";
    }

    public static String a(String str, Context context) {
        String string;
        IOException e;
        FileNotFoundException e2;
        try {
            File file = new File(String.valueOf(context.getFilesDir().getAbsolutePath()) + "/" + str);
            if (!file.exists()) {
                file.createNewFile();
            }
            FileInputStream fileInputStreamOpenFileInput = context.openFileInput(str);
            byte[] bArr = new byte[fileInputStreamOpenFileInput.available()];
            fileInputStreamOpenFileInput.read(bArr);
            string = EncodingUtils.getString(bArr, "UTF-8");
            try {
                fileInputStreamOpenFileInput.close();
            } catch (FileNotFoundException e3) {
                e2 = e3;
                com.mediav.ads.sdk.e.c.p("读文件错误：" + e2.getMessage());
            } catch (IOException e4) {
                e = e4;
                com.mediav.ads.sdk.e.c.p("读文件错误：" + e.getMessage());
            }
        } catch (FileNotFoundException e5) {
            string = "";
            e2 = e5;
        } catch (IOException e6) {
            string = "";
            e = e6;
        }
        return string;
    }

    public static void a(String str, String str2, Context context) {
        try {
            FileOutputStream fileOutputStreamOpenFileOutput = context.openFileOutput(str, 0);
            fileOutputStreamOpenFileOutput.write(str2.getBytes());
            fileOutputStreamOpenFileOutput.close();
        } catch (FileNotFoundException e) {
            com.mediav.ads.sdk.e.c.p("写文件错误" + e.getMessage());
        } catch (IOException e2) {
            com.mediav.ads.sdk.e.c.p("写文件错误" + e2.getMessage());
        }
    }

    private static Boolean b(int i) {
        return i != 0;
    }

    public static void b(String str, String str2, Context context) {
        try {
            FileOutputStream fileOutputStreamOpenFileOutput = context.openFileOutput(str, 32768);
            fileOutputStreamOpenFileOutput.write(str2.getBytes());
            fileOutputStreamOpenFileOutput.close();
        } catch (FileNotFoundException e) {
            com.mediav.ads.sdk.e.c.p("写追加错误：" + e.getMessage());
        } catch (IOException e2) {
            com.mediav.ads.sdk.e.c.p("写追加错误：" + e2.getMessage());
        }
    }

    public static void m(String str) {
        if (com.mediav.ads.sdk.e.f.u(str)) {
            File file = new File(str);
            if (file.exists()) {
                file.delete();
            }
        }
    }

    public final Boolean l(String str) {
        if (str == "") {
            com.mediav.ads.sdk.e.c.o("更新配置:失败 数据不正常");
            return false;
        }
        try {
            JSONObject jSONObject = (JSONObject) new JSONTokener(str).nextValue();
            com.mediav.ads.sdk.c.e.aS = b(jSONObject.getInt("SWH"));
            com.mediav.ads.sdk.c.e.aT = b(jSONObject.getInt("LOG"));
            com.mediav.ads.sdk.c.e.aU = b(jSONObject.getInt("CRASH"));
            com.mediav.ads.sdk.c.e.aV = b(jSONObject.getInt("ERROR"));
            com.mediav.ads.sdk.c.e.aW = b(jSONObject.getInt("DEV"));
            com.mediav.ads.sdk.c.e.aX = b(jSONObject.getInt("BANNER"));
            com.mediav.ads.sdk.c.e.aY = b(jSONObject.getInt("FS"));
            com.mediav.ads.sdk.c.e.aZ = b(jSONObject.getInt("INT"));
            return true;
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("更新配置:数据解析错误，ErrorCode =" + e.getMessage());
            return false;
        }
    }
}
