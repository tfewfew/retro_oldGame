package com.chartboost.sdk.impl;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Chartboost;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Model.CBError;
import com.google.android.gms.drive.DriveFile;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;

/* JADX INFO: loaded from: classes.dex */
public final class ba {
    private static ba c;
    private a a;
    private com.chartboost.sdk.Model.a b;

    public interface a {
        void a(com.chartboost.sdk.Model.a aVar, boolean z, String str, CBError.CBClickError cBClickError);
    }

    public static ba a(a aVar) {
        if (c == null) {
            c = new ba(aVar);
        }
        return c;
    }

    private ba(a aVar) {
        this.a = aVar;
    }

    public void a(com.chartboost.sdk.Model.a aVar, final String str, final Activity activity) {
        this.b = aVar;
        try {
            String scheme = new URI(str).getScheme();
            if (scheme == null) {
                if (this.a != null) {
                    this.a.a(aVar, false, str, CBError.CBClickError.URI_INVALID);
                }
            } else if (!scheme.equals("http") && !scheme.equals("https")) {
                a(str, activity);
            } else {
                aw.a().execute(new Runnable() { // from class: com.chartboost.sdk.impl.ba.1
                    /* JADX WARN: Code duplicated, block: B:26:0x0062 A[PHI: r1 r2
  0x0062: PHI (r1v1 ??) = (r1v0 ??), (r1v0 ??), (r1v3 ??) binds: [B:3:0x000a, B:16:0x004b, B:10:0x0039] A[DONT_GENERATE, DONT_INLINE]
  0x0062: PHI (r2v0 ??) = (r2v5 ??), (r2v13 ??) binds: [B:16:0x004b, B:10:0x0039] A[DONT_GENERATE, DONT_INLINE]] */
                    /* JADX WARN: Multi-variable type inference failed */
                    /* JADX WARN: Type inference failed for: r0v14 */
                    /* JADX WARN: Type inference failed for: r0v2 */
                    /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.String] */
                    /* JADX WARN: Type inference failed for: r0v8 */
                    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.String] */
                    /* JADX WARN: Type inference failed for: r1v1 */
                    /* JADX WARN: Type inference failed for: r1v3 */
                    /* JADX WARN: Type inference failed for: r1v4 */
                    /* JADX WARN: Type inference failed for: r1v5 */
                    /* JADX WARN: Type inference failed for: r2v0 */
                    /* JADX WARN: Type inference failed for: r2v1 */
                    /* JADX WARN: Type inference failed for: r2v13, types: [java.lang.String] */
                    /* JADX WARN: Type inference failed for: r2v14 */
                    /* JADX WARN: Type inference failed for: r2v15 */
                    /* JADX WARN: Type inference failed for: r2v16 */
                    /* JADX WARN: Type inference failed for: r2v17 */
                    /* JADX WARN: Type inference failed for: r2v2, types: [java.net.HttpURLConnection] */
                    /* JADX WARN: Type inference failed for: r2v3 */
                    /* JADX WARN: Type inference failed for: r2v4 */
                    /* JADX WARN: Type inference failed for: r2v5, types: [java.net.HttpURLConnection] */
                    /* JADX WARN: Type inference failed for: r2v7 */
                    /* JADX WARN: Type inference failed for: r2v9 */
                    /* JADX WARN: Type inference failed for: r6v0, types: [com.chartboost.sdk.impl.ba$1] */
                    @Override // java.lang.Runnable
                    public void run() throws Throwable {
                        ?? headerField;
                        ?? r0;
                        ?? r2;
                        ?? r1 = str;
                        if (ax.a().c()) {
                            r2 = 0;
                            headerField = 0;
                            try {
                                try {
                                    CBPreferences cBPreferences = CBPreferences.getInstance();
                                    HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                                    try {
                                        httpURLConnection.setInstanceFollowRedirects(false);
                                        httpURLConnection.setConnectTimeout(cBPreferences.getTimeout());
                                        httpURLConnection.setReadTimeout(cBPreferences.getTimeout());
                                        headerField = httpURLConnection.getHeaderField("Location");
                                        r1 = r1;
                                        if (headerField != 0) {
                                            r1 = headerField;
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                            r0 = r1;
                                            r2 = headerField;
                                        } else {
                                            r0 = r1;
                                            r2 = headerField;
                                        }
                                    } catch (Exception e) {
                                        headerField = httpURLConnection;
                                        e = e;
                                        CBLogging.b("CBURLOpener", "Exception raised while opening a HTTP Conection", e);
                                        if (headerField != 0) {
                                            headerField.disconnect();
                                            r0 = r1;
                                            r2 = headerField;
                                        } else {
                                            r0 = r1;
                                            r2 = headerField;
                                        }
                                    } catch (Throwable th) {
                                        r2 = httpURLConnection;
                                        th = th;
                                        if (r2 != 0) {
                                            r2.disconnect();
                                        }
                                        throw th;
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                }
                            } catch (Exception e2) {
                                e = e2;
                            }
                        } else {
                            r0 = r1;
                            r2 = headerField;
                        }
                        a(r0);
                    }

                    public void a(final String str2) {
                        Runnable runnable = new Runnable() { // from class: com.chartboost.sdk.impl.ba.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                ba.this.a(str2, activity);
                            }
                        };
                        if (activity != null) {
                            activity.runOnUiThread(runnable);
                        } else {
                            new Handler().post(runnable);
                        }
                    }
                });
            }
        } catch (URISyntaxException e) {
            if (this.a != null) {
                this.a.a(aVar, false, str, CBError.CBClickError.URI_INVALID);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, Context context) {
        if (this.b.d != com.chartboost.sdk.Model.a.c.REWARDED_VIDEO) {
            this.b.c = com.chartboost.sdk.Model.a.b.NONE;
        }
        if (context == null) {
            context = Chartboost.sharedChartboost().getContext();
        }
        if (context == null) {
            if (this.a != null) {
                this.a.a(this.b, false, str, CBError.CBClickError.NO_HOST_ACTIVITY);
                return;
            }
            return;
        }
        try {
            Intent intent = new Intent("android.intent.action.VIEW");
            if (!(context instanceof Activity)) {
                intent.addFlags(DriveFile.MODE_READ_ONLY);
            }
            intent.setData(Uri.parse(str));
            context.startActivity(intent);
        } catch (Exception e) {
            if (str.startsWith("market://")) {
                try {
                    str = "http://market.android.com/" + str.substring(9);
                    Intent intent2 = new Intent("android.intent.action.VIEW");
                    if (!(context instanceof Activity)) {
                        intent2.addFlags(DriveFile.MODE_READ_ONLY);
                    }
                    intent2.setData(Uri.parse(str));
                    context.startActivity(intent2);
                } catch (Exception e2) {
                    CBLogging.b("CBURLOpener", "Exception raised openeing an inavld playstore URL", e2);
                    if (this.a != null) {
                        this.a.a(this.b, false, str, CBError.CBClickError.URI_UNRECOGNIZED);
                        return;
                    }
                    return;
                }
            } else if (this.a != null) {
                this.a.a(this.b, false, str, CBError.CBClickError.URI_UNRECOGNIZED);
            }
        }
        if (this.a != null) {
            this.a.a(this.b, true, str, null);
        }
    }
}
