package com.chartboost.sdk.impl;

import com.chartboost.sdk.Libraries.CBLogging;
import com.swd3emozillaonline.providers.downloads.Constants;
import com.swd3emozillaonline.providers.downloads.Downloads;

/* JADX INFO: loaded from: classes.dex */
public class av extends ay {
    public av(String str, String str2, String str3) {
        super(str, str2, str3);
    }

    public static av a(com.chartboost.sdk.Libraries.e.a aVar) {
        try {
            av avVar = new av(aVar.e("path"), aVar.e("endPoint"), aVar.e("identifier"));
            avVar.g = aVar.e(Constants.RETRY_AFTER_X_REDIRECT_COUNT);
            avVar.d = aVar.a("query").f();
            avVar.c = aVar.a("body");
            avVar.e = aVar.a(Downloads.RequestHeaders.URI_SEGMENT).f();
            avVar.l = aVar.i("ensureDelivery");
            avVar.b = aVar.e("eventType");
            avVar.o = aVar.e("endPoint");
            avVar.p = aVar.e("identifier");
            avVar.a = aVar.e("path");
            avVar.f = aVar.a(Downloads.COLUMN_APP_DATA);
            avVar.j = aVar.i("isEncryptedCBRequest");
            avVar.r = aVar.f("retryCount");
            return avVar;
        } catch (Exception e) {
            CBLogging.d("CBAPIRequest", "Unable to deserialize failed request", e);
            return null;
        }
    }

    public com.chartboost.sdk.Libraries.e.a a() {
        return com.chartboost.sdk.Libraries.e.a(com.chartboost.sdk.Libraries.e.a("path", this.a), com.chartboost.sdk.Libraries.e.a(Constants.RETRY_AFTER_X_REDIRECT_COUNT, this.g), com.chartboost.sdk.Libraries.e.a("query", com.chartboost.sdk.Libraries.e.a(this.d)), com.chartboost.sdk.Libraries.e.a("body", this.c), com.chartboost.sdk.Libraries.e.a("eventType", this.b), com.chartboost.sdk.Libraries.e.a("endPoint", this.o), com.chartboost.sdk.Libraries.e.a("identifier", this.p), com.chartboost.sdk.Libraries.e.a(Downloads.RequestHeaders.URI_SEGMENT, com.chartboost.sdk.Libraries.e.a(this.e)), com.chartboost.sdk.Libraries.e.a("ensureDelivery", Boolean.valueOf(this.l)), com.chartboost.sdk.Libraries.e.a(Downloads.COLUMN_APP_DATA, this.f), com.chartboost.sdk.Libraries.e.a("retryCount", Integer.valueOf(this.r)), com.chartboost.sdk.Libraries.e.a("isEncryptedCBRequest", Boolean.valueOf(this.j)));
    }
}
