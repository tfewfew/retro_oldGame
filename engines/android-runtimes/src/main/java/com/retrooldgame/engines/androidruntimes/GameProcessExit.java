package com.retrooldgame.engines.androidruntimes;

import android.app.Activity;
import android.app.Application;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;

/** Ends an engine process after its game activity has finished. */
final class GameProcessExit implements Application.ActivityLifecycleCallbacks {
    private static final String EXIT_WITH_GAME = "com.retrooldgame.EXIT_WITH_GAME";
    private static final long CLEANUP_TIMEOUT_MS = 8000;
    private final Handler main = new Handler(Looper.getMainLooper());
    private boolean deadlineStarted;

    static void register(Application application) {
        if (Application.getProcessName().startsWith(application.getPackageName() + ":")) {
            application.registerActivityLifecycleCallbacks(new GameProcessExit());
        }
    }

    private boolean finishesGame(Activity activity) {
        if (!activity.isFinishing()) {
            return false;
        }
        try {
            ActivityInfo info = activity.getPackageManager().getActivityInfo(
                    activity.getComponentName(), PackageManager.GET_META_DATA);
            return Application.getProcessName().equals(info.processName)
                    && info.metaData != null && info.metaData.getBoolean(EXIT_WITH_GAME);
        } catch (PackageManager.NameNotFoundException error) {
            return false;
        }
    }

    private void startCleanupDeadline(Activity activity) {
        if (deadlineStarted || !finishesGame(activity)) {
            return;
        }
        deadlineStarted = true;
        new Thread(() -> {
            SystemClock.sleep(CLEANUP_TIMEOUT_MS);
            Log.w("GameProcessExit", "Game shutdown timed out in " + Application.getProcessName());
            Process.killProcess(Process.myPid());
        }, "Game exit timeout").start();
    }

    @Override
    public void onActivityPaused(Activity activity) {
        startCleanupDeadline(activity);
    }

    @Override
    public void onActivityStopped(Activity activity) {
        startCleanupDeadline(activity);
    }

    @Override
    public void onActivityDestroyed(Activity activity) {
        if (finishesGame(activity)) {
            // Let the activity return from onDestroy before ending the process.
            main.post(() -> {
                Log.i("GameProcessExit", "Game shutdown complete in " + Application.getProcessName());
                Process.killProcess(Process.myPid());
            });
        }
    }

    @Override public void onActivityCreated(Activity activity, Bundle state) {}
    @Override public void onActivityStarted(Activity activity) {}
    @Override public void onActivityResumed(Activity activity) {}
    @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) {}
}
