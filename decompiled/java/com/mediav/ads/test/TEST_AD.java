package com.mediav.ads.test;

import android.app.Activity;
import android.os.Bundle;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import com.mediav.ads.sdk.adcore.MediavSimpleAds;

/* JADX INFO: loaded from: classes.dex */
public class TEST_AD extends Activity {
    private void a(ViewGroup viewGroup) {
        MediavSimpleAds.initSimpleBanner(viewGroup, this, "Pk5vPms1iR", false);
    }

    private void az() {
        MediavSimpleAds.initSimpleInterstitial(this, "Pk5vPms1iR", false);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        linearLayout.setOrientation(1);
        setContentView(linearLayout);
        setTitle("1号测试页");
        Button button = new Button(this);
        button.setText("去往2号测试页");
        button.setOnClickListener(new a(this));
        linearLayout.addView(button, new LinearLayout.LayoutParams(-1, -2));
        RelativeLayout relativeLayout = new RelativeLayout(this);
        linearLayout.addView(relativeLayout, new ViewGroup.LayoutParams(-1, -2));
        MediavSimpleAds.initSimpleBanner(relativeLayout, this, "Pk5vPms1iR", false);
        MediavSimpleAds.initSimpleInterstitial(this, "Pk5vPms1iR", false);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // android.app.Activity
    protected void onStop() {
        super.onStop();
    }
}
