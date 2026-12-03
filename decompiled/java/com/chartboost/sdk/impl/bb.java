package com.chartboost.sdk.impl;

import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.widget.ImageView;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBUtility;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpGet;

/* JADX INFO: loaded from: classes.dex */
public final class bb {
    private static volatile bb c = null;
    private static Handler d = new Handler();
    private com.chartboost.sdk.Libraries.g a = new com.chartboost.sdk.Libraries.g("CBImagesDirectory", true);
    private Map<String, com.chartboost.sdk.Libraries.i.a> b = new HashMap();

    public interface b {
        void a(com.chartboost.sdk.Libraries.i.a aVar, Bundle bundle);
    }

    public static bb a() {
        if (c == null) {
            synchronized (bb.class) {
                if (c == null) {
                    c = new bb();
                }
            }
        }
        return c;
    }

    private bb() {
    }

    public void b() {
        this.a.b();
        this.b.clear();
    }

    public void a(String str, String str2, b bVar, ImageView imageView, Bundle bundle) {
        com.chartboost.sdk.Libraries.i.a aVarA = a(str2);
        if (aVarA != null) {
            if (imageView != null) {
                imageView.setImageBitmap(aVarA.a());
            }
            if (bVar != null) {
                bVar.a(aVarA, bundle);
                return;
            }
            return;
        }
        aw.a().execute(new a(imageView, bVar, str2, bundle, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public com.chartboost.sdk.Libraries.i.a a(String str) {
        if (b(str)) {
            if (this.b.containsKey(str)) {
                return this.b.get(str);
            }
            com.chartboost.sdk.Libraries.i.a aVar = new com.chartboost.sdk.Libraries.i.a(str, this.a.c(String.format("%s%s", str, ".png")), this.a);
            this.b.put(str, aVar);
            return aVar;
        }
        if (this.b.containsKey(str)) {
            this.b.remove(str);
        }
        return null;
    }

    private class a implements Runnable {
        private String b;
        private final WeakReference<ImageView> c;
        private b d;
        private String e;
        private Bundle f;

        public a(ImageView imageView, b bVar, String str, Bundle bundle, String str2) {
            this.c = new WeakReference<>(imageView);
            c cVar = new c(this);
            if (imageView != null) {
                imageView.setImageDrawable(cVar);
            }
            this.e = str;
            this.d = bVar;
            this.f = bundle;
            this.b = str2;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public void run() {
            HttpResponse httpResponseExecute;
            HttpResponse httpResponse = null;
            Object[] objArr = 0;
            if (bb.this.b(this.e)) {
                a();
                return;
            }
            HttpClient httpClientB = aw.b();
            HttpGet httpGet = new HttpGet(this.b);
            CBLogging.a("CBWebImageCache", "downloading image to cache... " + this.b);
            try {
                httpResponseExecute = httpClientB.execute(httpGet);
                try {
                    int statusCode = httpResponseExecute.getStatusLine().getStatusCode();
                    if (statusCode != 200) {
                        CBLogging.d("CBWebImageCache:ImageDownloader", "Error " + statusCode + " while retrieving bitmap from " + this.b);
                        CBUtility.a(httpResponseExecute);
                        a();
                        return;
                    }
                    HttpEntity entity = httpResponseExecute.getEntity();
                    if (entity != null) {
                        try {
                            InputStream content = entity.getContent();
                            byte[] bArrB = fa.b(content);
                            if (com.chartboost.sdk.Libraries.b.b(com.chartboost.sdk.Libraries.b.a(bArrB)).equals(this.e)) {
                                bb.this.a.a(String.format("%s%s", this.e, ".png"), bArrB);
                                bb.this.a(this.e);
                                if (content != null) {
                                    content.close();
                                } else {
                                    CBUtility.a(entity);
                                }
                            } else {
                                CBLogging.d("CBWebImageCache:ImageDownloader", "Error: checksum did not match while downloading from " + this.b);
                                a();
                                if (content != null) {
                                    content.close();
                                    return;
                                } else {
                                    CBUtility.a(entity);
                                    return;
                                }
                            }
                        } catch (Throwable th) {
                            if (0 != 0) {
                                (objArr == true ? 1 : 0).close();
                            } else {
                                CBUtility.a(entity);
                            }
                            throw th;
                        }
                    }
                    a();
                } catch (IOException e) {
                    e = e;
                    httpResponse = httpResponseExecute;
                    httpGet.abort();
                    CBUtility.a(httpResponse);
                    CBLogging.d("CBWebImageCache", "I/O error while retrieving bitmap from " + this.b, e);
                } catch (IllegalStateException e2) {
                    e = e2;
                    httpGet.abort();
                    CBUtility.a(httpResponseExecute);
                    CBLogging.d("CBWebImageCache", "Incorrect URL: " + this.b, e);
                } catch (Throwable th2) {
                    th = th2;
                    httpGet.abort();
                    CBUtility.a(httpResponseExecute);
                    CBLogging.d("CBWebImageCache", "Error while retrieving bitmap from " + this.b, th);
                }
            } catch (IOException e3) {
                e = e3;
            } catch (IllegalStateException e4) {
                e = e4;
                httpResponseExecute = null;
            } catch (Throwable th3) {
                th = th3;
                httpResponseExecute = null;
            }
        }

        public void a() {
            final com.chartboost.sdk.Libraries.i.a aVarB = b();
            if (aVarB != null && this.c != null && this.c.get() != null && this == bb.b(this.c.get())) {
                aVarB.b();
            }
            bb.d.post(new Runnable() { // from class: com.chartboost.sdk.impl.bb.a.1
                @Override // java.lang.Runnable
                public void run() {
                    if (a.this.c != null) {
                        ImageView imageView = (ImageView) a.this.c.get();
                        a aVarB2 = bb.b(imageView);
                        if (aVarB != null && a.this == aVarB2) {
                            imageView.setImageBitmap(aVarB.a());
                        }
                    }
                    if (a.this.d != null) {
                        a.this.d.a(aVarB, a.this.f);
                    }
                }
            });
        }

        private com.chartboost.sdk.Libraries.i.a b() {
            return (com.chartboost.sdk.Libraries.i.a) bb.this.b.get(this.e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static a b(ImageView imageView) {
        if (imageView != null) {
            Drawable drawable = imageView.getDrawable();
            if (drawable instanceof c) {
                return ((c) drawable).a();
            }
        }
        return null;
    }

    static class c extends BitmapDrawable {
        private final WeakReference<a> a;

        public c(a aVar) {
            this.a = new WeakReference<>(aVar);
        }

        public a a() {
            return this.a.get();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean b(String str) {
        return this.a.b(String.format("%s%s", str, ".png"));
    }
}
