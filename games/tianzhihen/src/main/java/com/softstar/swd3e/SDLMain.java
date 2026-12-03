package com.softstar.swd3e;

/* JADX INFO: compiled from: SDLActivity.java */
/* JADX INFO: loaded from: classes.dex */
class SDLMain implements Runnable {
    SDLMain() {
    }

    @Override // java.lang.Runnable
    public void run() {
        SDLActivity.nativeInit(SDLActivity.mSingleton.getArguments());
    }
}
