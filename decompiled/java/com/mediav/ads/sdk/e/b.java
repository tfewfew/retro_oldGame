package com.mediav.ads.sdk.e;

import android.content.Context;
import android.os.Environment;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import org.apache.http.util.EncodingUtils;

/* JADX INFO: loaded from: classes.dex */
public final class b {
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
                c.p("读文件错误：" + e2.getMessage());
            } catch (IOException e4) {
                e = e4;
                c.p("读文件错误：" + e.getMessage());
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
            c.p("写文件错误" + e.getMessage());
        } catch (IOException e2) {
            c.p("写文件错误" + e2.getMessage());
        }
    }

    public static void b(String str, String str2, Context context) {
        try {
            FileOutputStream fileOutputStreamOpenFileOutput = context.openFileOutput(str, 32768);
            fileOutputStreamOpenFileOutput.write(str2.getBytes());
            fileOutputStreamOpenFileOutput.close();
        } catch (FileNotFoundException e) {
            c.p("写追加错误：" + e.getMessage());
        } catch (IOException e2) {
            c.p("写追加错误：" + e2.getMessage());
        }
    }

    public static void m(String str) {
        if (f.u(str)) {
            File file = new File(str);
            if (file.exists()) {
                file.delete();
            }
        }
    }
}
