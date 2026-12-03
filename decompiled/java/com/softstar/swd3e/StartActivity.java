package com.softstar.swd3e;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.os.AsyncTask;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.MalformedURLException;
import java.net.URL;

/* JADX INFO: loaded from: classes.dex */
public class StartActivity extends Activity {
    public static int AndroidSDKlevel;
    static String softstar = "http://www.legame.tw/download/webdata.txt";
    public static boolean forAD360 = false;
    public static boolean AdmobEnable = true;
    public static boolean AdmobInterstitialEnable = true;
    public static String AdmobBunnerID = "ca-app-pub-2152192611627881/9511321651";
    public static String AdmobInterstitialID = "ca-app-pub-2152192611627881/1546756053";
    public static boolean CBEnable = true;
    public static boolean CBInterstitialEnable = false;
    public static String CBID = "53e8302ac26ee41e8a4c5a6c";
    public static String CBSignature = "8dfb4500f190ffd7f1fe193a5b5f708e43ffc742";
    public static boolean Ad360Enable = true;
    public static boolean Ad360InterstitialEnable = true;
    public static String Ad360ID = "5kkQu7jHXT";
    public static String Ad360InterstitialID = "Fkul5cE7N0";
    public static boolean Ad360debug = false;
    public static String HintWebUrlTW = "http://www.legame.tw/swd3mg/";
    public static String HintWebUrlCN = "http://www.legame.tw/swd3mg/";
    public static String WebMoreAppTW = "http://smarturl.it/swd3app";
    public static String WebMoreAppCN = "http://smarturl.it/swd3app";
    public static int BannerTimer = 2;
    public static int InterstitialTimer = 10;
    public static int CBInterstitialTimer = 5;
    public static boolean loadWebFinish = false;
    public static boolean netconnent = false;
    public static Context context = null;
    private static boolean inited = false;
    public static boolean ReturnMainMenuFunc = true;

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        ActivityStackControlUtil.remove(this);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        ActivityStackControlUtil.add(this);
        Log.d("StartActivity", "onCreate si=" + savedInstanceState);
        Log.d("StartActivity", "onCreate IntentAction=" + getIntent().getAction());
        super.onCreate(savedInstanceState);
        if ("android.intent.action.CREATE_SHORTCUT".equals(getIntent().getAction())) {
            setupShortcut();
            finish();
            return;
        }
        if (forAD360) {
            softstar = "http://www.legame.tw/download/webdata360.txt";
        }
        setContentView(R.layout.empty);
        context = getApplication();
        if (!inited) {
            AndroidSDKlevel = Build.VERSION.SDK_INT;
            SharedPreferences settings = context.getSharedPreferences(jnihelp.GameID, 0);
            AdmobEnable = settings.getBoolean("AdmobEnable", AdmobEnable);
            AdmobInterstitialEnable = settings.getBoolean("AdmobInterstitialEnable", AdmobInterstitialEnable);
            CBEnable = settings.getBoolean("CBEnable", CBEnable);
            CBInterstitialEnable = settings.getBoolean("CBInterstitialEnable", CBInterstitialEnable);
            Ad360Enable = settings.getBoolean("Ad360Enable", Ad360Enable);
            Ad360InterstitialEnable = settings.getBoolean("Ad360InterstitialEnable", Ad360InterstitialEnable);
            Ad360ID = settings.getString("Ad360ID", Ad360ID);
            Ad360InterstitialID = settings.getString("Ad360InterstitialID", Ad360InterstitialID);
            AdmobBunnerID = settings.getString("AdmobBunnerID", AdmobBunnerID);
            AdmobInterstitialID = settings.getString("AdmobInterstitialID", AdmobInterstitialID);
            CBID = settings.getString("CBID", CBID);
            CBSignature = settings.getString("CBSignature", CBSignature);
            HintWebUrlTW = settings.getString("HintWebUrlTW", HintWebUrlTW);
            HintWebUrlCN = settings.getString("HintWebUrlCN", HintWebUrlCN);
            WebMoreAppTW = settings.getString("WebMoreAppTW", WebMoreAppTW);
            WebMoreAppCN = settings.getString("WebMoreAppCN", WebMoreAppCN);
            BannerTimer = settings.getInt("BannerTimer", BannerTimer);
            InterstitialTimer = settings.getInt("InterstitialTimer", InterstitialTimer);
            CBInterstitialTimer = settings.getInt("CBInterstitialTimer", CBInterstitialTimer);
            ReturnMainMenuFunc = settings.getBoolean("ReturnMainMenuFunc", ReturnMainMenuFunc);
            getKeyHash(this);
            ProgressDialog ringProgressDialog = ProgressDialog.show(this, "Please wait ...", "Loading ...", true);
            ringProgressDialog.setCancelable(true);
            ringProgressDialog.show();
        }
    }

    @Override // android.app.Activity
    protected void onStart() {
        super.onStart();
        Log.d("StartActivity", "onStart");
        if (inited) {
            Intent intent = new Intent();
            intent.setClass(this, swd3eDownloaderActivity.class);
            startActivity(intent);
        } else {
            runOnUiThread(new Runnable() { // from class: com.softstar.swd3e.StartActivity.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        StartActivity.this.Enter();
                    } catch (Exception e) {
                    }
                }
            });
            inited = true;
        }
    }

    public int getKeyHash(Activity context2) {
        int hash = -1;
        try {
            String packageName = context2.getApplicationContext().getPackageName();
            PackageInfo packageInfo = context2.getPackageManager().getPackageInfo(packageName, 64);
            Log.e("Package Name=", context2.getApplicationContext().getPackageName());
            Signature sig = packageInfo.signatures[0];
            hash = sig.hashCode();
            Log.e("HashCode", "Key Hash=" + hash);
            Toast.makeText(context2, hash, 1).show();
            new AlertDialog.Builder(this).setTitle(R.string.text_error).setCancelable(false).setMessage(hash).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.StartActivity.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialog, int which) {
                }
            }).setIcon(android.R.drawable.ic_dialog_alert).show();
            return hash;
        } catch (PackageManager.NameNotFoundException e1) {
            Log.e("Name not found", e1.toString());
            return hash;
        } catch (Exception e) {
            Log.e("Exception", e.toString());
            return hash;
        }
    }

    void Enter() {
        AsyncTask<Void, Void, Void> task = new GetWebDataTask(this, null).execute(new Void[0]);
        int count = 0;
        while (!loadWebFinish) {
            try {
                Thread.sleep(100L);
                count++;
                if (count > 30) {
                    task.cancel(true);
                    break;
                }
            } catch (InterruptedException e) {
                Enter();
                return;
            }
        }
        if (forAD360) {
            if (Ad360Enable) {
                AdmobEnable = true;
            } else {
                AdmobEnable = false;
            }
        } else if (AdmobEnable) {
            Ad360Enable = false;
        }
        Log.d("ADstart", "Ad360Enable = " + Ad360Enable + " AdmobEnable = " + AdmobEnable + " CBEnable = " + CBEnable + " CBI = " + CBInterstitialEnable);
        Intent intent = new Intent();
        intent.setClass(this, swd3eDownloaderActivity.class);
        startActivity(intent);
    }

    private void setupShortcut() {
        Intent shortcutIntent = new Intent("android.intent.action.CREATE_SHORTCUT");
        shortcutIntent.putExtra("android.intent.extra.shortcut.NAME", getString(R.string.app_name));
        shortcutIntent.putExtra("android.intent.extra.shortcut.ICON_RESOURCE", Intent.ShortcutIconResource.fromContext(this, R.drawable.ic_launcher));
        Intent intent = new Intent();
        intent.setClassName(this, getClass().getName());
        shortcutIntent.putExtra("android.intent.extra.shortcut.INTENT", intent);
        setResult(-1, shortcutIntent);
    }

    private class GetWebDataTask extends AsyncTask<Void, Void, Void> {
        private GetWebDataTask() {
        }

        /* synthetic */ GetWebDataTask(StartActivity startActivity, GetWebDataTask getWebDataTask) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public Void doInBackground(Void... params) {
            SharedPreferences settings = StartActivity.context.getSharedPreferences(jnihelp.GameID, 0);
            SharedPreferences.Editor PE = settings.edit();
            try {
                try {
                    try {
                        URL textUrl = new URL(StartActivity.softstar);
                        Log.i("homeurl", StartActivity.softstar);
                        BufferedReader bufferReader = new BufferedReader(new InputStreamReader(textUrl.openStream()));
                        while (true) {
                            String StringBuffer = bufferReader.readLine();
                            if (StringBuffer == null) {
                                bufferReader.close();
                                StartActivity.netconnent = true;
                                Log.d("GetWebDataTask", "netconnent");
                                StartActivity.loadWebFinish = true;
                                PE.commit();
                                return null;
                            }
                            if (StringBuffer.length() > 0 && StringBuffer.indexOf("//") != 0) {
                                Log.d("webdata", StringBuffer);
                                String[] kv = StringBuffer.split("=");
                                if (kv.length == 2) {
                                    String key = kv[0].trim();
                                    String value = kv[1].trim();
                                    if (key.equalsIgnoreCase("AdmobEnable")) {
                                        if (value.equalsIgnoreCase("true")) {
                                            StartActivity.AdmobEnable = true;
                                            Log.d("webdata", "AdmobEnable true");
                                        } else {
                                            StartActivity.AdmobEnable = false;
                                        }
                                        PE.putBoolean("AdmobEnable", StartActivity.AdmobEnable);
                                    } else if (key.equalsIgnoreCase("AdmobInterstitialEnable")) {
                                        if (value.equalsIgnoreCase("true")) {
                                            StartActivity.AdmobInterstitialEnable = true;
                                            Log.d("webdata", "AdmobInterstitialEnable true");
                                        } else {
                                            StartActivity.AdmobInterstitialEnable = false;
                                        }
                                        PE.putBoolean("AdmobInterstitialEnable", StartActivity.AdmobInterstitialEnable);
                                    } else if (key.equalsIgnoreCase("Ad360debug")) {
                                        StartActivity.Ad360debug = true;
                                    } else if (key.equalsIgnoreCase("AdmobBunnerID") && value.length() > 30) {
                                        StartActivity.AdmobBunnerID = value;
                                        Log.d("webdata", "AdmobBunnerID = " + value);
                                        PE.putString("AdmobBunnerID", StartActivity.AdmobBunnerID);
                                    } else if (key.equalsIgnoreCase("AdmobInterstitialID") && value.length() > 30) {
                                        StartActivity.AdmobInterstitialID = value;
                                        Log.d("webdata", "AdmobInterstitialID = " + value);
                                        PE.putString("AdmobInterstitialID", StartActivity.AdmobInterstitialID);
                                    } else if (key.equalsIgnoreCase("Ad360ID") && value.length() >= 10) {
                                        StartActivity.Ad360ID = value;
                                        Log.d("webdata", "Ad360ID = " + value);
                                        PE.putString("Ad360ID", StartActivity.Ad360ID);
                                    } else if (key.equalsIgnoreCase("Ad360InterstitialID") && value.length() >= 10) {
                                        StartActivity.Ad360InterstitialID = value;
                                        Log.d("webdata", "Ad360InterstitialID = " + value);
                                        PE.putString("Ad360InterstitialID", StartActivity.Ad360InterstitialID);
                                    } else if (key.equalsIgnoreCase("CBEnable")) {
                                        if (value.equalsIgnoreCase("true")) {
                                            StartActivity.CBEnable = true;
                                            Log.d("webdata", "CBEnable true");
                                        } else {
                                            StartActivity.CBEnable = false;
                                        }
                                        PE.putBoolean("CBEnable", StartActivity.CBEnable);
                                    } else if (key.equalsIgnoreCase("fwgoogle") && StartActivity.forAD360) {
                                        if (value.equalsIgnoreCase("true")) {
                                            StartActivity.forAD360 = false;
                                        }
                                    } else if (key.equalsIgnoreCase("ReturnMainMenuFunc")) {
                                        if (value.equalsIgnoreCase("false")) {
                                            StartActivity.ReturnMainMenuFunc = false;
                                        } else {
                                            StartActivity.ReturnMainMenuFunc = true;
                                        }
                                        PE.putBoolean("ReturnMainMenuFunc", StartActivity.ReturnMainMenuFunc);
                                    } else if (key.equalsIgnoreCase("CBInterstitialEnable")) {
                                        if (value.equalsIgnoreCase("true")) {
                                            StartActivity.CBInterstitialEnable = true;
                                            Log.d("webdata", "CBInterstitialEnable true");
                                        } else {
                                            StartActivity.CBInterstitialEnable = false;
                                        }
                                        PE.putBoolean("CBInterstitialEnable", StartActivity.CBInterstitialEnable);
                                    } else if (key.equalsIgnoreCase("CBID") && value.length() > 20) {
                                        StartActivity.CBID = value;
                                        Log.d("webdata", "CBID = " + value);
                                        PE.putString("CBID", StartActivity.CBID);
                                    } else if (key.equalsIgnoreCase("CBSignature") && value.length() > 20) {
                                        StartActivity.CBSignature = value;
                                        Log.d("webdata", "CBSignature = " + value);
                                        PE.putString("CBSignature", StartActivity.CBSignature);
                                    } else if (key.equalsIgnoreCase("HintWebUrlTW") && value.indexOf("http://") == 0) {
                                        StartActivity.HintWebUrlTW = value;
                                        Log.d("webdata", "HintWebUrlTW = " + value);
                                        PE.putString("HintWebUrlTW", StartActivity.HintWebUrlTW);
                                    } else if (key.equalsIgnoreCase("HintWebUrlCN") && value.indexOf("http://") == 0) {
                                        StartActivity.HintWebUrlCN = value;
                                        Log.d("webdata", "HintWebUrlCN = " + value);
                                        PE.putString("HintWebUrlCN", StartActivity.HintWebUrlCN);
                                    } else if (key.equalsIgnoreCase("WebMoreAppTW") && value.indexOf("http://") == 0) {
                                        StartActivity.WebMoreAppTW = value;
                                        Log.d("webdata", "WebMoreAppTW = " + value);
                                        PE.putString("WebMoreAppTW", StartActivity.WebMoreAppTW);
                                    } else if (key.equalsIgnoreCase("WebMoreAppCN") && value.indexOf("http://") == 0) {
                                        StartActivity.WebMoreAppCN = value;
                                        Log.d("webdata", "WebMoreAppCN = " + value);
                                        PE.putString("WebMoreAppCN", StartActivity.WebMoreAppCN);
                                    } else if (key.equalsIgnoreCase("Ad360Enable")) {
                                        if (value.equalsIgnoreCase("true")) {
                                            StartActivity.AdmobEnable = true;
                                            StartActivity.Ad360Enable = true;
                                            Log.d("webdata", "Ad360Enable true");
                                        } else {
                                            StartActivity.Ad360Enable = false;
                                        }
                                        PE.putBoolean("Ad360Enable", StartActivity.Ad360Enable);
                                    } else if (key.equalsIgnoreCase("Ad360InterstitialEnable")) {
                                        if (value.equalsIgnoreCase("true")) {
                                            StartActivity.AdmobInterstitialEnable = true;
                                            StartActivity.Ad360InterstitialEnable = true;
                                            Log.d("webdata", "Ad360InterstitialEnable true");
                                        } else {
                                            StartActivity.Ad360InterstitialEnable = false;
                                        }
                                        PE.putBoolean("Ad360InterstitialEnable", StartActivity.Ad360Enable);
                                    } else if (key.equalsIgnoreCase("BannerTimer")) {
                                        StartActivity.BannerTimer = Integer.parseInt(value);
                                        if (StartActivity.BannerTimer < 0 || StartActivity.BannerTimer > 10) {
                                            StartActivity.BannerTimer = 2;
                                        }
                                        PE.putInt("BannerTimer", StartActivity.BannerTimer);
                                    } else if (key.equalsIgnoreCase("InterstitialTimer")) {
                                        StartActivity.InterstitialTimer = Integer.parseInt(value);
                                        if (StartActivity.InterstitialTimer < 0 || StartActivity.InterstitialTimer > 30) {
                                            StartActivity.InterstitialTimer = 10;
                                        }
                                        PE.putInt("InterstitialTimer", StartActivity.InterstitialTimer);
                                    } else if (key.equalsIgnoreCase("CBInterstitialTimer")) {
                                        StartActivity.CBInterstitialTimer = Integer.parseInt(value);
                                        if (StartActivity.CBInterstitialTimer < 0 || StartActivity.CBInterstitialTimer > 30) {
                                            StartActivity.CBInterstitialTimer = 5;
                                        }
                                        PE.putInt("CBInterstitialTimer", StartActivity.CBInterstitialTimer);
                                    }
                                }
                            }
                        }
                    } catch (IOException e) {
                        e.printStackTrace();
                        Log.d("GetWebDataTask", e.toString());
                        StartActivity.loadWebFinish = true;
                        PE.commit();
                        return null;
                    }
                } catch (MalformedURLException e2) {
                    e2.printStackTrace();
                    Log.d("GetWebDataTask", e2.toString());
                    StartActivity.loadWebFinish = true;
                    PE.commit();
                    return null;
                }
            } catch (Throwable th) {
                StartActivity.loadWebFinish = true;
                PE.commit();
                throw th;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(Void result) {
            super.onPostExecute(result);
        }
    }
}
