package com.softstar.swd3e;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.PendingIntent;
import android.app.ProgressDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Environment;
import android.os.Messenger;
import android.os.SystemClock;
import android.support.v4.view.accessibility.AccessibilityEventCompat;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.android.vending.expansion.zipfile.ZipResourceFile;
import com.google.android.gms.drive.DriveFile;
import com.google.android.vending.expansion.downloader.Constants;
import com.google.android.vending.expansion.downloader.DownloadProgressInfo;
import com.google.android.vending.expansion.downloader.DownloaderClientMarshaller;
import com.google.android.vending.expansion.downloader.DownloaderServiceMarshaller;
import com.google.android.vending.expansion.downloader.Helpers;
import com.google.android.vending.expansion.downloader.IDownloaderClient;
import com.google.android.vending.expansion.downloader.IDownloaderService;
import com.google.android.vending.expansion.downloader.IStub;
import com.swd3emozillaonline.providers.DownloadManager;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/* JADX INFO: loaded from: classes.dex */
public class swd3eDownloaderActivity extends Activity implements IDownloaderClient {
    private static final String CheckTargetFile = "/huge.lmf";
    private static final String LOG_TAG = "LVLDownloader";
    private static final float SMOOTHING_FACTOR = 0.005f;
    private static DownloadFileAsync dTask = null;
    private static final float needInstallSize = 1500.0f;
    public static String url360 = "http://m.shouji.360tpcdn.com/static/partner/";
    private static final XAPKFile[] xAPKS = {new XAPKFile(true, 56, 1600816324)};
    private Context context;
    private TextView mAverageSpeed;
    private boolean mCancelValidation;
    private View mCellMessage;
    private View mDashboard;
    private IStub mDownloaderClientStub;
    private ProgressBar mPB;
    private Button mPauseButton;
    private TextView mProgressFraction;
    private TextView mProgressPercent;
    private IDownloaderService mRemoteService;
    private int mState;
    private boolean mStatePaused;
    private TextView mStatusText;
    private TextView mTimeRemaining;
    private Button mWiFiSettingsButton;
    public AlertDialog mutiItemDialog;
    public long apkxSize = 0;
    private boolean isUnzipMode = false;
    public String ApkxTarget = "";
    public float ApkxTargetavaM = 0.0f;
    public String ApkxTargetname = "";
    private boolean is360download = false;
    String unzipLocation = Environment.getExternalStorageDirectory() + "/here your unzip file name/";
    String zipFile = Environment.getExternalStorageDirectory() + "/here your zip file.zip";
    private boolean isDoing = false;
    private InputStream input = null;
    private OutputStream output = null;
    private HttpURLConnection conexion = null;

    private void setState(int newState) {
        if (this.mState != newState) {
            this.mState = newState;
            this.mStatusText.setText(Helpers.getDownloaderStringResourceIDFromState(newState));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setButtonPausedState(boolean paused) {
        this.mStatePaused = paused;
        int stringResourceID = paused ? R.string.text_button_resume : R.string.text_button_pause;
        this.mPauseButton.setText(stringResourceID);
    }

    private static class XAPKFile {
        public final long mFileSize;
        public final int mFileVersion;
        public final boolean mIsMain;

        XAPKFile(boolean isMain, int fileVersion, long fileSize) {
            this.mIsMain = isMain;
            this.mFileVersion = fileVersion;
            this.mFileSize = fileSize;
        }
    }

    String findInstalledData() {
        ArrayList<String> paths = jnihelp.getTrueSDCardPath(0.0f, false, true);
        if (paths.size() == 0) {
            return null;
        }
        for (int i = 0; i < paths.size(); i++) {
            File cfile = new File(String.valueOf(paths.get(i)) + CheckTargetFile);
            if (cfile.exists()) {
                return paths.get(i);
            }
        }
        return null;
    }

    boolean checkInstalled() {
        if (jnihelp.dataPlace == 0 && jnihelp.dataLocation == "") {
            File cfile = new File(String.valueOf(jnihelp.context.getFilesDir().getAbsolutePath().toString()) + CheckTargetFile);
            if (cfile.exists()) {
                jnihelp.dataLocation = jnihelp.context.getFilesDir().getAbsolutePath().toString();
                return true;
            }
            String find = findInstalledData();
            if (find != null) {
                jnihelp.dataPlace = 1;
                jnihelp.dataLocation = find;
                jnihelp.setSettings();
                return true;
            }
        } else {
            File cfile2 = new File(String.valueOf(jnihelp.dataLocation) + CheckTargetFile);
            if (cfile2.exists()) {
                return true;
            }
            String find2 = findInstalledData();
            if (find2 != null) {
                jnihelp.dataLocation = find2;
                return true;
            }
        }
        return false;
    }

    int expansionFilesDelivered() {
        String apkx = GetAPKXPath();
        File f = new File(apkx);
        if (f.exists() && f.length() == xAPKS[0].mFileSize) {
            jnihelp.InstalledAPKX = xAPKS[0].mFileVersion;
            jnihelp.setSettings();
            return 1;
        }
        for (XAPKFile xf : xAPKS) {
            this.apkxSize = xf.mFileSize;
            String fileName = Helpers.getExpansionAPKFileName(this, xf.mIsMain, xf.mFileVersion);
            if (!Helpers.doesFileExist(this, fileName, xf.mFileSize, false)) {
                return 0;
            }
        }
        return 0;
    }

    String GetAPKXPath() {
        String fn = Helpers.getExpansionAPKFileName(this, xAPKS[0].mIsMain, xAPKS[0].mFileVersion);
        String apkx = Helpers.generateSaveFileName(this, fn);
        File dir = new File(apkx);
        if (dir.exists()) {
            return apkx;
        }
        String downloadpath = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath().toString();
        String apkx2 = String.valueOf(downloadpath) + "/" + jnihelp.GameID + "/" + fn;
        File dir2 = new File(apkx2);
        if (dir2.exists()) {
            return apkx2;
        }
        String apkx3 = String.valueOf(downloadpath) + "/" + fn;
        File dir3 = new File(apkx3);
        if (dir3.exists()) {
            return apkx3;
        }
        ArrayList<String> paths = jnihelp.getTrueSDCardPath(0.0f, false, false);
        if (paths.size() >= 0) {
            for (int i = 0; i < paths.size(); i++) {
                String apkx4 = String.valueOf(paths.get(i)) + "/" + fn;
                File dir4 = new File(apkx4);
                if (dir4.exists()) {
                    return apkx4;
                }
                String apkx5 = String.valueOf(paths.get(i)) + "/" + jnihelp.GameID + "/" + fn;
                File dir5 = new File(apkx5);
                if (dir5.exists()) {
                    return apkx5;
                }
                String apkx6 = String.valueOf(paths.get(i)) + "/" + Environment.DIRECTORY_DOWNLOADS + "/" + fn;
                File dir6 = new File(apkx6);
                if (dir6.exists()) {
                    return apkx6;
                }
                String apkx7 = String.valueOf(paths.get(i)) + "/" + Environment.DIRECTORY_DOWNLOADS + "/" + jnihelp.GameID + "/" + fn;
                File dir7 = new File(apkx7);
                if (dir7.exists()) {
                    return apkx7;
                }
            }
        }
        return Helpers.generateSaveFileName(this, fn);
    }

    boolean CheckAPKXisUnpack() {
        File fileForNewFile = new File(GetAPKXPath());
        return fileForNewFile.exists() && fileForNewFile.length() == 2;
    }

    void validateXAPKZipFiles() {
        AsyncTask<Object, DownloadProgressInfo, Boolean> validationTask = new AsyncTask<Object, DownloadProgressInfo, Boolean>() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.1
            @Override // android.os.AsyncTask
            protected void onPreExecute() {
                swd3eDownloaderActivity.this.mDashboard.setVisibility(0);
                swd3eDownloaderActivity.this.mCellMessage.setVisibility(8);
                swd3eDownloaderActivity.this.mStatusText.setText(R.string.text_verifying_download);
                swd3eDownloaderActivity.this.mPauseButton.setOnClickListener(new View.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.1.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        swd3eDownloaderActivity.this.mCancelValidation = true;
                    }
                });
                swd3eDownloaderActivity.this.mPauseButton.setText(R.string.text_button_cancel_verify);
                swd3eDownloaderActivity.this.mPauseButton.setVisibility(8);
                super.onPreExecute();
            }

            /* JADX INFO: Access modifiers changed from: protected */
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.AsyncTask
            public Boolean doInBackground(Object... params) throws Throwable {
                String fileName = swd3eDownloaderActivity.this.GetAPKXPath();
                byte[] buf = new byte[AccessibilityEventCompat.TYPE_GESTURE_DETECTION_START];
                try {
                    ZipResourceFile zrf = new ZipResourceFile(fileName);
                    ZipResourceFile.ZipEntryRO[] entries = zrf.getAllEntries();
                    long totalCompressedLength = 0;
                    for (ZipResourceFile.ZipEntryRO zipEntryRO : entries) {
                        totalCompressedLength += zipEntryRO.mCompressedLength;
                    }
                    float averageVerifySpeed = 0.0f;
                    long totalBytesRemaining = totalCompressedLength;
                    int length = entries.length;
                    int i = 0;
                    while (true) {
                        int i2 = i;
                        if (i2 >= length) {
                            return true;
                        }
                        ZipResourceFile.ZipEntryRO entry = entries[i2];
                        if (-1 != entry.mCRC32) {
                            long length2 = entry.mUncompressedLength;
                            CRC32 crc = new CRC32();
                            DataInputStream dis = null;
                            try {
                                DataInputStream dis2 = new DataInputStream(zrf.getInputStream(entry.mFileName));
                                try {
                                    long startTime = SystemClock.uptimeMillis();
                                    while (length2 > 0) {
                                        int seek = (int) (length2 > ((long) buf.length) ? buf.length : length2);
                                        dis2.readFully(buf, 0, seek);
                                        crc.update(buf, 0, seek);
                                        length2 -= (long) seek;
                                        long currentTime = SystemClock.uptimeMillis();
                                        long timePassed = currentTime - startTime;
                                        if (timePassed > 0) {
                                            float currentSpeedSample = seek / timePassed;
                                            averageVerifySpeed = 0.0f != averageVerifySpeed ? (swd3eDownloaderActivity.SMOOTHING_FACTOR * currentSpeedSample) + (0.995f * averageVerifySpeed) : currentSpeedSample;
                                            totalBytesRemaining -= (long) seek;
                                            long timeRemaining = (long) (totalBytesRemaining / averageVerifySpeed);
                                            publishProgress(new DownloadProgressInfo(totalCompressedLength, totalCompressedLength - totalBytesRemaining, timeRemaining, averageVerifySpeed));
                                        }
                                        startTime = currentTime;
                                        if (swd3eDownloaderActivity.this.mCancelValidation) {
                                            publishProgress(new DownloadProgressInfo(totalCompressedLength, totalCompressedLength, 0L, 0.0f));
                                            if (dis2 == null) {
                                                return true;
                                            }
                                            dis2.close();
                                            return true;
                                        }
                                    }
                                    if (crc.getValue() != entry.mCRC32) {
                                        Log.e(Constants.TAG, "CRC does not match for entry: " + entry.mFileName);
                                        Log.e(Constants.TAG, "In file: " + entry.getZipFileName());
                                        publishProgress(new DownloadProgressInfo(totalCompressedLength, totalCompressedLength, 0L, 0.0f));
                                        if (dis2 == null) {
                                            return false;
                                        }
                                        dis2.close();
                                        return false;
                                    }
                                    publishProgress(new DownloadProgressInfo(totalCompressedLength, totalCompressedLength, 0L, 0.0f));
                                    if (dis2 != null) {
                                        dis2.close();
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    dis = dis2;
                                    publishProgress(new DownloadProgressInfo(totalCompressedLength, totalCompressedLength, 0L, 0.0f));
                                    if (dis != null) {
                                        dis.close();
                                    }
                                    throw th;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                            }
                        }
                        i = i2 + 1;
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                    return false;
                }
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.os.AsyncTask
            public void onProgressUpdate(DownloadProgressInfo... values) {
                swd3eDownloaderActivity.this.onDownloadProgress(values[0]);
                super.onProgressUpdate((Object[]) values);
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.os.AsyncTask
            public void onPostExecute(Boolean result) {
                if (result.booleanValue()) {
                    swd3eDownloaderActivity.this.mDashboard.setVisibility(0);
                    swd3eDownloaderActivity.this.mCellMessage.setVisibility(8);
                    swd3eDownloaderActivity.this.mStatusText.setText(R.string.text_validation_complete);
                    swd3eDownloaderActivity.this.mPauseButton.setOnClickListener(new View.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.1.2
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            if (!swd3eDownloaderActivity.this.mCancelValidation) {
                                jnihelp.APKX = swd3eDownloaderActivity.this.GetAPKXPath();
                                jnihelp.setSettings();
                            }
                            swd3eDownloaderActivity.this.finish();
                            swd3eDownloaderActivity.this.finish();
                        }
                    });
                    swd3eDownloaderActivity.this.mPauseButton.setText(android.R.string.ok);
                    swd3eDownloaderActivity.this.mPauseButton.setVisibility(0);
                } else {
                    swd3eDownloaderActivity.this.mDashboard.setVisibility(0);
                    swd3eDownloaderActivity.this.mCellMessage.setVisibility(8);
                    swd3eDownloaderActivity.this.mStatusText.setText(R.string.text_validation_failed);
                    swd3eDownloaderActivity.this.mPauseButton.setOnClickListener(new View.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.1.3
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            String obb = swd3eDownloaderActivity.this.GetAPKXPath();
                            File apkx = new File(obb);
                            apkx.delete();
                            swd3eDownloaderActivity.this.finish();
                            swd3eDownloaderActivity.this.finish();
                        }
                    });
                    swd3eDownloaderActivity.this.mPauseButton.setText(android.R.string.cancel);
                    swd3eDownloaderActivity.this.mPauseButton.setVisibility(0);
                }
                super.onPostExecute(result);
            }
        };
        validationTask.execute(new Object());
    }

    private void initializeDownloadUI() {
        this.mDownloaderClientStub = DownloaderClientMarshaller.CreateStub(this, swd3eDownloaderService.class);
        setContentView(R.layout.download);
        this.mPB = (ProgressBar) findViewById(R.id.progressBar);
        this.mStatusText = (TextView) findViewById(R.id.statusText);
        this.mProgressFraction = (TextView) findViewById(R.id.progressAsFraction);
        this.mProgressPercent = (TextView) findViewById(R.id.progressAsPercentage);
        this.mAverageSpeed = (TextView) findViewById(R.id.progressAverageSpeed);
        this.mTimeRemaining = (TextView) findViewById(R.id.progressTimeRemaining);
        this.mDashboard = findViewById(R.id.downloaderDashboard);
        this.mCellMessage = findViewById(R.id.approveCellular);
        this.mPauseButton = (Button) findViewById(R.id.pauseButton);
        this.mWiFiSettingsButton = (Button) findViewById(R.id.wifiSettingsButton);
        if (this.isUnzipMode) {
            this.mPauseButton.setText(R.string.text_button_install);
            this.mProgressFraction.setVisibility(8);
            this.mPB.setVisibility(8);
            this.mProgressPercent.setVisibility(8);
            this.mPauseButton.setVisibility(8);
        }
        if (StartActivity.forAD360) {
            this.mPauseButton.setVisibility(8);
        }
        this.mPauseButton.setOnClickListener(new View.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (swd3eDownloaderActivity.this.mStatePaused) {
                    swd3eDownloaderActivity.this.mRemoteService.requestContinueDownload();
                } else {
                    swd3eDownloaderActivity.this.mRemoteService.requestPauseDownload();
                }
                swd3eDownloaderActivity.this.setButtonPausedState(!swd3eDownloaderActivity.this.mStatePaused);
            }
        });
        this.mWiFiSettingsButton.setOnClickListener(new View.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View v) {
                swd3eDownloaderActivity.this.startActivity(new Intent("android.settings.WIFI_SETTINGS"));
            }
        });
        Button resumeOnCell = (Button) findViewById(R.id.resumeOverCellular);
        resumeOnCell.setOnClickListener(new View.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                swd3eDownloaderActivity.this.mRemoteService.setDownloadFlags(1);
                swd3eDownloaderActivity.this.mRemoteService.requestContinueDownload();
                swd3eDownloaderActivity.this.mCellMessage.setVisibility(8);
            }
        });
    }

    public void showAleartDialog(String msg) {
        new AlertDialog.Builder(this).setTitle(R.string.text_error).setCancelable(false).setMessage(msg).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int which) {
                swd3eDownloaderActivity.this.gohome();
            }
        }).setIcon(android.R.drawable.ic_dialog_alert).show();
    }

    public AlertDialog getMutiItemDialog(String title, String[] items) {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(title).setItems(items, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.6
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int which) {
                dialog.dismiss();
                if (which == 0) {
                    float avaM = jnihelp.megabytesAvailable(new File(swd3eDownloaderActivity.this.getFilesDir().getAbsolutePath()));
                    if (avaM >= swd3eDownloaderActivity.needInstallSize) {
                        swd3eDownloaderActivity.this.unzipLocation = swd3eDownloaderActivity.this.getFilesDir().getAbsolutePath();
                        jnihelp.dataPlace = 0;
                        jnihelp.dataLocation = swd3eDownloaderActivity.this.unzipLocation;
                        jnihelp.setSettings();
                    } else {
                        swd3eDownloaderActivity.this.showAleartDialog((String) swd3eDownloaderActivity.this.getResources().getText(R.string.text_dialog_install_AvailableInsufficient));
                        return;
                    }
                } else {
                    ArrayList<String> sdpaths = jnihelp.getTrueSDCardPath(0.0f, false, true);
                    swd3eDownloaderActivity.this.unzipLocation = sdpaths.get(which - 1);
                    float avaM2 = jnihelp.megabytesAvailable(new File(swd3eDownloaderActivity.this.unzipLocation));
                    if (avaM2 >= swd3eDownloaderActivity.needInstallSize) {
                        jnihelp.dataPlace = 1;
                        File dir = new File(swd3eDownloaderActivity.this.unzipLocation);
                        if (!dir.exists() && !dir.mkdirs()) {
                            Log.i("tag", "could not create dir " + swd3eDownloaderActivity.this.unzipLocation);
                            swd3eDownloaderActivity.this.unzipLocation = swd3eDownloaderActivity.this.getFilesDir().getAbsolutePath();
                            jnihelp.dataPlace = 0;
                        }
                        jnihelp.dataLocation = swd3eDownloaderActivity.this.unzipLocation;
                        jnihelp.setSettings();
                    } else {
                        swd3eDownloaderActivity.this.showAleartDialog((String) swd3eDownloaderActivity.this.getResources().getText(R.string.text_dialog_install_AvailableInsufficient));
                        swd3eDownloaderActivity.this.mutiItemDialog.show();
                        return;
                    }
                }
                new UnZipTask(swd3eDownloaderActivity.this, null).execute(swd3eDownloaderActivity.this.zipFile, swd3eDownloaderActivity.this.unzipLocation);
            }
        });
        return builder.create();
    }

    public void deleteOldGameData(String destpath) throws IOException {
        File dest = new File(destpath);
        if (dest.exists() && dest.isDirectory()) {
            ZipFile zipfile = new ZipFile(this.zipFile);
            Enumeration<? extends ZipEntry> e = zipfile.entries();
            while (e.hasMoreElements()) {
                ZipEntry entry = e.nextElement();
                if (!entry.isDirectory()) {
                    File dest2 = new File(String.valueOf(destpath) + entry.getName());
                    if (dest2.exists()) {
                        dest2.delete();
                    }
                }
            }
            zipfile.close();
        }
    }

    public void unzip() throws IOException {
        UnZipTask unZipTask = null;
        this.zipFile = GetAPKXPath();
        if (jnihelp.InstalledAPKX > 0) {
            this.unzipLocation = jnihelp.dataLocation;
            if (this.unzipLocation == "") {
                this.unzipLocation = getFilesDir().getAbsolutePath();
            }
            new UnZipTask(this, unZipTask).execute(this.zipFile, this.unzipLocation);
            return;
        }
        ArrayList<String> sdpaths = jnihelp.getTrueSDCardPath(0.0f, false, true);
        for (int i = 0; i < sdpaths.size(); i++) {
            deleteOldGameData(sdpaths.get(i));
        }
        float avaM = jnihelp.megabytesAvailable(new File(getFilesDir().getAbsolutePath()));
        ArrayList<String> sdpaths2 = jnihelp.getTrueSDCardPath(0.0f, true, true);
        if (sdpaths2.size() <= 0) {
            if (avaM >= needInstallSize) {
                this.unzipLocation = getFilesDir().getAbsolutePath();
                new UnZipTask(this, unZipTask).execute(this.zipFile, this.unzipLocation);
                return;
            } else {
                showAleartDialog((String) getResources().getText(R.string.text_dialog_install_AvailableInsufficient));
                return;
            }
        }
        String[] mStringArray = new String[sdpaths2.size() + 1];
        mStringArray[0] = String.valueOf((String) getResources().getText(R.string.text_dialog_install_local)) + " (" + avaM + "M)";
        for (int i2 = 0; i2 < sdpaths2.size(); i2++) {
            mStringArray[i2 + 1] = sdpaths2.get(i2);
        }
        this.mutiItemDialog = getMutiItemDialog((String) getResources().getText(R.string.text_dialog_installtitle), mStringArray);
        this.mutiItemDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void gohome() {
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.HOME");
        intent.setFlags(DriveFile.MODE_READ_ONLY);
        getIntent().setFlags(67108864);
        getIntent().putExtra("EXIT", true);
        startActivity(intent);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void zipfinish() throws IOException {
        String path = GetAPKXPath();
        File fileForOldFile = new File(path);
        jnihelp.InstalledAPKX = xAPKS[0].mFileVersion;
        jnihelp.setSettings();
        if (fileForOldFile.exists()) {
            fileForOldFile.delete();
        }
        Intent intent = new Intent();
        intent.setClass(this, SDLActivity.class);
        startActivity(intent);
        finish();
    }

    @Override // android.app.Activity
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ActivityStackControlUtil.add(this);
        this.context = getApplication();
        jnihelp.getSettings(getApplicationContext());
        initializeDownloadUI();
        getWindow().addFlags(128);
        int efd = expansionFilesDelivered();
        if (efd == 0) {
            try {
                if (StartActivity.forAD360) {
                    String fn = Helpers.getExpansionAPKFileName(this, xAPKS[0].mIsMain, xAPKS[0].mFileVersion);
                    String url = String.valueOf(url360) + fn;
                    String dir = Helpers.generateSaveFileName(this, "");
                    this.ApkxTarget = dir;
                    this.ApkxTargetname = fn;
                    File cache = new File(String.valueOf(dir) + "cache");
                    if (!cache.exists()) {
                        File fld = new File(dir);
                        if (!fld.exists()) {
                            fld.mkdirs();
                        }
                        float avaM = jnihelp.GetmegabytesAvailable(dir);
                        this.ApkxTargetavaM = avaM;
                        if (avaM != 0.0f && avaM < 1600.0f) {
                            String str = (String) getResources().getText(R.string.text_dialog_install_AvailableInsufficient);
                            showAleartDialog(str);
                            return;
                        }
                    }
                    if (!cache.exists()) {
                        new AlertDialog.Builder(this).setTitle(R.string.app_name).setCancelable(false).setMessage(R.string.text_dialog_download360).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.7
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialog, int which) {
                                swd3eDownloaderActivity.this.is360download = true;
                                new DownloadFileAsync(swd3eDownloaderActivity.this, null).execute(String.valueOf(swd3eDownloaderActivity.url360) + swd3eDownloaderActivity.this.ApkxTargetname, swd3eDownloaderActivity.this.ApkxTargetname, swd3eDownloaderActivity.this.ApkxTarget);
                            }
                        }).setNegativeButton(android.R.string.cancel, new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.8
                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialog, int which) {
                                swd3eDownloaderActivity.this.gohome();
                            }
                        }).setIcon(android.R.drawable.ic_dialog_alert).show();
                        return;
                    }
                    if (cache.length() >= this.apkxSize) {
                        cache.renameTo(new File(String.valueOf(dir) + fn));
                        finish();
                        return;
                    } else {
                        if (!this.is360download) {
                            this.is360download = true;
                            new DownloadFileAsync(this, null).execute(url, fn, dir);
                            return;
                        }
                        return;
                    }
                }
                Intent launchIntent = getIntent();
                Intent intentToLaunchThisActivityFromNotification = new Intent(this, getClass());
                intentToLaunchThisActivityFromNotification.setFlags(335544320);
                intentToLaunchThisActivityFromNotification.setAction(launchIntent.getAction());
                if (launchIntent.getCategories() != null) {
                    for (String category : launchIntent.getCategories()) {
                        intentToLaunchThisActivityFromNotification.addCategory(category);
                    }
                }
                PendingIntent pendingIntent = PendingIntent.getActivity(this, 0, intentToLaunchThisActivityFromNotification, 134217728);
                int startResult = DownloaderClientMarshaller.startDownloadServiceIfRequired(this, pendingIntent, (Class<?>) swd3eDownloaderService.class);
                if (startResult != 0) {
                    initializeDownloadUI();
                    return;
                } else {
                    if (CheckAPKXisUnpack()) {
                        Intent intent = new Intent();
                        intent.setClass(this, SDLActivity.class);
                        startActivity(intent);
                        finish();
                        return;
                    }
                    return;
                }
            } catch (PackageManager.NameNotFoundException e) {
                Log.e(LOG_TAG, "Cannot find own package! MAYDAY!");
                e.printStackTrace();
                return;
            }
        }
        String APKXfile = GetAPKXPath();
        if (!jnihelp.APKX.equals(APKXfile)) {
            validateXAPKZipFiles();
            return;
        }
        jnihelp.APKX_Open();
        Intent intent2 = new Intent();
        intent2.setClass(this, SDLActivity.class);
        startActivity(intent2);
        finish();
    }

    @Override // android.app.Activity
    protected void onStart() {
        if (this.mDownloaderClientStub != null) {
            this.mDownloaderClientStub.connect(this);
        }
        super.onStart();
    }

    @Override // android.app.Activity
    protected void onStop() {
        if (this.mDownloaderClientStub != null) {
            this.mDownloaderClientStub.disconnect(this);
        }
        super.onStop();
    }

    @Override // android.app.Activity
    public void onResume() {
        Log.d("swd3edownload", "onResume");
        super.onResume();
        if (this.is360download && dTask == null) {
            dTask = new DownloadFileAsync(this, null);
            dTask.execute(String.valueOf(url360) + this.ApkxTargetname, this.ApkxTargetname, this.ApkxTarget);
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        Log.d("swd3edownload", "onPause");
        if (this.is360download && dTask != null && dTask.isInProgress) {
            dTask.closeDialog();
        }
    }

    @Override // com.google.android.vending.expansion.downloader.IDownloaderClient
    public void onServiceConnected(Messenger m) {
        this.mRemoteService = DownloaderServiceMarshaller.CreateProxy(m);
        this.mRemoteService.onClientUpdated(this.mDownloaderClientStub.getMessenger());
    }

    @Override // com.google.android.vending.expansion.downloader.IDownloaderClient
    public void onDownloadStateChanged(int newState) {
        boolean paused;
        boolean indeterminate;
        setState(newState);
        boolean showDashboard = true;
        boolean showCellMessage = false;
        switch (newState) {
            case 1:
                paused = false;
                indeterminate = true;
                break;
            case 2:
            case 3:
                showDashboard = true;
                paused = false;
                indeterminate = true;
                break;
            case 4:
                paused = false;
                showDashboard = true;
                indeterminate = false;
                break;
            case 5:
                validateXAPKZipFiles();
                return;
            case 6:
            case 10:
            case 11:
            case 13:
            case IDownloaderClient.STATE_FAILED_SDCARD_FULL /* 17 */:
            default:
                paused = true;
                indeterminate = true;
                showDashboard = true;
                break;
            case 7:
                paused = true;
                indeterminate = false;
                break;
            case 8:
                Log.e(LOG_TAG, "STATE PAUSED WIFI DISABLED NEED CELLULAR PERMISSION");
                showDashboard = false;
                paused = true;
                indeterminate = false;
                showCellMessage = true;
                break;
            case 9:
                Log.e(LOG_TAG, "STATE PAUSED NEED CELLULAR PERMISSION");
                showDashboard = false;
                paused = true;
                indeterminate = false;
                showCellMessage = true;
                break;
            case 12:
            case 14:
                Log.e(LOG_TAG, "STATE PAUSED SDCARD UNAVAILABLE");
                paused = true;
                indeterminate = false;
                break;
            case 15:
                Log.e(LOG_TAG, "STATE FAILED UNLICENSED");
                paused = true;
                showDashboard = false;
                indeterminate = false;
                break;
            case 16:
                Log.e(LOG_TAG, "STATE FAILED FETCHING URL");
                paused = true;
                showDashboard = false;
                indeterminate = false;
                break;
            case IDownloaderClient.STATE_FAILED_CANCELED /* 18 */:
                Log.e(LOG_TAG, "STATE FAILED CANCELED");
                paused = true;
                showDashboard = false;
                indeterminate = false;
                break;
            case 19:
                Log.e(LOG_TAG, "STATE FAILED");
                paused = true;
                showDashboard = false;
                indeterminate = false;
                setState(R.string.text_validation_failed);
                break;
        }
        int newDashboardVisibility = showDashboard ? 0 : 8;
        if (this.mDashboard.getVisibility() != newDashboardVisibility) {
            this.mDashboard.setVisibility(newDashboardVisibility);
        }
        int cellMessageVisibility = showCellMessage ? 0 : 8;
        if (this.mCellMessage.getVisibility() != cellMessageVisibility) {
            this.mCellMessage.setVisibility(cellMessageVisibility);
        }
        this.mPB.setIndeterminate(indeterminate);
        setButtonPausedState(paused);
    }

    @Override // com.google.android.vending.expansion.downloader.IDownloaderClient
    public void onDownloadProgress(DownloadProgressInfo progress) {
        this.mAverageSpeed.setText(getString(R.string.kilobytes_per_second, new Object[]{Helpers.getSpeedString(progress.mCurrentSpeed)}));
        this.mTimeRemaining.setText(getString(R.string.time_remaining, new Object[]{Helpers.getTimeRemaining(progress.mTimeRemaining)}));
        progress.mOverallTotal = progress.mOverallTotal;
        this.mPB.setMax((int) (progress.mOverallTotal >> 8));
        this.mPB.setProgress((int) (progress.mOverallProgress >> 8));
        this.mProgressPercent.setText(String.valueOf(Long.toString((progress.mOverallProgress * 100) / progress.mOverallTotal)) + "%");
        this.mProgressFraction.setText(Helpers.getDownloadProgressString(progress.mOverallProgress, progress.mOverallTotal));
    }

    private class UnZipTask extends AsyncTask<String, Integer, Boolean> {
        ProgressDialog dailog;
        public boolean hasError;

        private UnZipTask() {
            this.hasError = false;
        }

        /* synthetic */ UnZipTask(swd3eDownloaderActivity swd3edownloaderactivity, UnZipTask unZipTask) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public Boolean doInBackground(String... params) {
            String filePath = params[0];
            String destinationPath = params[1];
            File archive = new File(filePath);
            try {
                ZipFile zipfile = new ZipFile(archive);
                int total = zipfile.size();
                int count = 0;
                this.dailog.setMax(total);
                Enumeration<? extends ZipEntry> e = zipfile.entries();
                while (e.hasMoreElements()) {
                    ZipEntry entry = e.nextElement();
                    unzipEntry(zipfile, entry, destinationPath);
                    count++;
                    publishProgress(Integer.valueOf(count));
                }
                return true;
            } catch (Exception e2) {
                Log.e(swd3eDownloaderActivity.LOG_TAG, "Cannot unzip file! " + e2.getMessage());
                swd3eDownloaderActivity.this.showAleartDialog((String) swd3eDownloaderActivity.this.getResources().getText(R.string.text_error_Unablewritedevice));
                this.hasError = true;
                return false;
            }
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            this.dailog = new ProgressDialog(swd3eDownloaderActivity.this);
            this.dailog.setProgressStyle(1);
            this.dailog.setTitle(swd3eDownloaderActivity.this.getResources().getString(R.string.app_name));
            this.dailog.setMessage(String.valueOf(swd3eDownloaderActivity.this.getResources().getString(R.string.text_ststus_install)) + " " + swd3eDownloaderActivity.this.getResources().getString(R.string.text_dialog_sdwarring));
            this.dailog.setMax(100);
            this.dailog.setCancelable(false);
            this.dailog.show();
            super.onPreExecute();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(Boolean result) {
            this.dailog.dismiss();
            if (this.hasError) {
                swd3eDownloaderActivity.this.gohome();
                return;
            }
            try {
                swd3eDownloaderActivity.this.zipfinish();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onProgressUpdate(Integer... progresses) {
            this.dailog.setProgress(progresses[0].intValue());
            super.onProgressUpdate((Object[]) progresses);
        }

        private long copy(InputStream input, OutputStream output) throws IOException {
            byte[] buffer = new byte[8192];
            long count = 0;
            while (true) {
                int n = input.read(buffer);
                if (-1 != n) {
                    output.write(buffer, 0, n);
                    count += (long) n;
                } else {
                    return count;
                }
            }
        }

        /* JADX WARN: Bottom block not found for handler: all -> 0x007b */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        private void unzipEntry(ZipFile zipfile, ZipEntry entry, String outputDir) throws IOException {
            if (entry.isDirectory()) {
                createDir(new File(outputDir, entry.getName()));
                return;
            }
            File outputFile = new File(outputDir, entry.getName());
            if (!outputFile.getParentFile().exists()) {
                createDir(outputFile.getParentFile());
            }
            Log.v("", "Extracting: " + entry);
            BufferedInputStream inputStream = new BufferedInputStream(zipfile.getInputStream(entry));
            BufferedOutputStream outputStream = new BufferedOutputStream(new FileOutputStream(outputFile));
            try {
                copy(inputStream, outputStream);
                outputStream.flush();
                outputStream.close();
                inputStream.close();
            } catch (IOException e) {
                throw new RuntimeException("write error ! : " + e.getMessage());
            }
        }

        private void createDir(File dir) {
            if (!dir.exists() && !dir.mkdirs()) {
                throw new RuntimeException("Can not create dir " + dir);
            }
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.mCancelValidation = true;
        super.onDestroy();
        ActivityStackControlUtil.remove(this);
    }

    private class DownloadFileAsync extends AsyncTask<String, String, String> {
        private String ErrString;
        private SharedPreferences.Editor PE;
        public String TargetDir;
        public String TargetName;
        public String TargetPath;
        public ProgressDialog dailog;
        private DownloadManager downloadManager;
        private int download_bytes;
        private long downloadid;
        private boolean isError;
        protected boolean isInProgress;
        private long myDownloadReference;
        BroadcastReceiver receiver;
        private SharedPreferences settings;

        private DownloadFileAsync() {
            this.dailog = null;
            this.ErrString = "";
            this.isInProgress = false;
            this.isError = false;
            this.myDownloadReference = -1L;
            this.downloadid = -1L;
            this.download_bytes = 0;
        }

        /* synthetic */ DownloadFileAsync(swd3eDownloaderActivity swd3edownloaderactivity, DownloadFileAsync downloadFileAsync) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        public void queryDownloadStatus() {
            DownloadManager.Query query = new DownloadManager.Query();
            query.setFilterById(this.downloadid);
            Cursor c = this.downloadManager.query(query);
            if (c.moveToFirst()) {
                int status = c.getInt(c.getColumnIndex("status"));
                this.download_bytes = c.getInt(c.getColumnIndex(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));
                Log.v("swd3edownload", "bytes = " + this.download_bytes);
                switch (status) {
                    case 1:
                        Log.v("swd3edownload", "STATUS_PENDING");
                        Log.v("swd3edownload", "STATUS_RUNNING");
                        break;
                    case 2:
                        Log.v("swd3edownload", "STATUS_RUNNING");
                        break;
                    case 4:
                        Log.v("swd3edownload", "STATUS_PAUSED");
                        Log.v("swd3edownload", "STATUS_PENDING");
                        Log.v("swd3edownload", "STATUS_RUNNING");
                        break;
                    case 8:
                        Log.v("swd3edownload", "下载完成");
                        this.downloadid = -1L;
                        this.settings = swd3eDownloaderActivity.this.context.getSharedPreferences(jnihelp.GameID, 0);
                        this.PE = this.settings.edit();
                        this.PE.putLong("downloadid", this.downloadid).commit();
                        break;
                    case 16:
                        Log.v("swd3edownload", "STATUS_FAILED " + this.TargetPath);
                        this.isError = true;
                        this.ErrString = swd3eDownloaderActivity.this.getString(R.string.text_error_downloaderror);
                        break;
                }
            }
            c.close();
        }

        protected void startdownload() {
            Log.d("swd3edownload", "startdownload");
            File targetfile = new File(String.valueOf(swd3eDownloaderActivity.this.ApkxTarget) + "cache");
            this.settings = swd3eDownloaderActivity.this.context.getSharedPreferences(jnihelp.GameID, 0);
            this.PE = this.settings.edit();
            this.downloadManager = new DownloadManager(swd3eDownloaderActivity.this.getContentResolver(), swd3eDownloaderActivity.this.getPackageName());
            this.downloadid = this.settings.getLong("downloadid", 0L);
            if (this.downloadid > 0) {
                Log.d("swd3edownload", "downloadid " + this.downloadid);
                DownloadManager.Query query = new DownloadManager.Query();
                query.setFilterById(this.downloadid);
                Cursor c = this.downloadManager.query(query);
                if (c.moveToFirst()) {
                    int status = c.getInt(c.getColumnIndex("status"));
                    if (status != 16) {
                        BroadcastReceiver receiver = new BroadcastReceiver() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.DownloadFileAsync.1
                            @Override // android.content.BroadcastReceiver
                            public void onReceive(Context context, Intent intent) {
                                DownloadFileAsync.this.queryDownloadStatus();
                            }
                        };
                        IntentFilter filter = new IntentFilter(DownloadManager.ACTION_DOWNLOAD_COMPLETE);
                        swd3eDownloaderActivity.this.registerReceiver(receiver, filter);
                        c.close();
                        return;
                    }
                }
                c.close();
            }
            if (targetfile.exists()) {
                targetfile.deleteOnExit();
            }
            Uri uri = Uri.parse(String.valueOf(swd3eDownloaderActivity.url360) + swd3eDownloaderActivity.this.ApkxTargetname);
            DownloadManager.Request request = new DownloadManager.Request(uri);
            CharSequence title = (String) swd3eDownloaderActivity.this.context.getResources().getText(R.string.app_name);
            request.setTitle(title);
            request.setDescription(((Object) title) + " obb file.");
            request.setVisibleInDownloadsUi(true);
            Log.d("swd3edownload", "start new download" + targetfile);
            request.setDestinationUri(Uri.fromFile(targetfile));
            IntentFilter filter2 = new IntentFilter(DownloadManager.ACTION_DOWNLOAD_COMPLETE);
            this.downloadid = this.downloadManager.enqueue(request);
            this.PE.putLong("downloadid", this.downloadid).commit();
            Log.d("swd3edownload", "new downloadid " + this.downloadid);
            this.receiver = new BroadcastReceiver() { // from class: com.softstar.swd3e.swd3eDownloaderActivity.DownloadFileAsync.2
                @Override // android.content.BroadcastReceiver
                public void onReceive(Context context, Intent intent) {
                    DownloadFileAsync.this.queryDownloadStatus();
                }
            };
            swd3eDownloaderActivity.this.registerReceiver(this.receiver, filter2);
        }

        protected void showDialog() {
            if (this.dailog == null) {
                this.dailog = new ProgressDialog(swd3eDownloaderActivity.this);
                this.dailog.setProgressStyle(1);
                this.dailog.setTitle(swd3eDownloaderActivity.this.getResources().getString(R.string.app_name));
                String msg = String.valueOf(swd3eDownloaderActivity.this.getResources().getString(R.string.text_ststus_install)) + " " + swd3eDownloaderActivity.this.getResources().getString(R.string.text_dialog_sdwarring);
                this.dailog.setMessage(msg);
                this.dailog.setMax(100);
                this.dailog.setCancelable(false);
                this.dailog.show();
            }
        }

        protected void closeDialog() {
            if (this.dailog != null) {
                this.dailog.dismiss();
            }
            this.dailog = null;
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
            this.isInProgress = true;
            showDialog();
            startdownload();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... aurl) {
            this.TargetDir = aurl[2];
            this.TargetName = aurl[1];
            this.TargetPath = String.valueOf(this.TargetDir) + "cache";
            if (!swd3eDownloaderActivity.this.isDoing) {
                swd3eDownloaderActivity.this.isDoing = true;
                Log.d("swd3eDownload", "doInBackground");
                this.dailog.setMax((int) swd3eDownloaderActivity.this.apkxSize);
                while (this.download_bytes < swd3eDownloaderActivity.this.apkxSize && !this.isError && this.downloadid != -1) {
                    try {
                        this.downloadid = this.settings.getLong("downloadid", 0L);
                        if (this.downloadid >= 1) {
                            DownloadManager.Query query = new DownloadManager.Query();
                            query.setFilterById(this.downloadid);
                            Cursor c = this.downloadManager.query(query);
                            if (c.moveToFirst()) {
                                c.getInt(c.getColumnIndex("status"));
                                this.download_bytes = c.getInt(c.getColumnIndex(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR));
                                publishProgress(new StringBuilder().append(this.download_bytes).toString());
                                c.close();
                            }
                            try {
                                Thread.sleep(1000L);
                            } catch (InterruptedException e) {
                                e.printStackTrace();
                            }
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
                if (!this.isError) {
                    try {
                        Thread.sleep(1000L);
                    } catch (InterruptedException e3) {
                        e3.printStackTrace();
                    }
                }
                swd3eDownloaderActivity.this.is360download = false;
                swd3eDownloaderActivity.this.isDoing = false;
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onProgressUpdate(String... progress) {
            this.dailog.setProgress(Integer.parseInt(progress[0]));
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(String unused) {
            this.isInProgress = false;
            if (this.isError) {
                closeDialog();
                swd3eDownloaderActivity.this.showAleartDialog(this.ErrString);
                return;
            }
            File targetfile = new File(this.TargetPath);
            if (targetfile.exists()) {
                if (targetfile.length() < swd3eDownloaderActivity.this.apkxSize) {
                    swd3eDownloaderActivity.this.gohome();
                } else {
                    int count = 0;
                    while (!targetfile.renameTo(new File(String.valueOf(this.TargetDir) + this.TargetName))) {
                        count++;
                        if (count > 5) {
                            swd3eDownloaderActivity.this.showAleartDialog("Other error 1.");
                            return;
                        } else {
                            try {
                                Thread.sleep(1000L);
                            } catch (InterruptedException e) {
                                e.printStackTrace();
                            }
                        }
                    }
                    closeDialog();
                    swd3eDownloaderActivity.this.validateXAPKZipFiles();
                    return;
                }
            }
            if (!new File(String.valueOf(this.TargetDir) + this.TargetName).exists()) {
                swd3eDownloaderActivity.this.gohome();
            } else {
                closeDialog();
                swd3eDownloaderActivity.this.validateXAPKZipFiles();
            }
        }
    }
}
