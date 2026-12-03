package com.mediav.ads.sdk.d;

import android.os.AsyncTask;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/* JADX INFO: loaded from: classes.dex */
public class d extends AsyncTask {
    private int bh = 0;
    private int bi = 0;

    /* JADX INFO: Access modifiers changed from: private */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public Boolean doInBackground(com.mediav.ads.sdk.f.a... aVarArr) {
        try {
            com.mediav.ads.sdk.f.a aVar = aVarArr[0];
            String str = aVar.cy;
            com.mediav.ads.sdk.e.c.o(aVar.cy);
            String str2 = aVar.cr;
            File file = new File(str2);
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(1000);
            httpURLConnection.setRequestMethod("GET");
            httpURLConnection.setInstanceFollowRedirects(false);
            if (httpURLConnection.getResponseCode() != 302 && httpURLConnection.getResponseCode() != 301) {
                com.mediav.ads.sdk.e.c.p("下载应用:错误，ErrorCode=" + httpURLConnection.getResponseCode());
                return false;
            }
            String headerField = httpURLConnection.getHeaderField("Location");
            URL url = new URL(headerField);
            if (url.getQuery() != null) {
                for (String str3 : url.getQuery().split("&")) {
                    if (str3.contains("_mvosr")) {
                        String[] strArrSplit = str3.split("=");
                        if (strArrSplit.length > 0) {
                            aVar.cq = strArrSplit[1];
                            break;
                        }
                    }
                }
            }
            HttpURLConnection httpURLConnection2 = (HttpURLConnection) url.openConnection();
            httpURLConnection2.setConnectTimeout(1000);
            httpURLConnection2.setRequestMethod("GET");
            httpURLConnection2.setInstanceFollowRedirects(false);
            httpURLConnection2.setDoInput(true);
            com.mediav.ads.sdk.e.c.o("下载应用:开始, PATH:" + str2 + ",URL:" + headerField);
            this.bh = httpURLConnection2.getContentLength();
            if (httpURLConnection2.getResponseCode() != 200) {
                com.mediav.ads.sdk.e.c.p("下载应用:301错误，ErrorCode=" + httpURLConnection2.getResponseCode());
                return false;
            }
            InputStream inputStream = httpURLConnection2.getInputStream();
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            byte[] bArr = new byte[1024];
            while (true) {
                int i = inputStream.read(bArr);
                if (i == -1) {
                    inputStream.close();
                    fileOutputStream.close();
                    httpURLConnection2.disconnect();
                    return true;
                }
                fileOutputStream.write(bArr, 0, i);
                this.bi = i + this.bi;
                onProgressUpdate(Integer.valueOf(Math.round((this.bi / this.bh) * 100.0f)));
            }
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("下载应用中:ERROR:" + e.getMessage());
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(Boolean bool) {
        super.onPostExecute(bool);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onProgressUpdate(Integer... numArr) {
        super.onProgressUpdate(numArr);
    }

    @Override // android.os.AsyncTask
    protected void onCancelled() {
        com.mediav.ads.sdk.e.c.o("获取数据:Cancelled");
        super.onCancelled();
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
    }
}
