package com.softstar.swd3e;

import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.BaseInputConnection;
import android.widget.Toast;

/* JADX INFO: compiled from: SDLActivity.java */
/* JADX INFO: loaded from: classes.dex */
class SDLInputConnection extends BaseInputConnection {
    private Toast toast_msg;

    public native void nativeCommitText(String str, int i);

    public native void nativeSetComposingText(String str, int i);

    public SDLInputConnection(View targetView, boolean fullEditor) {
        super(targetView, fullEditor);
        this.toast_msg = null;
    }

    @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
    public boolean sendKeyEvent(KeyEvent event) {
        String vs;
        String vs2;
        int keyCode = event.getKeyCode();
        if (event.getAction() == 0) {
            if (event.isPrintingKey()) {
                commitText(String.valueOf((char) event.getUnicodeChar()), 1);
            }
            if (keyCode == 82) {
                jnihelp.OpenGameOptionMenu();
                return true;
            }
            if (keyCode == 24) {
                if (this.toast_msg != null) {
                    this.toast_msg.cancel();
                }
                String vs3 = String.valueOf(SDLActivity.activity.getResources().getString(R.string.text_volume)) + " ";
                SDLActivity.audioManager.adjustVolume(1, 0);
                SDLActivity.volume = SDLActivity.audioManager.getStreamVolume(3);
                SDLActivity.SetSoundVolume(SDLActivity.volume);
                if (SDLActivity.volume == 13) {
                    vs2 = String.valueOf(vs3) + SDLActivity.activity.getResources().getString(R.string.text_max);
                } else {
                    vs2 = String.valueOf(vs3) + SDLActivity.volume;
                }
                this.toast_msg = Toast.makeText(SDLActivity.activity, vs2, 0);
                this.toast_msg.show();
                return true;
            }
            if (keyCode == 25) {
                if (this.toast_msg != null) {
                    this.toast_msg.cancel();
                }
                String vs4 = String.valueOf(SDLActivity.activity.getResources().getString(R.string.text_volume)) + " ";
                SDLActivity.audioManager.adjustVolume(-1, 0);
                SDLActivity.volume = SDLActivity.audioManager.getStreamVolume(3);
                SDLActivity.SetSoundVolume(SDLActivity.volume);
                if (SDLActivity.volume == 0) {
                    vs = String.valueOf(vs4) + SDLActivity.activity.getResources().getString(R.string.text_off);
                } else {
                    vs = String.valueOf(vs4) + SDLActivity.volume;
                }
                this.toast_msg = Toast.makeText(SDLActivity.activity, vs, 0);
                this.toast_msg.show();
                return true;
            }
            SDLActivity.onNativeKeyDown(keyCode);
            return true;
        }
        if (event.getAction() == 1) {
            SDLActivity.onNativeKeyUp(keyCode);
            return true;
        }
        return super.sendKeyEvent(event);
    }

    @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
    public boolean commitText(CharSequence text, int newCursorPosition) {
        nativeCommitText(text.toString(), newCursorPosition);
        return super.commitText(text, newCursorPosition);
    }

    @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
    public boolean setComposingText(CharSequence text, int newCursorPosition) {
        nativeSetComposingText(text.toString(), newCursorPosition);
        return super.setComposingText(text, newCursorPosition);
    }

    @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
    public boolean deleteSurroundingText(int beforeLength, int afterLength) {
        if (beforeLength == 1 && afterLength == 0) {
            return super.sendKeyEvent(new KeyEvent(0, 67)) && super.sendKeyEvent(new KeyEvent(1, 67));
        }
        return super.deleteSurroundingText(beforeLength, afterLength);
    }
}
