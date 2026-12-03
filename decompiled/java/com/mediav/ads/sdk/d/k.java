package com.mediav.ads.sdk.d;

import android.content.Intent;
import android.content.pm.PackageInfo;
import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
final class k extends d {
    private /* synthetic */ j bw;

    k(j jVar) {
        this.bw = jVar;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mediav.ads.sdk.d.d
    /* JADX INFO: renamed from: a */
    public final void onPostExecute(Boolean bool) {
        if (bool.booleanValue()) {
            j.a(this.bw, 100);
            this.bw.bq.cancel(this.bw.bv);
            PackageInfo packageArchiveInfo = this.bw.j.getPackageManager().getPackageArchiveInfo(this.bw.bt.getPath(), 1);
            if (packageArchiveInfo != null) {
                Intent intent = new Intent("android.intent.action.VIEW");
                intent.setDataAndType(Uri.fromFile(this.bw.bt), "application/vnd.android.package-archive");
                this.bw.j.startActivity(intent);
                com.mediav.ads.sdk.f.b bVar = new com.mediav.ads.sdk.f.b();
                this.bw.k.cz = packageArchiveInfo.packageName;
                bVar.k = this.bw.k;
                bVar.packageName = packageArchiveInfo.packageName;
                bVar.cE = System.currentTimeMillis();
                com.mediav.ads.sdk.model.k.J().G();
                com.mediav.ads.sdk.model.k.J().D().a(bVar);
                com.mediav.ads.sdk.model.k.J().E().a(this.bw.k, com.mediav.ads.sdk.c.f.DOWNLOAD_APP);
                com.mediav.ads.sdk.e.c.o("下载应用:跳转安装");
            }
        } else {
            this.bw.bq.cancel(this.bw.bv);
            com.mediav.ads.sdk.e.c.o("下载应用:失败");
        }
        this.bw.bp.bo = false;
        super.onPostExecute(bool);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mediav.ads.sdk.d.d
    /* JADX INFO: renamed from: a */
    public final void onProgressUpdate(Integer... numArr) {
        j jVar = this.bw;
        jVar.bs = Integer.valueOf(jVar.bs.intValue() + 1);
        if (this.bw.bs.intValue() % 400 == 0) {
            j.a(this.bw, numArr[0].intValue());
        }
        super.onProgressUpdate(numArr);
    }

    @Override // com.mediav.ads.sdk.d.d, android.os.AsyncTask
    protected final void onCancelled() {
        super.onCancelled();
    }

    @Override // com.mediav.ads.sdk.d.d, android.os.AsyncTask
    protected final void onPreExecute() {
        this.bw.bp.bo = true;
        super.onPreExecute();
    }
}
