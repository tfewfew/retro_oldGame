package com.mediav.ads.sdk.adcore;

import android.app.Activity;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import com.mediav.ads.sdk.model.h;
import com.mediav.ads.sdk.model.k;

/* JADX INFO: loaded from: classes.dex */
public class MediavSimpleAds {
    public static MediavAdView initSimpleBanner(ViewGroup viewGroup, Activity activity, String str, Boolean bool) {
        MediavAdView mediavAdView = new MediavAdView(activity, str, AD_TYPE.BANNER, bool, activity.getApplicationContext());
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        if (viewGroup != null) {
            viewGroup.addView(mediavAdView, layoutParams);
            h.C().a(activity, mediavAdView);
        }
        return mediavAdView;
    }

    public static MediavAdView initSimpleInterstitial(Activity activity, String str, Boolean bool) {
        MediavAdView mediavAdViewA = h.C().a(activity);
        com.mediav.ads.sdk.e.f.d(activity.getApplicationContext());
        if (mediavAdViewA == null) {
            RelativeLayout relativeLayout = new RelativeLayout(activity);
            ViewGroup.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            int[] iArrAo = com.mediav.ads.sdk.e.f.ao();
            int i = (int) (((double) iArrAo[0]) * 0.75d);
            int i2 = (int) (((double) iArrAo[1]) * 0.75d);
            mediavAdViewA = new MediavAdView(activity, str, AD_TYPE.INTERSTITIAL, bool, activity.getApplicationContext());
            RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(i, i2);
            layoutParams2.addRule(13);
            relativeLayout.addView(mediavAdViewA, layoutParams2);
            if (activity != null) {
                activity.addContentView(relativeLayout, layoutParams);
                h.C().b(activity, mediavAdViewA);
            }
        } else {
            mediavAdViewA.showAds();
        }
        return mediavAdViewA;
    }

    public static MediavAdView reloadInterstitial(Activity activity) {
        MediavAdView mediavAdViewA = h.C().a(activity);
        if (mediavAdViewA != null) {
            mediavAdViewA.forceRefresh();
        }
        return mediavAdViewA;
    }

    public static void unregisterMediavReceiver(Activity activity) {
        try {
            activity.getApplicationContext().unregisterReceiver(k.J().D());
        } catch (Exception e) {
        }
    }
}
