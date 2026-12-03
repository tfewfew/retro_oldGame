package com.chartboost.sdk;

import android.content.SharedPreferences;
import android.text.TextUtils;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBOrientation;
import com.chartboost.sdk.Libraries.CBUtility;
import com.chartboost.sdk.Libraries.f;
import com.chartboost.sdk.Model.CBError;
import com.chartboost.sdk.impl.av;
import com.chartboost.sdk.impl.ay;
import com.chartboost.sdk.impl.i;
import com.chartboost.sdk.impl.k;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class CBPreferences {
    private static volatile CBPreferences p = null;
    private String a;
    private String b;
    private String c;
    private ChartboostDelegate d;
    private CBOrientation g;
    private boolean h;
    private Chartboost l;
    private int e = 30000;
    private boolean f = false;
    private boolean i = false;
    private boolean j = false;
    private String k = null;
    private String m = null;
    private SharedPreferences n = null;
    private boolean o = false;

    private CBPreferences() {
        this.l = null;
        this.l = Chartboost.sharedChartboost();
    }

    private SharedPreferences a() {
        if (this.n == null) {
            this.n = CBUtility.a();
        }
        return this.n;
    }

    public static CBPreferences getInstance() {
        Chartboost.sharedChartboost();
        if (p == null) {
            p = new CBPreferences();
        }
        return p;
    }

    public int getTimeout() {
        return this.e;
    }

    public void setTimeout(int timeout) {
        this.e = timeout;
    }

    public void setUserAgentSuffix(String framework) {
        this.k = framework;
    }

    public String getUserAgentSuffix() {
        return this.k == null ? "" : this.k;
    }

    public String getAppID() {
        this.a = a().getString("appId", this.a);
        return this.a;
    }

    public void setAppID(String appId) {
        this.a = appId;
        a().edit().putString("appId", appId).commit();
    }

    public String getAppSignature() {
        this.b = a().getString("appSignature", this.b);
        return this.b;
    }

    public void setAppSignature(String appSignature) {
        this.b = appSignature;
        a().edit().putString("appSignature", appSignature).commit();
    }

    public String getAppPublicKey() {
        this.c = a().getString("appPublicKey", this.c);
        return this.c;
    }

    public void setAppPublicKey(String appPublicKey) {
        this.c = appPublicKey;
        a().edit().putString("appPublicKey", appPublicKey).commit();
    }

    public ChartboostDelegate getDelegate() {
        return this.d;
    }

    public void setDelegate(ChartboostDelegate delegate) {
        this.d = delegate;
    }

    public boolean getImpressionsUseActivities() {
        return this.f;
    }

    public void setImpressionsUseActivities(boolean impressionsUseActivities) {
        this.f = impressionsUseActivities;
    }

    public boolean getIgnoreErrors() {
        return this.i;
    }

    public void setIgnoreErrors(boolean ignoreErrors) {
        this.i = ignoreErrors;
    }

    public boolean getAnimationsOff() {
        return this.j;
    }

    public void setAnimationsOff(boolean animationsOff) {
        this.j = animationsOff;
    }

    public void setOrientation(CBOrientation _orientation) {
        if (!this.o && this.l.getContext() != null && this.l.getContext().getApplicationInfo().targetSdkVersion >= 14) {
            this.o = true;
            CBLogging.a("The CBPreferences.setOrientation method is not supported when you set your app's targetSdkVersion to 14 or higher in your Android Manifest.");
        }
        this.h = _orientation != CBOrientation.UNSPECIFIED;
        this.g = _orientation;
    }

    public CBOrientation getOrientation() {
        if (this.l.getContext() == null) {
            throw new IllegalStateException("The context must be set through the Chartboost method onCreate() before calling getOrientation().");
        }
        return (!this.h || this.g == CBOrientation.UNSPECIFIED) ? CBUtility.c(this.l.getContext()) : this.g;
    }

    public CBOrientation.Difference getForcedOrientationDifference() {
        if (!this.h) {
            return CBOrientation.Difference.ANGLE_0;
        }
        CBOrientation cBOrientationC = CBUtility.c(this.l.getContext());
        CBOrientation orientation = getOrientation();
        if (orientation == CBOrientation.UNSPECIFIED || orientation == cBOrientationC) {
            return CBOrientation.Difference.ANGLE_0;
        }
        if (orientation == cBOrientationC.rotate90()) {
            return CBOrientation.Difference.ANGLE_90;
        }
        if (orientation == cBOrientationC.rotate180()) {
            return CBOrientation.Difference.ANGLE_180;
        }
        return CBOrientation.Difference.ANGLE_270;
    }

    public JSONObject getTrackingLevels() {
        String string = a().getString("trackingLevels", "");
        try {
            if (!TextUtils.isEmpty(string)) {
                return new JSONObject(string);
            }
        } catch (JSONException e) {
            CBLogging.b("preferences", "error creating json", e);
        }
        return null;
    }

    public void setTrackingLevels(JSONObject trackingLevels) {
        a().edit().putString("trackingLevels", trackingLevels.toString()).commit();
    }

    public void setLoggingLevel(CBLogging.Level lvl) {
        CBLogging.a = lvl;
    }

    public CBLogging.Level getLoggingLevel() {
        return CBLogging.a;
    }

    public String getCustomID() {
        return this.m;
    }

    public void setCustomID(String customID) {
        this.m = customID;
    }

    protected void a(com.chartboost.sdk.Libraries.e.a aVar) {
        Map<String, Object> mapF;
        if (aVar != null && (mapF = aVar.f()) != null) {
            SharedPreferences.Editor editorEdit = a().edit();
            for (String str : mapF.keySet()) {
                Object obj = mapF.get(str);
                if (obj instanceof String) {
                    editorEdit.putString(str, (String) obj);
                } else if (obj instanceof Integer) {
                    editorEdit.putInt(str, ((Integer) obj).intValue());
                } else if (obj instanceof Float) {
                    editorEdit.putFloat(str, ((Float) obj).floatValue());
                } else if (obj instanceof Long) {
                    editorEdit.putLong(str, ((Long) obj).longValue());
                } else if (obj instanceof Boolean) {
                    editorEdit.putBoolean(str, ((Boolean) obj).booleanValue());
                } else if (obj != null) {
                    editorEdit.putString(str, obj.toString());
                }
            }
            editorEdit.commit();
        }
    }

    protected void a(final Chartboost.a aVar) {
        av avVar = new av("/api/config", null, "main");
        avVar.a(false);
        avVar.b(false);
        avVar.a(k.a.HIGH);
        avVar.a(f.a(f.a("status", com.chartboost.sdk.Libraries.a.a)));
        avVar.a(new ay.c() { // from class: com.chartboost.sdk.CBPreferences.1
            @Override // com.chartboost.sdk.impl.ay.c
            public void a(com.chartboost.sdk.Libraries.e.a aVar2, ay ayVar, i iVar) {
                if (aVar2 != null) {
                    CBPreferences.this.a(aVar2.a("response"));
                }
                if (aVar != null) {
                    aVar.a();
                }
            }

            @Override // com.chartboost.sdk.impl.ay.c
            public void a(ay ayVar, CBError cBError, i iVar) {
                if (aVar != null) {
                    aVar.a();
                }
            }
        });
    }
}
