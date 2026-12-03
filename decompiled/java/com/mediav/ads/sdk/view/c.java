package com.mediav.ads.sdk.view;

import android.content.Intent;
import android.widget.FrameLayout;
import com.mediav.ads.sdk.act.MVLandingPage;

/* JADX INFO: loaded from: classes.dex */
final class c implements com.mediav.ads.sdk.b.b {
    private /* synthetic */ b cd;

    c(b bVar) {
        this.cd = bVar;
    }

    @Override // com.mediav.ads.sdk.b.b
    public final Boolean d(String str) {
        Intent intent = new Intent(this.cd.j, (Class<?>) MVLandingPage.class);
        intent.putExtra("click", str);
        intent.putExtra("hash", this.cd.s);
        this.cd.j.startActivity(intent);
        if (this.cd.bk != null) {
            this.cd.bk.onAdviewIntoLandpage(this.cd.h);
        }
        return true;
    }

    @Override // com.mediav.ads.sdk.b.b
    public final Boolean e(String str) {
        if (this.cd.bj == null) {
            this.cd.bj = new com.mediav.ads.sdk.d.j();
        }
        if (this.cd.bj.U().booleanValue()) {
            com.mediav.ads.sdk.e.c.o("下载应用:已经在下载");
        } else {
            com.mediav.ads.sdk.f.a aVar = new com.mediav.ads.sdk.f.a();
            aVar.cx = str;
            this.cd.bj.a(aVar, this.cd.j);
        }
        return true;
    }

    @Override // com.mediav.ads.sdk.b.b
    public final Boolean y() {
        try {
            FrameLayout frameLayout = (FrameLayout) this.cd.n.getParent();
            frameLayout.removeAllViews();
            frameLayout.setVisibility(8);
            return null;
        } catch (Exception e) {
            com.mediav.ads.sdk.e.c.p("MRAID:关闭广告失败");
            return null;
        }
    }
}
