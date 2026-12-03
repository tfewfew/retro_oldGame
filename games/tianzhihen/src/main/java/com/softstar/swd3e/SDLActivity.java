package com.softstar.swd3e;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.media.AudioManager;
import android.media.AudioTrack;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.SparseArray;
import android.view.Gravity;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.retrooldgame.engines.androidruntimes.GameInput;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class SDLActivity extends Activity {
    static final int COMMAND_CHANGE_TITLE = 1;
    static final int COMMAND_SET_KEEP_SCREEN_ON = 5;
    static final int COMMAND_TEXTEDIT_HIDE = 3;
    static final int COMMAND_UNUSED = 2;
    protected static final int COMMAND_USER = 32768;
    private static final String GameID = "SWD3E";
    private static final String TAG = "SDL";
    public static Activity activity;
    public static AudioManager audioManager;
    protected static AudioTrack mAudioTrack;
    public static boolean mBrokenLibraries;
    public static boolean mExitCalledFromJava;
    public static boolean mHasFocus;
    public static boolean mIsPaused;
    public static boolean mIsSurfaceReady;
    protected static SDLJoystickHandler mJoystickHandler;
    protected static ViewGroup mLayout;
    protected static Thread mSDLThread;
    protected static SDLActivity mSingleton;
    public static SDLSurface mSurface;
    protected static View mTextEdit;
    public static DisplayMetrics metrics;
    public static int volume;
    public int ringerMode;
    Handler commandHandler = new SDLCommandHandler();
    protected final int[] messageboxSelection = new int[1];
    protected int dialogs = 0;

    public static native void BackPressed();

    public static native void SetSoundVolume(int i);

    public static native int SoundVolumeCtrlDown();

    public static native int SoundVolumeCtrlUp();

    public static native void definit(Context context);

    public static native int nativeAddJoystick(int i, String str, int i2, int i3, int i4, int i5, int i6);

    public static native void nativeFlipBuffers();

    public static native String nativeGetHint(String str);

    public static native int nativeInit(Object obj);

    public static native void nativeLowMemory();

    public static native void nativePause();

    public static native void nativeQuit();

    public static native int nativeRemoveJoystick(int i);

    public static native void nativeResume();

    public static native void onNativeAccel(float f, float f2, float f3);

    public static native void onNativeHat(int i, int i2, int i3, int i4);

    public static native void onNativeJoy(int i, int i2, float f);

    public static native void onNativeKeyDown(int i);

    public static native void onNativeKeyUp(int i);

    public static native void onNativeKeyboardFocusLost();

    public static native int onNativePadDown(int i, int i2);

    public static native int onNativePadUp(int i, int i2);

    public static native void onNativeResize(int i, int i2, int i3, float f);

    public static native void onNativeSurfaceChanged();

    public static native void onNativeSurfaceDestroyed();

    public static native void onNativeTouch(int i, int i2, int i3, float f, float f2, float f3);

    public void loadLibraries() {
        GameRuntime.load(this);
    }

    protected String[] getArguments() {
        return new String[0];
    }

    public static void initialize() {
        mSingleton = null;
        mSurface = null;
        mTextEdit = null;
        mLayout = null;
        mJoystickHandler = null;
        mSDLThread = null;
        mAudioTrack = null;
        mExitCalledFromJava = false;
        mBrokenLibraries = false;
        mIsPaused = false;
        mIsSurfaceReady = false;
        mHasFocus = true;
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ActivityStackControlUtil.add(this);
        initialize();
        mSingleton = this;
        activity = this;
        jnihelp.getSettings(this);
        try {
            jnihelp.APKX_Open();
        } catch (IOException error) {
            mBrokenLibraries = true;
            Log.e(TAG, "Unable to open the game OBB", error);
            new AlertDialog.Builder(this)
                    .setTitle(R.string.text_error)
                    .setMessage(R.string.obb_invalid)
                    .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                    .setOnCancelListener(dialog -> finish())
                    .show();
            return;
        }
        String errorMsgBrokenLib = "";
        try {
            loadLibraries();
        } catch (Exception e) {
            System.err.println(e.getMessage());
            mBrokenLibraries = true;
            errorMsgBrokenLib = e.getMessage();
        } catch (UnsatisfiedLinkError e2) {
            System.err.println(e2.getMessage());
            mBrokenLibraries = true;
            errorMsgBrokenLib = e2.getMessage();
        }
        if (mBrokenLibraries) {
            AlertDialog.Builder dlgAlert = new AlertDialog.Builder(this);
            dlgAlert.setMessage("An error occurred while trying to start the application. Please try again and/or reinstall." + System.getProperty("line.separator") + System.getProperty("line.separator") + "Error: " + errorMsgBrokenLib);
            dlgAlert.setTitle("SDL Error");
            dlgAlert.setPositiveButton("Exit", new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.SDLActivity.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialog, int id) {
                    SDLActivity.mSingleton.finish();
                }
            });
            dlgAlert.setCancelable(false);
            dlgAlert.create().show();
            return;
        }
        jnihelp.init(this);
        audioManager = (AudioManager) getSystemService("audio");
        this.ringerMode = audioManager.getRingerMode();
        volume = audioManager.getStreamVolume(3);
        SetSoundVolume(volume);
        mSurface = new SDLSurface(getApplication());
        if (Build.VERSION.SDK_INT >= 12) {
            mJoystickHandler = new SDLJoystickHandler_API12();
        } else {
            mJoystickHandler = new SDLJoystickHandler();
        }
        requestWindowFeature(1);
        getWindow().setFlags(1024, 1024);
        metrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(metrics);
        FrameLayout gameLayout = new FrameLayout(this);
        gameLayout.setBackgroundResource(R.drawable.background);
        mLayout = gameLayout;
        int height = metrics.heightPixels;
        int width = (int) (640.0f * (height / 480.0f));
        FrameLayout.LayoutParams surfaceLayout = new FrameLayout.LayoutParams(
                width, height, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        gameLayout.addView(mSurface, surfaceLayout);
        setContentView(gameLayout);
        getWindow().addFlags(128);
    }

    @Override // android.app.Activity
    protected void onPause() {
        Log.v(TAG, "onPause()");
        super.onPause();
        if (!mBrokenLibraries) {
            jnihelp.setSettings();
            handlePause();
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        Log.v(TAG, "onResume()");
        super.onResume();
        if (!mBrokenLibraries) {
            handleResume();
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        Log.v(TAG, "onWindowFocusChanged(): " + hasFocus);
        if (!mBrokenLibraries) {
            mHasFocus = hasFocus;
            if (hasFocus) {
                handleResume();
            } else {
                handlePause();
            }
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onLowMemory() {
        Log.v(TAG, "onLowMemory()");
        super.onLowMemory();
        if (!mBrokenLibraries) {
            nativeLowMemory();
        }
    }

    static void openExitDialog(int typ) {
        if (typ != 1 || Build.VERSION.SDK_INT >= 17) {
            AlertDialog alertDialog = new AlertDialog.Builder(getContext()).create();
            if (typ == 0) {
                alertDialog.setMessage(getContext().getResources().getString(R.string.text_Quit));
            } else if (typ == 1) {
                alertDialog.setMessage(getContext().getResources().getString(R.string.text_Quit2));
            }
            if (typ == 1) {
                alertDialog.setButton(-1, getContext().getResources().getString(android.R.string.yes), new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.SDLActivity.3
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialog, int id) {
                        dialog.dismiss();
                        ActivityStackControlUtil.finishProgram();
                    }
                });
            } else if (typ == 0) {
                alertDialog.setButton(-1, getContext().getResources().getString(android.R.string.yes), new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.SDLActivity.4
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialog, int id) {
                        dialog.dismiss();
                        ActivityStackControlUtil.finishProgram();
                    }
                });
            }
            alertDialog.setButton(-2, getContext().getResources().getString(android.R.string.no), new DialogInterface.OnClickListener() { // from class: com.softstar.swd3e.SDLActivity.5
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialog, int id) {
                    dialog.dismiss();
                }
            });
            alertDialog.setOnKeyListener((dialog, key, event) -> {
                if (key != KeyEvent.KEYCODE_SPACE && key != KeyEvent.KEYCODE_CTRL_RIGHT) {
                    return false;
                }
                if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) {
                    alertDialog.getButton(key == KeyEvent.KEYCODE_SPACE
                            ? DialogInterface.BUTTON_POSITIVE : DialogInterface.BUTTON_NEGATIVE).performClick();
                }
                return true;
            });
            alertDialog.show();
            GameInput.install(alertDialog.getWindow(),
                    mSingleton.getIntent().getIntArrayExtra(GameInput.EXTRA_BINDINGS));
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        Log.v(TAG, "onBackPressed()");
        if (!mBrokenLibraries) {
            if (jnihelp.lastGameMode == 0 || jnihelp.lastGameMode == 1) {
                openExitDialog(0);
            } else if ((jnihelp.lastGameMode >= 5 && jnihelp.lastGameMode <= 7) || jnihelp.lastGameMode >= 9) {
                openExitDialog(1);
            } else {
                BackPressed();
            }
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        Log.v(TAG, "onDestroy()");
        ActivityStackControlUtil.remove(this);
        if (!mBrokenLibraries) {
            mExitCalledFromJava = true;
            nativeQuit();
            if (mSDLThread != null) {
                try {
                    mSDLThread.join();
                } catch (InterruptedException error) {
                    Thread.currentThread().interrupt();
                    Log.w(TAG, "Interrupted while stopping the game thread", error);
                }
                mSDLThread = null;
            }
        }
        jnihelp.APKX_Close();
        super.onDestroy();
        initialize();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent event) {
        int keyCode;
        if (mBrokenLibraries || (keyCode = event.getKeyCode()) == 25 || keyCode == 24 || keyCode == 27 || keyCode == 168 || keyCode == 169) {
            return false;
        }
        return super.dispatchKeyEvent(event);
    }

    public static void handlePause() {
        if (!mIsPaused && mIsSurfaceReady) {
            mSurface.resetGameInput();
            mIsPaused = true;
            nativePause();
            mSurface.enableSensor(1, false);
        }
    }

    public static void handleResume() {
        if (mIsPaused && mIsSurfaceReady && mHasFocus) {
            mIsPaused = false;
            nativeResume();
            mSurface.handleResume();
        }
    }

    public static void handleNativeExit() {
        mSDLThread = null;
        mSingleton.finish();
    }

    protected boolean onUnhandledMessage(int command, Object param) {
        return false;
    }

    protected static class SDLCommandHandler extends Handler {
        protected SDLCommandHandler() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message msg) {
            Context context = SDLActivity.getContext();
            if (context == null) {
                Log.e(SDLActivity.TAG, "error handling message, getContext() returned null");
            }
            switch (msg.arg1) {
                case 1:
                    if (context instanceof Activity) {
                        ((Activity) context).setTitle((String) msg.obj);
                    } else {
                        Log.e(SDLActivity.TAG, "error handling message, getContext() returned no Activity");
                    }
                    break;
                case 2:
                case 4:
                default:
                    if ((context instanceof SDLActivity) && !((SDLActivity) context).onUnhandledMessage(msg.arg1, msg.obj)) {
                        Log.e(SDLActivity.TAG, "error handling message, command is " + msg.arg1);
                        break;
                    }
                    break;
                case 3:
                    if (SDLActivity.mTextEdit != null) {
                        SDLActivity.mTextEdit.setVisibility(8);
                        InputMethodManager imm = (InputMethodManager) context.getSystemService("input_method");
                        imm.hideSoftInputFromWindow(SDLActivity.mTextEdit.getWindowToken(), 0);
                    }
                    break;
                case 5:
                    Window window = ((Activity) context).getWindow();
                    if (window != null) {
                        if ((msg.obj instanceof Integer) && ((Integer) msg.obj).intValue() != 0) {
                            window.addFlags(128);
                        } else {
                            window.clearFlags(128);
                        }
                    }
                    break;
            }
        }
    }

    boolean sendCommand(int command, Object data) {
        Message msg = this.commandHandler.obtainMessage();
        msg.arg1 = command;
        msg.obj = data;
        return this.commandHandler.sendMessage(msg);
    }

    public static void flipBuffers() {
        nativeFlipBuffers();
    }

    public static boolean setActivityTitle(String title) {
        return mSingleton.sendCommand(1, title);
    }

    public static boolean sendMessage(int command, int param) {
        return mSingleton.sendCommand(command, Integer.valueOf(param));
    }

    public static Context getContext() {
        return mSingleton;
    }

    public Object getSystemServiceFromUiThread(final String name) {
        final Object lock = new Object();
        final Object[] results = new Object[2];
        synchronized (lock) {
            runOnUiThread(new Runnable() { // from class: com.softstar.swd3e.SDLActivity.7
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (lock) {
                        results[0] = SDLActivity.this.getSystemService(name);
                        results[1] = Boolean.TRUE;
                        lock.notify();
                    }
                }
            });
            if (results[1] == null) {
                try {
                    lock.wait();
                } catch (InterruptedException ex) {
                    ex.printStackTrace();
                }
            }
        }
        return results[0];
    }

    static class ShowTextInputTask implements Runnable {
        static final int HEIGHT_PADDING = 15;
        public int h;
        public int w;
        public int x;
        public int y;

        public ShowTextInputTask(int x, int y, int w, int h) {
            this.x = x;
            this.y = y;
            this.w = w;
            this.h = h;
        }

        @Override // java.lang.Runnable
        public void run() {
            FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(
                    this.w, this.h + HEIGHT_PADDING, Gravity.TOP | Gravity.LEFT);
            params.leftMargin = this.x;
            params.topMargin = this.y;
            if (SDLActivity.mTextEdit == null) {
                SDLActivity.mTextEdit = new DummyEdit(SDLActivity.getContext());
                SDLActivity.mLayout.addView(SDLActivity.mTextEdit, params);
            } else {
                SDLActivity.mTextEdit.setLayoutParams(params);
            }
            SDLActivity.mTextEdit.setVisibility(0);
            SDLActivity.mTextEdit.requestFocus();
            InputMethodManager imm = (InputMethodManager) SDLActivity.getContext().getSystemService("input_method");
            imm.showSoftInput(SDLActivity.mTextEdit, 0);
        }
    }

    public static boolean showTextInput(int x, int y, int w, int h) {
        return mSingleton.commandHandler.post(new ShowTextInputTask(x, y, w, h));
    }

    public static Surface getNativeSurface() {
        return mSurface.getNativeSurface();
    }

    public static int audioInit(int sampleRate, boolean is16Bit, boolean isStereo, int desiredFrames) {
        int channelConfig = isStereo ? 3 : 2;
        int audioFormat = is16Bit ? 2 : 3;
        int frameSize = (isStereo ? 2 : 1) * (is16Bit ? 2 : 1);
        Log.v(TAG, "SDL audio: wanted " + (isStereo ? "stereo" : "mono") + " " + (is16Bit ? "16-bit" : "8-bit") + " " + (sampleRate / 1000.0f) + "kHz, " + desiredFrames + " frames buffer");
        int desiredFrames2 = Math.max(desiredFrames, ((AudioTrack.getMinBufferSize(sampleRate, channelConfig, audioFormat) + frameSize) - 1) / frameSize);
        if (mAudioTrack == null) {
            mAudioTrack = new AudioTrack(3, sampleRate, channelConfig, audioFormat, desiredFrames2 * frameSize, 1);
            if (mAudioTrack.getState() != 1) {
                Log.e(TAG, "Failed during initialization of Audio Track");
                mAudioTrack = null;
                return -1;
            }
            mAudioTrack.play();
        }
        Log.v(TAG, "SDL audio: got " + (mAudioTrack.getChannelCount() >= 2 ? "stereo" : "mono") + " " + (mAudioTrack.getAudioFormat() == 2 ? "16-bit" : "8-bit") + " " + (mAudioTrack.getSampleRate() / 1000.0f) + "kHz, " + desiredFrames2 + " frames buffer");
        return 0;
    }

    public static void audioWriteShortBuffer(short[] buffer) {
        int i = 0;
        while (i < buffer.length) {
            int result = mAudioTrack.write(buffer, i, buffer.length - i);
            if (result > 0) {
                i += result;
            } else if (result == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException e) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(short)");
                return;
            }
        }
    }

    public static void audioWriteByteBuffer(byte[] buffer) {
        int i = 0;
        while (i < buffer.length) {
            int result = mAudioTrack.write(buffer, i, buffer.length - i);
            if (result > 0) {
                i += result;
            } else if (result == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException e) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(byte)");
                return;
            }
        }
    }

    public static void audioQuit() {
        if (mAudioTrack != null) {
            mAudioTrack.stop();
            mAudioTrack = null;
        }
    }

    public static int[] inputGetInputDeviceIds(int sources) {
        int[] ids = InputDevice.getDeviceIds();
        int[] filtered = new int[ids.length];
        int used = 0;
        for (int i : ids) {
            InputDevice device = InputDevice.getDevice(i);
            if (device != null && (device.getSources() & sources) != 0) {
                filtered[used] = device.getId();
                used++;
            }
        }
        return Arrays.copyOf(filtered, used);
    }

    public static boolean handleJoystickMotionEvent(MotionEvent event) {
        return mJoystickHandler.handleMotionEvent(event);
    }

    public static void pollInputDevices() {
        if (mSDLThread != null) {
            mJoystickHandler.pollInputDevices();
        }
    }

    public InputStream openAPKExtensionInputStream(String fileName) throws IOException {
        return jnihelp.openExpansionStream(fileName);
    }

    public int messageboxShowMessageBox(int flags, String title, String message, int[] buttonFlags, int[] buttonIds, String[] buttonTexts, int[] colors) {
        int i = -1;
        this.messageboxSelection[0] = -1;
        if (buttonFlags.length == buttonIds.length || buttonIds.length == buttonTexts.length) {
            final Bundle args = new Bundle();
            args.putInt("flags", flags);
            args.putString("title", title);
            args.putString("message", message);
            args.putIntArray("buttonFlags", buttonFlags);
            args.putIntArray("buttonIds", buttonIds);
            args.putStringArray("buttonTexts", buttonTexts);
            args.putIntArray("colors", colors);
            runOnUiThread(new Runnable() { // from class: com.softstar.swd3e.SDLActivity.8
                @Override // java.lang.Runnable
                public void run() {
                    SDLActivity sDLActivity = SDLActivity.this;
                    SDLActivity sDLActivity2 = SDLActivity.this;
                    int i2 = sDLActivity2.dialogs;
                    sDLActivity2.dialogs = i2 + 1;
                    sDLActivity.showDialog(i2, args);
                }
            });
            synchronized (this.messageboxSelection) {
                try {
                    this.messageboxSelection.wait();
                } catch (InterruptedException ex) {
                    ex.printStackTrace();
                }
            }
            i = this.messageboxSelection[0];
        }
        return i;
    }

    @Override // android.app.Activity
    protected Dialog onCreateDialog(int ignore, Bundle args) {
        int backgroundColor;
        int textColor;
        int buttonBackgroundColor;
        int[] colors = args.getIntArray("colors");
        if (colors != null) {
            int i = (-1) + 1;
            backgroundColor = colors[i];
            int i2 = i + 1;
            textColor = colors[i2];
            int i3 = i2 + 1;
            int i4 = colors[i3];
            int i5 = i3 + 1;
            buttonBackgroundColor = colors[i5];
            int i6 = colors[i5 + 1];
        } else {
            backgroundColor = 0;
            textColor = 0;
            buttonBackgroundColor = 0;
        }
        final Dialog dialog = new Dialog(this);
        dialog.setTitle(args.getString("title"));
        dialog.setCancelable(false);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.softstar.swd3e.SDLActivity.9
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface unused) {
                synchronized (SDLActivity.this.messageboxSelection) {
                    SDLActivity.this.messageboxSelection.notify();
                }
            }
        });
        TextView message = new TextView(this);
        message.setGravity(17);
        message.setText(args.getString("message"));
        if (textColor != 0) {
            message.setTextColor(textColor);
        }
        int[] buttonFlags = args.getIntArray("buttonFlags");
        int[] buttonIds = args.getIntArray("buttonIds");
        String[] buttonTexts = args.getStringArray("buttonTexts");
        final SparseArray<Button> mapping = new SparseArray<>();
        LinearLayout buttons = new LinearLayout(this);
        buttons.setOrientation(0);
        buttons.setGravity(17);
        for (int i7 = 0; i7 < buttonTexts.length; i7++) {
            Button button = new Button(this);
            final int id = buttonIds[i7];
            button.setOnClickListener(new View.OnClickListener() { // from class: com.softstar.swd3e.SDLActivity.10
                @Override // android.view.View.OnClickListener
                public void onClick(View v) {
                    SDLActivity.this.messageboxSelection[0] = id;
                    dialog.dismiss();
                }
            });
            if (buttonFlags[i7] != 0) {
                if ((buttonFlags[i7] & 1) != 0) {
                    mapping.put(66, button);
                }
                if ((buttonFlags[i7] & 2) != 0) {
                    mapping.put(111, button);
                }
            }
            button.setText(buttonTexts[i7]);
            if (textColor != 0) {
                button.setTextColor(textColor);
            }
            if (buttonBackgroundColor != 0) {
                Drawable drawable = button.getBackground();
                if (drawable == null) {
                    button.setBackgroundColor(buttonBackgroundColor);
                } else {
                    drawable.setColorFilter(buttonBackgroundColor, PorterDuff.Mode.MULTIPLY);
                }
            }
            buttons.addView(button);
        }
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(1);
        content.addView(message);
        content.addView(buttons);
        if (backgroundColor != 0) {
            content.setBackgroundColor(backgroundColor);
        }
        dialog.setContentView(content);
        dialog.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.softstar.swd3e.SDLActivity.11
            @Override // android.content.DialogInterface.OnKeyListener
            public boolean onKey(DialogInterface d, int keyCode, KeyEvent event) {
                Button button2 = (Button) mapping.get(keyCode);
                if (button2 == null) {
                    return false;
                }
                if (event.getAction() != 1) {
                    return true;
                }
                button2.performClick();
                return true;
            }
        });
        return dialog;
    }
}
