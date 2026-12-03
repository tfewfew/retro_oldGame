package com.chartboost.sdk.special;

import com.chartboost.sdk.Chartboost;
import com.chartboost.sdk.Libraries.CBUtility;
import com.chartboost.sdk.Model.CBError;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class ChartboostData {
    public static void get(String location, Chartboost.CBAPIResponseCallback callback) {
        Chartboost cb = Chartboost.sharedChartboost();
        try {
            Method method = Chartboost.class.getDeclaredMethod("cacheInterstitialData", String.class, Chartboost.CBAPIResponseCallback.class);
            method.setAccessible(true);
            method.invoke(cb, location, callback);
        } catch (Exception ex) {
            CBUtility.throwProguardError(ex);
            if (callback != null) {
                callback.onFailure(CBError.CBImpressionError.INTERNAL);
            }
        }
    }

    public static void getBatch(String location, int amount, Chartboost.CBAPIResponseCallback callback) {
        Chartboost cb = Chartboost.sharedChartboost();
        try {
            Method method = Chartboost.class.getDeclaredMethod("cacheInterstitialDataBatch", String.class, Integer.TYPE, Chartboost.CBAPIResponseCallback.class);
            method.setAccessible(true);
            method.invoke(cb, location, Integer.valueOf(amount), callback);
        } catch (Exception ex) {
            CBUtility.throwProguardError(ex);
            if (callback != null) {
                callback.onFailure(CBError.CBImpressionError.INTERNAL);
            }
        }
    }

    public static void show(String ad_id, Chartboost.CBAPIResponseCallback callback) {
        Chartboost cb = Chartboost.sharedChartboost();
        try {
            Method method = Chartboost.class.getDeclaredMethod("showInterstitialData", String.class, Chartboost.CBAPIResponseCallback.class);
            method.setAccessible(true);
            method.invoke(cb, ad_id, callback);
        } catch (Exception ex) {
            CBUtility.throwProguardError(ex);
            if (callback != null) {
                callback.onFailure(CBError.CBImpressionError.INTERNAL);
            }
        }
    }
}
