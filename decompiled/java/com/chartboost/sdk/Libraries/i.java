package com.chartboost.sdk.Libraries;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.os.Handler;
import com.chartboost.sdk.impl.bb;
import com.google.android.gms.plus.PlusShare;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class i implements com.chartboost.sdk.d.b {
    private static Handler a = new Handler();
    private a b;
    private com.chartboost.sdk.d c;
    private float d = 1.0f;
    private bb.b e = new bb.b() { // from class: com.chartboost.sdk.Libraries.i.1
        @Override // com.chartboost.sdk.impl.bb.b
        public void a(a aVar, Bundle bundle) {
            i.this.b = aVar;
            i.this.c.a(i.this);
        }
    };

    public static class a {
        private String b;
        private File c;
        private g e;
        private int f = -1;
        private int g = -1;
        private Bitmap d = null;
        private int a = 1;

        public a(String str, File file, g gVar) {
            this.c = file;
            this.b = str;
            this.e = gVar;
        }

        public Bitmap a() {
            if (this.d == null) {
                b();
            }
            return this.d;
        }

        public void b() {
            if (this.d == null) {
                CBLogging.a("MemoryBitmap", "Loading image '" + this.b + "' from cache");
                byte[] bArrB = this.e.b(this.c);
                if (bArrB == null) {
                    CBLogging.b("MemoryBitmap", "decode() - bitmap not found");
                    return;
                }
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inJustDecodeBounds = true;
                BitmapFactory.decodeByteArray(bArrB, 0, bArrB.length, options);
                BitmapFactory.Options options2 = new BitmapFactory.Options();
                options2.inJustDecodeBounds = false;
                options2.inDither = false;
                options2.inPurgeable = true;
                options2.inInputShareable = true;
                options2.inTempStorage = new byte[32768];
                options2.inSampleSize = 1;
                while (options2.inSampleSize < 32) {
                    try {
                        this.d = BitmapFactory.decodeByteArray(bArrB, 0, bArrB.length, options2);
                        break;
                    } catch (Exception e) {
                        CBLogging.b("MemoryBitmap", "Exception raised decoding bitmap", e);
                    } catch (OutOfMemoryError e2) {
                        CBLogging.b("MemoryBitmap", "OutOfMemoryError suppressed - trying larger sample size", e2);
                        options2.inSampleSize *= 2;
                    }
                }
                this.a = options2.inSampleSize;
            }
        }

        public void c() {
            try {
                if (this.d != null && !this.d.isRecycled()) {
                    this.d.recycle();
                }
            } catch (Exception e) {
            }
            this.d = null;
        }

        public int d() {
            if (this.d != null) {
                return this.d.getWidth();
            }
            if (this.f >= 0) {
                return this.f;
            }
            f();
            return this.f;
        }

        public int e() {
            if (this.d != null) {
                return this.d.getHeight();
            }
            if (this.g >= 0) {
                return this.g;
            }
            f();
            return this.g;
        }

        private void f() {
            try {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inJustDecodeBounds = true;
                BitmapFactory.decodeFile(this.c.getAbsolutePath(), options);
                this.f = options.outWidth;
                this.g = options.outHeight;
            } catch (Exception e) {
                CBLogging.b("MemoryBitmap", "Error decoding file size", e);
            }
        }
    }

    public i(com.chartboost.sdk.d dVar) {
        this.c = dVar;
    }

    public int b() {
        return this.b.d() * this.b.a;
    }

    public int c() {
        return this.b.e() * this.b.a;
    }

    public void a(String str) {
        a(this.c.g(), str, new Bundle());
    }

    public void a(e.a aVar, String str, final Bundle bundle) {
        e.a aVarA = aVar.a(str);
        if (!aVarA.b()) {
            this.c.b(this);
            final String strE = aVarA.e(PlusShare.KEY_CALL_TO_ACTION_URL);
            final String strE2 = aVarA.e("checksum");
            this.d = aVarA.a("scale").a(1.0f);
            a.post(new Runnable() { // from class: com.chartboost.sdk.Libraries.i.2
                @Override // java.lang.Runnable
                public void run() {
                    bb.a().a(strE, strE2, i.this.e, null, bundle == null ? new Bundle() : bundle);
                }
            });
        }
    }

    @Override // com.chartboost.sdk.d.b
    public boolean a() {
        return e();
    }

    public void d() {
        if (this.b != null) {
            this.b.c();
        }
    }

    public boolean e() {
        return this.b != null;
    }

    public Bitmap f() {
        if (this.b != null) {
            return this.b.a();
        }
        return null;
    }

    public float g() {
        return this.d;
    }
}
