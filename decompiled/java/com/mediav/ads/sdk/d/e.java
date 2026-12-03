package com.mediav.ads.sdk.d;

import android.os.AsyncTask;

/* JADX INFO: loaded from: classes.dex */
public abstract class e extends AsyncTask {
    private static Boolean P() {
        return false;
    }

    private void a(Boolean bool) {
        super.onPostExecute(bool);
    }

    private void a(Integer... numArr) {
        super.onProgressUpdate(numArr);
    }

    @Override // android.os.AsyncTask
    protected /* synthetic */ Object doInBackground(Object... objArr) {
        return false;
    }

    @Override // android.os.AsyncTask
    protected void onCancelled() {
        com.mediav.ads.sdk.e.c.o("获取数据:Cancelled");
        super.onCancelled();
    }

    @Override // android.os.AsyncTask
    protected /* bridge */ /* synthetic */ void onPostExecute(Object obj) {
        super.onPostExecute((Boolean) obj);
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
    }

    @Override // android.os.AsyncTask
    protected /* bridge */ /* synthetic */ void onProgressUpdate(Object... objArr) {
        super.onProgressUpdate((Integer[]) objArr);
    }
}
