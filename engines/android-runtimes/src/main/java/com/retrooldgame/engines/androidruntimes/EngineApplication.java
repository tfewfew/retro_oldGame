package com.retrooldgame.engines.androidruntimes;

import android.app.Application;

public final class EngineApplication extends Application {
    static EngineApplication instance;

    @Override
    public void onCreate() {
        super.onCreate();
        instance = this;
    }
}
