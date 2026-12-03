package com.mediav.ads.sdk.e;

import android.app.ActivityManager;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.location.Criteria;
import android.location.Location;
import android.location.LocationManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Environment;
import android.os.PowerManager;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.webkit.URLUtil;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.math.BigDecimal;
import java.security.MessageDigest;
import java.util.Calendar;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class f {
    private static Context mContext;

    public static String Y() {
        try {
            WifiInfo connectionInfo = ((WifiManager) mContext.getSystemService("wifi")).getConnectionInfo();
            return connectionInfo.getBSSID() == null ? "" : new StringBuilder(String.valueOf(connectionInfo.getBSSID())).toString();
        } catch (Exception e) {
            c.p("工具-BSSID Error=" + e.getMessage());
            return "";
        }
    }

    public static String Z() {
        try {
            WifiInfo connectionInfo = ((WifiManager) mContext.getSystemService("wifi")).getConnectionInfo();
            return connectionInfo.getSSID().contains("<") ? "" : new StringBuilder(String.valueOf(connectionInfo.getSSID().replace("\"", ""))).toString();
        } catch (Exception e) {
            c.p("工具-SSID Error=" + e.getMessage());
            return "";
        }
    }

    private static int a(float f) {
        try {
            return Integer.valueOf(new BigDecimal(f).setScale(0, 4).toString()).intValue();
        } catch (NumberFormatException e) {
            c.p("工具-Float-int Error=" + e.getMessage());
            return 0;
        }
    }

    private static int a(Context context, String str, String str2) {
        return context.getResources().getIdentifier(str2, str, context.getPackageName());
    }

    public static String aa() {
        try {
            return mContext.getPackageManager().getPackageInfo(mContext.getPackageName(), 0).packageName;
        } catch (Exception e) {
            c.p("工具-应用包名 Error=" + e.getMessage());
            return "";
        }
    }

    public static String ab() {
        try {
            PackageManager packageManager = mContext.getPackageManager();
            return packageManager.getPackageInfo(mContext.getPackageName(), 0).applicationInfo.loadLabel(packageManager).toString();
        } catch (Exception e) {
            c.p("工具-AppName Error=" + e.getMessage());
            return "";
        }
    }

    public static String ac() {
        try {
            return mContext.getPackageManager().getPackageInfo(mContext.getPackageName(), 0).versionName;
        } catch (Exception e) {
            c.p("工具-AppVer Error=" + e.getMessage());
            return "";
        }
    }

    public static String ad() {
        try {
            return ((WifiManager) mContext.getSystemService("wifi")).getConnectionInfo().getMacAddress();
        } catch (Exception e) {
            c.p("工具-Mac Error=" + e.getMessage());
            return "";
        }
    }

    public static String ae() {
        try {
            return "Android%20" + Build.VERSION.RELEASE;
        } catch (Exception e) {
            c.p("工具-SysVer Error=" + e.getMessage());
            return "";
        }
    }

    public static long af() {
        return Calendar.getInstance().getTimeInMillis();
    }

    private static boolean ag() {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) mContext.getSystemService("connectivity")).getActiveNetworkInfo();
            return activeNetworkInfo != null && activeNetworkInfo.isConnected();
        } catch (Exception e) {
            c.p("工具-NetIsOn Error=" + e.getMessage());
            return false;
        }
    }

    private static boolean ah() {
        NetworkInfo.State state = ((ConnectivityManager) mContext.getSystemService("connectivity")).getNetworkInfo(1).getState();
        return state != null && NetworkInfo.State.CONNECTED == state;
    }

    public static String ai() {
        String deviceId;
        Exception e;
        try {
            TelephonyManager telephonyManager = (TelephonyManager) mContext.getSystemService("phone");
            if (telephonyManager == null) {
                return "";
            }
            deviceId = telephonyManager.getDeviceId();
            try {
                return TextUtils.isEmpty(deviceId) ? Settings.Secure.getString(mContext.getContentResolver(), "android_id") : deviceId;
            } catch (Exception e2) {
                e = e2;
            }
        } catch (Exception e3) {
            deviceId = "";
            e = e3;
        }
        c.p("工具-IMEI Error=" + e.getMessage());
        return deviceId;
    }

    public static String aj() {
        String subscriberId;
        Exception e;
        try {
            TelephonyManager telephonyManager = (TelephonyManager) mContext.getSystemService("phone");
            subscriberId = telephonyManager != null ? telephonyManager.getSubscriberId() : "";
            try {
                return TextUtils.isEmpty(subscriberId) ? "UNKNOWN" : subscriberId;
            } catch (Exception e2) {
                e = e2;
                c.p("工具-IMSI Error=" + e.getMessage());
                return subscriberId;
            }
        } catch (Exception e3) {
            subscriberId = "";
            e = e3;
        }
    }

    public static String ak() {
        try {
            return Build.MODEL;
        } catch (Exception e) {
            c.p("工具-PhoneModel Error=" + e.getMessage());
            return "";
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:4:0x0011  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:14:0x002e -> B:4:0x0011). Please report as a decompilation issue!!! */
    private static int al() {
        int baseStationId;
        try {
            TelephonyManager telephonyManager = (TelephonyManager) mContext.getSystemService("phone");
            switch (telephonyManager.getPhoneType()) {
                case 1:
                    GsmCellLocation gsmCellLocation = (GsmCellLocation) telephonyManager.getCellLocation();
                    if (gsmCellLocation == null) {
                        baseStationId = -1;
                    } else {
                        baseStationId = gsmCellLocation.getLac();
                    }
                    break;
                case 2:
                    CdmaCellLocation cdmaCellLocation = (CdmaCellLocation) telephonyManager.getCellLocation();
                    if (cdmaCellLocation == null) {
                        baseStationId = -1;
                    } else {
                        baseStationId = cdmaCellLocation.getBaseStationId();
                    }
                    break;
                default:
                    baseStationId = -1;
                    break;
            }
        } catch (Exception e) {
            c.p("工具-Areacode Error=" + e.getMessage());
        }
        return baseStationId;
    }

    private static boolean am() {
        return "mounted".equals(Environment.getExternalStorageState()) && Environment.getExternalStorageDirectory().canWrite();
    }

    private static Location an() {
        Location lastKnownLocation;
        try {
            LocationManager locationManager = (LocationManager) mContext.getSystemService("location");
            Criteria criteria = new Criteria();
            criteria.setAccuracy(2);
            criteria.setAltitudeRequired(false);
            criteria.setBearingRequired(false);
            criteria.setCostAllowed(false);
            criteria.setPowerRequirement(1);
            String bestProvider = locationManager.getBestProvider(criteria, true);
            if (bestProvider == null || (lastKnownLocation = locationManager.getLastKnownLocation(bestProvider)) == null) {
                return null;
            }
            return lastKnownLocation;
        } catch (Exception e) {
            c.p("工具-LocalGPS Error=" + e.getMessage());
            return null;
        }
    }

    public static int[] ao() {
        DisplayMetrics displayMetrics = mContext.getResources().getDisplayMetrics();
        return new int[]{displayMetrics.widthPixels, displayMetrics.heightPixels};
    }

    public static double ap() {
        try {
            return mContext.getResources().getDisplayMetrics().density;
        } catch (Exception e) {
            c.p("工具-Density Error=" + e.getMessage());
            return -1.0d;
        }
    }

    public static String aq() {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) mContext.getSystemService("connectivity")).getActiveNetworkInfo();
            return activeNetworkInfo.getType() == 1 ? "0" : activeNetworkInfo.getExtraInfo();
        } catch (Exception e) {
            c.p("工具-CurrentNetInfo Error=" + e.getMessage());
            return "";
        }
    }

    private static File ar() {
        File file = new File(String.valueOf(mContext.getFilesDir().getPath()) + "/mvad/image/");
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    public static String b(Boolean bool) {
        try {
            DisplayMetrics displayMetrics = mContext.getResources().getDisplayMetrics();
            return bool.booleanValue() ? new StringBuilder(String.valueOf(displayMetrics.widthPixels)).toString() : new StringBuilder(String.valueOf(displayMetrics.heightPixels)).toString();
        } catch (Exception e) {
            c.p("工具-ScrrenSize Error=" + e.getMessage());
            return "";
        }
    }

    public static void d(Context context) {
        mContext = context;
    }

    public static boolean e(Context context) {
        try {
            if (context.getClass().getCanonicalName().equals(((ActivityManager) context.getSystemService("activity")).getRunningTasks(1).get(0).topActivity.getClassName())) {
                return true;
            }
        } catch (Exception e) {
            c.p(e.getMessage());
        }
        return false;
    }

    public static Boolean f(Context context) {
        try {
            PowerManager powerManager = (PowerManager) context.getSystemService("power");
            KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService("keyguard");
            if (powerManager.isScreenOn()) {
                return Boolean.valueOf(!keyguardManager.inKeyguardRestrictedInputMode());
            }
        } catch (Exception e) {
            c.p(e.getMessage());
        }
        return false;
    }

    private static Context getContext() {
        return mContext;
    }

    private static boolean isHttpUrl(String str) {
        return (str == null || "".equals(str) || !str.startsWith("http://")) ? false : true;
    }

    private static Bitmap t(String str) {
        try {
            return BitmapFactory.decodeStream(new FileInputStream(str));
        } catch (FileNotFoundException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static boolean u(String str) {
        return (str == null || "".equals(str)) ? false : true;
    }

    private static String v(String str) {
        char[] cArr = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};
        try {
            byte[] bytes = str.getBytes();
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(bytes);
            byte[] bArrDigest = messageDigest.digest();
            char[] cArr2 = new char[bArrDigest.length << 1];
            int i = 0;
            for (byte b : bArrDigest) {
                int i2 = i + 1;
                cArr2[i] = cArr[(b >>> 4) & 15];
                i = i2 + 1;
                cArr2[i2] = cArr[b & 15];
            }
            return new String(cArr2);
        } catch (Exception e) {
            c.p("工具-fileName-MD5 Error=" + e.getMessage());
            return null;
        }
    }

    private static boolean w(String str) {
        String strSubstring;
        return u(str) && (strSubstring = str.substring(str.lastIndexOf(".") + 1, str.length())) != null && (strSubstring.equalsIgnoreCase("png") || strSubstring.equalsIgnoreCase("jpeg") || strSubstring.equalsIgnoreCase("jpg"));
    }

    private static String x(String str) {
        try {
            if (u(str)) {
                return String.valueOf(v(str)) + str.substring(str.lastIndexOf("."));
            }
        } catch (Exception e) {
            c.p("工具-Url-MD5 Error=" + e.getMessage());
        }
        return "";
    }

    private static boolean y(String str) {
        String strSubstring;
        return u(str) && URLUtil.isHttpUrl(str) && (strSubstring = str.substring(str.lastIndexOf("/") + 1)) != null && "apk".equalsIgnoreCase(strSubstring);
    }

    private static String z(String str) {
        Matcher matcher = Pattern.compile("<\\s*img\\s*(?:[^>]*)src\\s*=\\s*([^>]+)", 10).matcher(str);
        String strSubstring = null;
        while (matcher.find()) {
            String strGroup = matcher.group(1);
            if (strGroup != null) {
                if (strGroup.startsWith("'")) {
                    strSubstring = strGroup.substring(1, strGroup.indexOf("'", 1));
                } else {
                    strSubstring = strGroup.startsWith("\"") ? strGroup.substring(1, strGroup.indexOf("\"", 1)) : strGroup.split("\\s")[0];
                }
            }
        }
        return strSubstring;
    }
}
