package com.softstar.swd3e;

import com.google.android.vending.expansion.downloader.impl.DownloaderService;

/* JADX INFO: loaded from: classes.dex */
public class swd3eDownloaderService extends DownloaderService {
    private static final String BASE64_PUBLIC_KEY = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhjZuZdfvdAPVRv5/pfwDql/34s9nqz59xN4uDqNp1uLup7KJ8GzW3ugYwoEmMxWyRiGQe4deVJHgmGlVsKAjuK01v5gV3BJJPTlh0zTwCOEaOTc5rEinTNKtgtuLH06QyQWW5mYl7VujfQVITDJy1FQ5gzl2LQlW9MPjt3dz5CmoQO84ilkMoSPc8A96CsToMH6W5ufm5oRFKSgMK+VbaqRi9IMZzCx+2rhCSWs5DQXwiaEkjB6jBgBBTfFY/uI4PF9eNKHOtj0UGAmSqSWvECmh87zxNfv8eLZ73V/TEBa3HnR2l8h2kyWbVzllPWGHDvJ8pRmC0G1lSuwtAv6xdQIDAQAB";
    private static final byte[] SALT = {1, 43, -12, -1, 54, 98, -100, -12, 43, 2, -8, -4, 9, 5, -106, -108, -33, 45, -1, 84};

    @Override // com.google.android.vending.expansion.downloader.impl.DownloaderService
    public String getPublicKey() {
        return BASE64_PUBLIC_KEY;
    }

    @Override // com.google.android.vending.expansion.downloader.impl.DownloaderService
    public byte[] getSALT() {
        return SALT;
    }

    @Override // com.google.android.vending.expansion.downloader.impl.DownloaderService
    public String getAlarmReceiverClassName() {
        return swd3eAlarmReceiver.class.getName();
    }
}
