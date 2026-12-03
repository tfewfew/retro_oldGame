package com.softstar.swd3e;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.AssetFileDescriptor;
import android.content.res.AssetManager;
import android.net.Uri;
import android.os.Environment;
import android.os.StatFs;
import android.util.Log;
import com.android.vending.expansion.zipfile.ZipResourceFile;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Locale;
import java.util.Scanner;

/* JADX INFO: loaded from: classes.dex */
public class jnihelp {
    public static String APKX;
    static Context context;
    public static ZipResourceFile expansionFile;
    public static int lastADmode;
    public static int lastADstat;
    static String GameID = "SWD3E";
    static String WebMoreAppTW = "http://smarturl.it/swd3app";
    static String WebMoreAppCN = "http://smarturl.it/swd3app";
    static String TARGET_BASE_PATH = "";
    static String Inter_BASE_PATH = "";
    static String GAMESAVE_PATH = "";
    static int InstalledAPKX = 0;
    public static long APKXfilelen = 0;
    public static long APKXfileoff = 0;
    public static String APKXreadpath = "";
    public static int dataPlace = 0;
    public static String dataLocation = null;
    public static int savePlace = 0;
    public static int lastGameMode = 0;
    private static HashMap<Integer, AssetFileDescriptor> filepool = new HashMap<>();
    private static boolean runninginit = false;
    private static int OptionChecks = -1;

    public class filectrl {
        public AssetFileDescriptor file;

        public filectrl() {
        }
    }

    public static void init(Context c) {
        context = c;
    }

    public static int ADCheck() {
        if (StartActivity.forAD360) {
            if (!StartActivity.Ad360Enable) {
                return 2;
            }
            if (StartActivity.Ad360Enable) {
                return (ADControl.isPause || ADControl.BannerGetVisibility() == 8 || StartActivity.netconnent) ? 0 : 2;
            }
        } else {
            if (!StartActivity.AdmobEnable) {
                return 2;
            }
            if (StartActivity.AdmobEnable) {
                return (ADControl.isPause || ADControl.BannerGetVisibility() == 8 || StartActivity.netconnent) ? 0 : 2;
            }
        }
        return 1;
    }

    public static void APKX_Open() {
        try {
            expansionFile = new ZipResourceFile(APKX);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static void APKX_Close() {
    }

    public static int APKX_OPEN(String filename) {
        AssetFileDescriptor fd = expansionFile.getAssetFileDescriptor(filename);
        int i = 0;
        while (i < 3000 && filepool.containsKey(Integer.valueOf(i))) {
            i++;
        }
        filepool.put(Integer.valueOf(i), fd);
        return i;
    }

    public static void APKX_CLOSE(int id) {
        filepool.remove(Integer.valueOf(id));
    }

    public static AssetFileDescriptor getAPKXfd(String filename) {
        AssetFileDescriptor afd = expansionFile.getAssetFileDescriptor(filename);
        if (afd == null) {
            Log.e("getAPKXfd", filename);
        }
        return afd;
    }

    public static int APKX_SetFile(String dir, String filename) {
        if (dir.equals("")) {
            APKXreadpath = filename.trim();
            Log.v("APKX_SetFile", filename);
            return 1;
        }
        APKXreadpath = String.valueOf(dir) + "/" + filename.trim();
        Log.v("APKX_SetFile", String.valueOf(dir) + "/" + filename);
        return 1;
    }

    public static String GetAPKXreadpath() {
        return APKXreadpath;
    }

    public static long GetAPKXFileLen() {
        return APKXfilelen;
    }

    public static long GetAPKXFileOffset() {
        return APKXfileoff;
    }

    public static String GetAPKXpath() {
        return APKX;
    }

    public static void CallChartboostMoreApp() {
        if (SDLActivity.cb != null) {
            SDLActivity.cb.showMoreApps();
        }
    }

    public static void CallWebBrowser() {
        String url = StartActivity.HintWebUrlTW;
        if (GetLocalID() == 1) {
            url = StartActivity.HintWebUrlCN;
        }
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(url));
        context.startActivity(intent);
    }

    public static void CallWebMoreApp() {
        String url = StartActivity.WebMoreAppTW;
        if (GetLocalID() == 1) {
            url = StartActivity.WebMoreAppCN;
        }
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(url));
        context.startActivity(intent);
    }

    public static void showAleartDialog(int title, int msg) {
        new AlertDialog.Builder(context).setTitle(title).setMessage(msg).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.jnihelp.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int which) {
            }
        }).setIcon(android.R.drawable.ic_dialog_alert).show();
    }

    public static float megabytesAvailable(File f) {
        long bytesAvailable = 0;
        try {
            StatFs stat = new StatFs(f.getPath());
            bytesAvailable = ((long) stat.getBlockSize()) * ((long) stat.getAvailableBlocks());
        } catch (Exception e) {
        }
        return bytesAvailable / 1048576.0f;
    }

    public static float GetmegabytesAvailable(String path) {
        try {
            float avaM = megabytesAvailable(new File(path));
            return avaM;
        } catch (Exception e) {
            e.printStackTrace();
            return 0.0f;
        }
    }

    public static ArrayList<String> getTrueSDCardPath(float mixsize, boolean addsize, boolean addGameID) {
        ArrayList<String> mStringList = new ArrayList<>();
        try {
            File mountFile = new File("/proc/mounts");
            if (mountFile.exists()) {
                Scanner scanner = new Scanner(mountFile);
                while (scanner.hasNext()) {
                    String line = scanner.nextLine();
                    if (line.startsWith("/dev/block/vold/")) {
                        String[] lineElements = line.split(" ");
                        float avaM = megabytesAvailable(new File(lineElements[1]));
                        if (mixsize >= 0.0f && avaM > 0.0f && (avaM > mixsize || mixsize == 0.0f)) {
                            if (addsize) {
                                if (addGameID) {
                                    mStringList.add(String.valueOf(lineElements[1]) + "/" + GameID + "(" + avaM + "M)");
                                } else {
                                    mStringList.add(String.valueOf(lineElements[1]) + "(" + avaM + "M)");
                                }
                            } else if (addGameID) {
                                mStringList.add(String.valueOf(lineElements[1]) + "/" + GameID);
                            } else {
                                mStringList.add(lineElements[1]);
                            }
                            Log.v("sdpath", String.valueOf(lineElements[1]) + " size:" + avaM);
                        }
                    }
                }
                scanner.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return mStringList;
    }

    public static void getSettings(Context c) {
        String TargetPath;
        context = c;
        SharedPreferences settings = context.getSharedPreferences(GameID, 0);
        dataPlace = settings.getInt("DataPlace", 0);
        dataLocation = settings.getString("DataLocation", "");
        savePlace = settings.getInt("SavePlace", 0);
        GAMESAVE_PATH = settings.getString("SaveLocation", "");
        InstalledAPKX = settings.getInt("InstalledAPKXver", 0);
        APKX = settings.getString("UsingAPKXpath", "");
        if (!runninginit) {
            runninginit = true;
            if (InstalledAPKX == 0) {
                String TargetPath2 = String.valueOf(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath().toString()) + "/" + GameID;
                File dir = new File(TargetPath2);
                if (!dir.exists()) {
                    if (dir.mkdirs()) {
                        TargetPath = String.valueOf(TargetPath2) + "/Save";
                        File dir2 = new File(TargetPath);
                        if (!dir2.exists() && !dir2.mkdirs()) {
                            return;
                        }
                    } else {
                        return;
                    }
                } else {
                    TargetPath = String.valueOf(TargetPath2) + "/Save";
                    File dir3 = new File(TargetPath);
                    if (!dir3.exists() && !dir3.mkdirs()) {
                        return;
                    }
                }
                GAMESAVE_PATH = TargetPath;
                savePlace = 2;
                setSettings();
            }
        }
    }

    public static void setSettings() {
        SharedPreferences settings = context.getSharedPreferences(GameID, 0);
        SharedPreferences.Editor PE = settings.edit();
        PE.putInt("InstalledAPKXver", InstalledAPKX);
        PE.putInt("DataPlace", dataPlace);
        PE.putInt("SavePlace", savePlace);
        PE.putString("DataLocation", dataLocation);
        PE.putString("SaveLocation", GAMESAVE_PATH);
        PE.putString("UsingAPKXpath", APKX);
        PE.commit();
    }

    public static void OpenGameOptionMenu() {
        int maxlist = 2;
        ArrayList<String> list = getTrueSDCardPath(0.0f, false, true);
        if (list.size() > 0) {
            maxlist = 2 + 1;
        }
        String[] items = new String[maxlist];
        items[0] = (String) context.getResources().getText(R.string.text_option_saveInLocal);
        items[1] = (String) context.getResources().getText(R.string.text_option_saveInDownload);
        if (maxlist > 2) {
            items[2] = String.valueOf((String) context.getResources().getText(R.string.text_option_saveInSDCard)) + "(" + list.get(0) + "/Save)";
        }
        if (savePlace == 0) {
            OptionChecks = 0;
        } else if (savePlace == 1) {
            OptionChecks = 2;
        } else {
            OptionChecks = 1;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle((String) context.getResources().getText(R.string.text_option_title)).setSingleChoiceItems(items, OptionChecks, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.jnihelp.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int indexSelected) {
                jnihelp.OptionChecks = indexSelected;
            }
        }).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.jnihelp.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int id) {
                String TargetPath;
                int newsavePlace;
                String SourcePath = jnihelp.GAMESAVE_PATH;
                if (jnihelp.OptionChecks != 0 || jnihelp.savePlace == 0) {
                    if (jnihelp.OptionChecks != 1 || jnihelp.savePlace == 2) {
                        if (jnihelp.OptionChecks >= 2 && jnihelp.savePlace != 1) {
                            ArrayList<String> list2 = jnihelp.getTrueSDCardPath(0.0f, false, true);
                            if (list2.size() < 1) {
                                jnihelp.showAleartDialog(R.string.text_error, R.string.text_error_Unablewritedevice);
                                return;
                            } else {
                                TargetPath = String.valueOf(list2.get(jnihelp.OptionChecks - 2)) + "/Save";
                                newsavePlace = 1;
                            }
                        } else {
                            return;
                        }
                    } else {
                        String TargetPath2 = String.valueOf(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath().toString()) + "/" + jnihelp.GameID;
                        File dir = new File(TargetPath2);
                        if (!dir.exists() && !dir.mkdirs()) {
                            jnihelp.showAleartDialog(R.string.text_error, R.string.text_error_Unablewritedevice);
                            return;
                        } else {
                            TargetPath = String.valueOf(TargetPath2) + "/Save";
                            newsavePlace = 2;
                        }
                    }
                } else {
                    TargetPath = String.valueOf(jnihelp.Inter_BASE_PATH) + "/Save";
                    newsavePlace = 0;
                }
                File dir2 = new File(TargetPath);
                if (!dir2.exists() && !dir2.mkdirs()) {
                    jnihelp.showAleartDialog(R.string.text_error, R.string.text_error_Unablewritedevice);
                    return;
                }
                try {
                    jnihelp.copyDirectory(new File(SourcePath), new File(TargetPath), false);
                    File dir3 = new File(SourcePath);
                    try {
                        if (dir3.isDirectory()) {
                            String[] children = dir3.list();
                            for (String str : children) {
                                new File(dir3, str).delete();
                            }
                        }
                        jnihelp.GAMESAVE_PATH = TargetPath;
                        jnihelp.savePlace = newsavePlace;
                        jnihelp.setSettings();
                    } catch (IOException e) {
                        jnihelp.showAleartDialog(R.string.text_error, R.string.text_error_Unablewritedevice);
                    }
                } catch (IOException e2) {
                }
            }
        });
        AlertDialog mutiItemDialog = builder.create();
        mutiItemDialog.show();
    }

    public static String getDownloadDir() {
        return Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath().toString();
    }

    public static void SetGameMode(int stat) {
        int mode;
        int last = lastADstat;
        if (stat == -1) {
            stat = last;
        } else {
            lastADstat = stat;
        }
        lastGameMode = stat;
        if (!ADControl.ADbar) {
            switch (stat) {
                case -1:
                case 0:
                    mode = 1;
                    break;
                case 1:
                    mode = 2;
                    break;
                case 2:
                    mode = 3;
                    break;
                case 3:
                    mode = 2;
                    break;
                case 4:
                    return;
                case 5:
                    mode = 1;
                    break;
                case 6:
                    if (ADControl.sw_video) {
                        mode = 2;
                    } else {
                        mode = 1;
                    }
                    break;
                case 7:
                    mode = 2;
                    break;
                case 8:
                    if (ADControl.sw_store) {
                        mode = 2;
                    } else {
                        mode = 1;
                    }
                    break;
                case 9:
                    mode = 1;
                    Log.v("setmode9", "BANNER close");
                    break;
                case 10:
                case 200:
                    mode = 2;
                    Log.v("setmode10", "BANNER open");
                    break;
                default:
                    mode = 2;
                    break;
            }
        } else {
            switch (stat) {
                case -1:
                case 0:
                    mode = 2;
                    break;
                case 1:
                    mode = 2;
                    break;
                case 2:
                    mode = 3;
                    break;
                case 3:
                    mode = 2;
                    break;
                case 4:
                    mode = 2;
                    break;
                case 5:
                    mode = 2;
                    break;
                case 6:
                    mode = 2;
                    break;
                case 7:
                    mode = 2;
                    break;
                case 8:
                    mode = 2;
                    break;
                default:
                    mode = 2;
                    break;
            }
        }
        if (mode != -1 && lastADmode != mode) {
            lastADmode = mode;
            ADControl.adReq = mode;
            Log.d("SetGameMode", String.valueOf(mode));
        }
    }

    public static boolean isExists(String path) {
        File file = new File(path);
        boolean ret = file.exists();
        return ret;
    }

    public static long GetFileLastWriteTime(String path) {
        File file = new File(path);
        if (file.exists()) {
            return file.lastModified();
        }
        return 0L;
    }

    public static String nativeGetGAMESAVEPath() {
        File dir = new File(GAMESAVE_PATH);
        return !dir.exists() ? String.valueOf(Inter_BASE_PATH) + "/Save" : GAMESAVE_PATH;
    }

    public static String nativeGetTargetPath() {
        File dir = new File(TARGET_BASE_PATH);
        return !dir.exists() ? Inter_BASE_PATH : TARGET_BASE_PATH;
    }

    public static String nativeGetSDPath() {
        if (!TARGET_BASE_PATH.isEmpty()) {
            return TARGET_BASE_PATH;
        }
        if (!Environment.getExternalStorageState().equals("mounted")) {
            return null;
        }
        String path = context.getExternalFilesDir(null).getAbsolutePath().toString();
        Log.v("nativeGetSDPath", path);
        File file = new File(path);
        if (file.exists()) {
            return path;
        }
        return null;
    }

    public static String nativeGetInterPath() {
        if (!Inter_BASE_PATH.isEmpty()) {
            return Inter_BASE_PATH;
        }
        Log.v("nativeGetInterPath", context.getFilesDir().getAbsolutePath().toString());
        Inter_BASE_PATH = context.getFilesDir().getAbsolutePath().toString();
        return Inter_BASE_PATH;
    }

    public static int GetLocalID() {
        Locale current = context.getResources().getConfiguration().locale;
        Log.v("GetLocalID", current.toString());
        if (current.toString().equals("zh_CN")) {
            Log.v("GetLocalID", "1");
            return 1;
        }
        if (current.toString().equals("zh_TW")) {
            Log.v("GetLocalID", "0");
            return 0;
        }
        Log.v("GetLocalID", "2");
        return 2;
    }

    public static void copyDirectory(File sourceLocation, File targetLocation, boolean overwrite) throws IOException {
        if (sourceLocation.isDirectory()) {
            if (!targetLocation.exists() && !targetLocation.mkdirs()) {
                throw new IOException("Cannot create dir " + targetLocation.getAbsolutePath());
            }
            String[] children = sourceLocation.list();
            for (int i = 0; i < children.length; i++) {
                copyDirectory(new File(sourceLocation, children[i]), new File(targetLocation, children[i]), overwrite);
            }
            return;
        }
        File directory = targetLocation.getParentFile();
        if (directory != null && !directory.exists() && !directory.mkdirs()) {
            throw new IOException("Cannot create dir " + directory.getAbsolutePath());
        }
        boolean cancopy = true;
        if (targetLocation.exists() && !overwrite) {
            cancopy = false;
        }
        if (cancopy) {
            InputStream in = new FileInputStream(sourceLocation);
            OutputStream out = new FileOutputStream(targetLocation);
            byte[] buf = new byte[1024];
            while (true) {
                int len = in.read(buf);
                if (len > 0) {
                    out.write(buf, 0, len);
                } else {
                    in.close();
                    out.close();
                    return;
                }
            }
        }
    }

    private static void copyFileOrDir(String path) {
        String p;
        Context context2 = SDLActivity.getContext();
        AssetManager assetManager = context2.getAssets();
        try {
            Log.i("tag", "copyFileOrDir() " + path);
            String[] assets = assetManager.list(path);
            if (assets.length == 0) {
                if (copyFile(path) == 2) {
                }
                return;
            }
            String fullPath = String.valueOf(TARGET_BASE_PATH) + "/" + path;
            Log.i("tag", "path=" + fullPath);
            File dir = new File(fullPath);
            if (!dir.exists() && !path.startsWith("images") && !path.startsWith("sounds") && !path.startsWith("webkit")) {
                if (!dir.mkdirs()) {
                    Log.i("tag", "could not create dir " + fullPath);
                } else {
                    dir.setWritable(true, false);
                }
            }
            for (String str : assets) {
                if (path.equals("")) {
                    p = "";
                } else {
                    p = String.valueOf(path) + "/";
                }
                if (!path.startsWith("images") && !path.startsWith("sounds") && !path.startsWith("webkit")) {
                    copyFileOrDir(String.valueOf(p) + str);
                }
            }
        } catch (IOException ex) {
            Log.e("tag", "I/O Exception", ex);
        }
    }

    private static int copyFile(String filename) {
        String newFileName;
        Context context2 = SDLActivity.getContext();
        AssetManager assetManager = context2.getAssets();
        if (filename.endsWith(".jpg")) {
            newFileName = String.valueOf(TARGET_BASE_PATH) + "/" + filename.substring(0, filename.length() - 4);
        } else {
            newFileName = String.valueOf(TARGET_BASE_PATH) + "/" + filename;
        }
        File f = new File(newFileName);
        if (f.exists()) {
            return 2;
        }
        try {
            Log.i("tag", "copyFile() " + filename);
            InputStream in = assetManager.open(filename);
            OutputStream out = new FileOutputStream(newFileName);
            try {
                byte[] buffer = new byte[1024];
                while (true) {
                    int read = in.read(buffer);
                    if (read == -1) {
                        break;
                    }
                    out.write(buffer, 0, read);
                }
                in.close();
                out.flush();
                out.close();
            } catch (Exception e) {
                e = e;
                Log.e("tag", "Exception in copyFile() of " + newFileName);
                Log.e("tag", "Exception in copyFile() " + e.toString());
            }
        } catch (Exception e2) {
            e = e2;
        }
        return 1;
    }

    public static int GameInstall() throws IOException {
        Inter_BASE_PATH = context.getFilesDir().getAbsolutePath().toString();
        if (Inter_BASE_PATH.isEmpty()) {
            return 0;
        }
        TARGET_BASE_PATH = String.valueOf(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath().toString()) + "/" + GameID;
        if (!new File(String.valueOf(TARGET_BASE_PATH) + "/org.dat").exists()) {
            TARGET_BASE_PATH = "";
            ArrayList<String> paths = getTrueSDCardPath(0.0f, false, true);
            if (paths.size() >= 0) {
                for (int i = 0; i < paths.size(); i++) {
                    if (new File(String.valueOf(paths.get(i)) + "/org.dat").exists()) {
                        TARGET_BASE_PATH = paths.get(i);
                        break;
                    }
                }
            }
            if (TARGET_BASE_PATH == "") {
                TARGET_BASE_PATH = Inter_BASE_PATH;
            }
        }
        if (savePlace == 0) {
            GAMESAVE_PATH = String.valueOf(Inter_BASE_PATH) + "/Save";
        } else if (GAMESAVE_PATH == "") {
            GAMESAVE_PATH = String.valueOf(dataLocation) + "/Save";
            File dir = new File(dataLocation);
            if (!dir.exists() && !dir.mkdirs()) {
                Log.i("tag", "could not create save dir " + dataLocation);
                GAMESAVE_PATH = String.valueOf(Inter_BASE_PATH) + "/Save";
            }
        }
        File dir2 = new File(String.valueOf(Inter_BASE_PATH) + "/Save");
        if (!dir2.exists() && !dir2.mkdirs()) {
            Log.i("tag", "could not create save dir " + Inter_BASE_PATH + "/Save");
        }
        File dir3 = new File(GAMESAVE_PATH);
        if (!dir3.exists() && !dir3.mkdirs()) {
            Log.i("tag", "could not create save dir " + GAMESAVE_PATH);
            GAMESAVE_PATH = String.valueOf(Inter_BASE_PATH) + "/Save";
            File dir4 = new File(GAMESAVE_PATH);
            if (!dir4.exists() && !dir4.mkdirs()) {
                Log.i("tag", "could not create save dir " + GAMESAVE_PATH);
            }
        }
        Log.i("tag", "inter dir= " + Inter_BASE_PATH);
        File dir5 = new File(String.valueOf(Inter_BASE_PATH) + "/Cache");
        if (!dir5.exists() && !dir5.mkdirs()) {
            Log.i("tag", "could not create dir " + Inter_BASE_PATH);
            return 0;
        }
        File dir6 = new File(String.valueOf(Inter_BASE_PATH) + "/Setting");
        if (!dir6.exists() && !dir6.mkdirs()) {
            Log.i("tag", "could not create dir " + Inter_BASE_PATH);
            return 0;
        }
        if (0 != 0) {
            copyFileOrDir("");
        }
        return 1;
    }
}
