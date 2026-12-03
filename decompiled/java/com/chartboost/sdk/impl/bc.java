package com.chartboost.sdk.impl;

import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.NaCl;
import com.chartboost.sdk.Model.CBError;
import com.swd3emozillaonline.providers.downloads.Constants;
import com.swd3emozillaonline.providers.downloads.Downloads;
import org.apache.http.entity.ByteArrayEntity;

/* JADX INFO: loaded from: classes.dex */
public class bc extends av {
    private static final String v = bc.class.getSimpleName();
    private static byte[] y = null;
    private com.chartboost.sdk.Libraries.e.a A;
    private byte[] w;
    private com.chartboost.sdk.Libraries.j x;
    private boolean z;

    public bc(String str, String str2, String str3) {
        super(str, str2, str3);
        this.z = false;
        this.A = null;
        this.w = NaCl.randombytes(24);
        this.x = NaCl.keypair();
        this.j = true;
    }

    public byte[] k() {
        return this.w;
    }

    public com.chartboost.sdk.Libraries.e.a c(boolean z) {
        if (this.A != null) {
            return this.A;
        }
        if (this.A != null || z) {
            return null;
        }
        return com.chartboost.sdk.Libraries.e.a(com.chartboost.sdk.Libraries.e.a("body", new String(NaCl.encrypt(g().toString().getBytes(), k(), l(), m().b))), com.chartboost.sdk.Libraries.e.a("nonce", com.chartboost.sdk.Libraries.b.b(k())), com.chartboost.sdk.Libraries.e.a("publicKey", com.chartboost.sdk.Libraries.b.b(m().a)));
    }

    public static bc b(com.chartboost.sdk.Libraries.e.a aVar) {
        try {
            bc bcVar = new bc(aVar.e("path"), aVar.e("endpoint"), aVar.e("identifier"));
            bcVar.g = aVar.e(Constants.RETRY_AFTER_X_REDIRECT_COUNT);
            bcVar.d = aVar.a("query").f();
            bcVar.c = aVar.a("body");
            bcVar.e = aVar.a(Downloads.RequestHeaders.URI_SEGMENT).f();
            bcVar.l = aVar.i("ensureDelivery");
            bcVar.b = aVar.e("eventType");
            bcVar.o = aVar.e("endPoint");
            bcVar.a = aVar.e("path");
            bcVar.p = aVar.e("identifier");
            bcVar.f = aVar.a(Downloads.COLUMN_APP_DATA);
            bcVar.A = aVar.a("preEncrypt");
            bcVar.j = aVar.i("isEncryptedCBRequest");
            bcVar.r = aVar.f("retryCount");
            return bcVar;
        } catch (Exception e) {
            CBLogging.d(v, "Unable to deserialize failed request", e);
            return null;
        }
    }

    @Override // com.chartboost.sdk.impl.av
    public com.chartboost.sdk.Libraries.e.a a() {
        com.chartboost.sdk.Libraries.e.a aVarA = super.a();
        aVarA.a("preEncrypt", this.A);
        aVarA.a("isEncryptedCBRequest", Boolean.valueOf(this.j));
        return aVarA;
    }

    public static byte[] l() {
        if (y == null) {
            y = NaCl.a();
        }
        return y;
    }

    protected com.chartboost.sdk.Libraries.j m() {
        return this.x;
    }

    @Override // com.chartboost.sdk.impl.ay
    protected void b() {
        super.b();
        this.e.put("Content-Type", "application/x-chartboost-encrypted");
        this.e.put("Accept", "application/x-chartboost-encrypted");
        com.chartboost.sdk.Libraries.e.a aVarC = c(this.z);
        try {
            this.f = new ByteArrayEntity(aVarC.e("body").getBytes());
            this.e.put("X-Chartboost-Crypto-Nonce", aVarC.e("nonce"));
            this.e.put("X-Chartboost-Crypto-Public-Key", aVarC.e("publicKey"));
        } catch (Exception e) {
            new CBError(CBError.a.MISCELLANEOUS, "failed to decrypt request data").a(false);
        }
    }
}
