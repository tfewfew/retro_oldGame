package com.retrooldgame.engines.androidruntimes;

import android.app.Application;
import android.app.Activity;
import android.os.Bundle;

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
                ContainerInput container = activity instanceof ContainerInput ? (ContainerInput) activity : null;
                int[] shortcuts = activity.getIntent().getIntArrayExtra(ContainerInput.EXTRA_SHORTCUTS);
                GameInput.install(activity.getWindow(), bindings, container, shortcuts);
            }

            @Override
            public void onActivityPaused(Activity activity) {
                GameInput.release(activity.getWindow());
            }

            @Override public void onActivityStarted(Activity activity) {}
            @Override public void onActivityResumed(Activity activity) {}
            @Override public void onActivityStopped(Activity activity) {}
            @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) {}
            @Override public void onActivityDestroyed(Activity activity) {}
        });
    }
}
