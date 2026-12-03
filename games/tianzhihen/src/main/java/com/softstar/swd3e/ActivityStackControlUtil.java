package com.softstar.swd3e;

import android.app.Activity;
import android.os.Process;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ActivityStackControlUtil {
    private static List<Activity> activityList = new ArrayList();

    public static void remove(Activity activity) {
        activityList.remove(activity);
    }

    public static void add(Activity activity) {
        activityList.add(activity);
    }

    public static void finishProgram() {
        for (Activity activity : activityList) {
            activity.finish();
        }
        Process.killProcess(Process.myPid());
    }
}
