package com.retrooldgame.engines.androidruntimes;

import android.app.Application;
import android.app.Activity;
import android.os.Bundle;
import android.view.Window;

public final class EngineApplication extends Application {
    static EngineApplication instance;

    @Override
    public void onCreate() {
        super.onCreate();
        instance = this;
        GameProcessExit.register(this);
        registerActivityLifecycleCallbacks(new ActivityLifecycleCallbacks() {
            @Override
            public void onActivityCreated(Activity activity, Bundle state) {
                if (activity.getIntent() == null) {
                    return;
                }
                int[] bindings = activity.getIntent().getIntArrayExtra(GameInput.EXTRA_BINDINGS);
                if (bindings != null && bindings.length != 0) {
                    Window window = activity.getWindow();
                    window.setCallback(new GameInput(window.getCallback(), bindings));
                }
            }

            @Override
            public void onActivityPaused(Activity activity) {
                Window.Callback callback = activity.getWindow().getCallback();
                if (callback instanceof GameInput) {
                    ((GameInput) callback).releaseKeys();
                }
            }

            @Override public void onActivityStarted(Activity activity) {}
            @Override public void onActivityResumed(Activity activity) {}
            @Override public void onActivityStopped(Activity activity) {}
            @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) {}
            @Override public void onActivityDestroyed(Activity activity) {}
        });
    }
}
