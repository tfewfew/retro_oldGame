package com.softstar.swd3e;

import android.content.Context;
import android.util.Log;
import android.widget.Toast;
import com.chartboost.sdk.Chartboost;
import com.chartboost.sdk.ChartboostDelegate;
import com.chartboost.sdk.Model.CBError;

/* JADX INFO: loaded from: classes.dex */
public class LoggingChartboostDelegate implements ChartboostDelegate {
    private String TAG;
    private Context ctx;

    public LoggingChartboostDelegate(Context cx, String tag) {
        this.TAG = tag;
        this.ctx = cx;
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public boolean shouldRequestInterstitial(String location) {
        Log.i(this.TAG, "SHOULD REQUEST INSTERSTITIAL '" + location + "'?");
        return true;
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public boolean shouldDisplayInterstitial(String location) {
        Log.i(this.TAG, "SHOULD DISPLAY INTERSTITIAL '" + location + "'?");
        return true;
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didCacheInterstitial(String location) {
        Log.i(this.TAG, "INTERSTITIAL '" + location + "' CACHED");
        Toast.makeText(this.ctx, "Interstitial '" + location + "' Cached", 0).show();
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didFailToLoadInterstitial(String location, CBError.CBImpressionError error) {
        Log.i(this.TAG, "INTERSTITIAL '" + location + "' REQUEST FAILED - " + error.name());
        Toast.makeText(this.ctx, "Interstitial '" + location + "' Load Failed", 0).show();
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didDismissInterstitial(String location) {
        Log.i(this.TAG, "INTERSTITIAL '" + location + "' DISMISSED");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didCloseInterstitial(String location) {
        Log.i(this.TAG, "INSTERSTITIAL '" + location + "' CLOSED");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didClickInterstitial(String location) {
        Log.i(this.TAG, "DID CLICK INTERSTITIAL '" + location + "'");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didShowInterstitial(String location) {
        Log.i(this.TAG, "INTERSTITIAL '" + location + "' SHOWED");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public boolean shouldDisplayLoadingViewForMoreApps() {
        return true;
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public boolean shouldRequestMoreApps() {
        Log.i(this.TAG, "SHOULD REQUEST MORE APPS?");
        return true;
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public boolean shouldDisplayMoreApps() {
        Log.i(this.TAG, "SHOULD DISPLAY MORE APPS?");
        return true;
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didFailToLoadMoreApps(CBError.CBImpressionError error) {
        Log.i(this.TAG, "MORE APPS REQUEST FAILED - " + error.name());
        Toast.makeText(this.ctx, "More Apps Load Failed", 0).show();
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didCacheMoreApps() {
        Log.i(this.TAG, "MORE APPS CACHED");
        Toast.makeText(this.ctx, "More Apps Cached", 0).show();
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didDismissMoreApps() {
        Log.i(this.TAG, "MORE APPS DISMISSED");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didCloseMoreApps() {
        Log.i(this.TAG, "MORE APPS CLOSED");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didClickMoreApps() {
        Log.i(this.TAG, "MORE APPS CLICKED");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didShowMoreApps() {
        Log.i(this.TAG, "MORE APPS SHOWED");
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public boolean shouldRequestInterstitialsInFirstSession() {
        return true;
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public void didFailToRecordClick(String uri, CBError.CBClickError error) {
        String str = this.TAG;
        StringBuilder sb = new StringBuilder("FAILED TO RECORD CLICK ");
        if (uri == null) {
            uri = "null";
        }
        Log.i(str, sb.append(uri).append(", error: ").append(error.name()).toString());
    }

    @Override // com.chartboost.sdk.ChartboostDelegate
    public boolean shouldPauseClickForConfirmation(Chartboost.CBAgeGateConfirmation callback) {
        return false;
    }
}
