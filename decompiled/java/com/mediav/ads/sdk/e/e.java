package com.mediav.ads.sdk.e;

import android.support.v4.view.MotionEventCompat;

/* JADX INFO: loaded from: classes.dex */
public final class e {
    private static int BLOCK_SIZE = 16;
    private static int bB = 1;
    private static int bC = 2;
    private static int bD = 3;
    private static int bE = 128;
    private static final String bF = "捼睻\uf26b濅、末ﻗꭶ쪂쥽繁䟰귔ꊯ鲤狀럽錦㘿\uf7cc㒥\ue5f1燘ㄕӇ⏃ᢖ֚ܒ胢\ueb27뉵ঃⰚ᭮媠刻횳⧣⾄发í\u20fc녛櫋븹䩌壏탯\uaafb䍍㎅䗹ɿ值龨冣䂏銝㣵벶\uda21ჿ\uf3d2촌Ꮼ得䐗쒧總摝ᥳ悁俜∪邈䛮렔\ude5e\u0bdb\ue032㨊䤆\u245c싓걢醕\ue479\ue7c8㝭跕亩汖\uf4ea敺금멸┮Ღ듆\ue8dd琟䮽變瀾땦䠃\uf60e愵垹蛁ᶞ\ue1f8頑槙躔鬞蟩칕⣟財褍뿦䉨䆙ⴏ끔묖";
    private static final byte[] bG = new byte[256];
    private static final int[] bH = new int[256];
    private static final int[] bI = new int[256];
    private static final int[] bJ = new int[256];
    private static final int[] bK = new int[256];
    private static final byte[] bL = new byte[256];
    private static final int[] bM = new int[256];
    private static final int[] bN = new int[256];
    private static final int[] bO = new int[256];
    private static final int[] bP = new int[256];
    private static final int[] bQ = new int[10];
    private int bR = 0;
    private int bS = 0;
    private int bT = 0;
    private int[] bU = null;
    private int[] bV = null;

    static {
        for (int i = 0; i < 256; i++) {
            int iCharAt = bF.charAt(i >>> 1);
            if ((i & 1) == 0) {
                iCharAt >>>= 8;
            }
            int i2 = ((byte) iCharAt) & 255;
            int i3 = i2 << 1;
            int i4 = i3 >= 256 ? i3 ^ 283 : i3;
            int i5 = i4 ^ i2;
            int i6 = i << 1;
            int i7 = i6 >= 256 ? i6 ^ 283 : i6;
            int i8 = i7 << 1;
            int i9 = i8 >= 256 ? i8 ^ 283 : i8;
            int i10 = i9 << 1;
            if (i10 >= 256) {
                i10 ^= 283;
            }
            int i11 = i10 ^ i;
            int i12 = (i10 ^ i9) ^ i7;
            bG[i] = (byte) i2;
            int i13 = (i4 << 24) | (i2 << 16) | (i2 << 8) | i5;
            bH[i] = i13;
            bI[i] = (i13 >>> 8) | (i13 << 24);
            bJ[i] = (i13 >>> 16) | (i13 << 16);
            bK[i] = (i13 << 8) | (i13 >>> 24);
            bL[i2] = (byte) i;
            int i14 = (i12 << 24) | (i11 << 16) | ((i11 ^ i9) << 8) | (i11 ^ i7);
            bM[i2] = i14;
            bN[i2] = (i14 >>> 8) | (i14 << 24);
            bO[i2] = (i14 >>> 16) | (i14 << 16);
            bP[i2] = (i14 << 8) | (i14 >>> 24);
        }
        bQ[0] = 16777216;
        int i15 = 1;
        for (int i16 = 1; i16 < 10; i16++) {
            i15 <<= 1;
            if (i15 >= 256) {
                i15 ^= 283;
            }
            bQ[i16] = i15 << 24;
        }
    }

    private void X() {
        int i = this.bR * 4;
        this.bV[0] = this.bU[i];
        this.bV[1] = this.bU[i + 1];
        this.bV[2] = this.bU[i + 2];
        this.bV[3] = this.bU[i + 3];
        int i2 = 4;
        int i3 = i - 4;
        for (int i4 = 1; i4 < this.bR; i4++) {
            int i5 = this.bU[i3];
            this.bV[i2] = bP[bG[i5 & MotionEventCompat.ACTION_MASK] & 255] ^ ((bM[bG[i5 >>> 24] & 255] ^ bN[bG[(i5 >>> 16) & MotionEventCompat.ACTION_MASK] & 255]) ^ bO[bG[(i5 >>> 8) & MotionEventCompat.ACTION_MASK] & 255]);
            int i6 = this.bU[i3 + 1];
            this.bV[i2 + 1] = bP[bG[i6 & MotionEventCompat.ACTION_MASK] & 255] ^ ((bM[bG[i6 >>> 24] & 255] ^ bN[bG[(i6 >>> 16) & MotionEventCompat.ACTION_MASK] & 255]) ^ bO[bG[(i6 >>> 8) & MotionEventCompat.ACTION_MASK] & 255]);
            int i7 = this.bU[i3 + 2];
            this.bV[i2 + 2] = bP[bG[i7 & MotionEventCompat.ACTION_MASK] & 255] ^ ((bM[bG[i7 >>> 24] & 255] ^ bN[bG[(i7 >>> 16) & MotionEventCompat.ACTION_MASK] & 255]) ^ bO[bG[(i7 >>> 8) & MotionEventCompat.ACTION_MASK] & 255]);
            int i8 = this.bU[i3 + 3];
            this.bV[i2 + 3] = bP[bG[i8 & MotionEventCompat.ACTION_MASK] & 255] ^ ((bM[bG[i8 >>> 24] & 255] ^ bN[bG[(i8 >>> 16) & MotionEventCompat.ACTION_MASK] & 255]) ^ bO[bG[(i8 >>> 8) & MotionEventCompat.ACTION_MASK] & 255]);
            i2 += 4;
            i3 -= 4;
        }
        this.bV[i2] = this.bU[i3];
        this.bV[i2 + 1] = this.bU[i3 + 1];
        this.bV[i2 + 2] = this.bU[i3 + 2];
        this.bV[i2 + 3] = this.bU[i3 + 3];
    }

    private void a(byte[] bArr, int i, int i2) {
        if (i != 128 && i != 192 && i != 256) {
            throw new RuntimeException("Invalid AES key size (" + i + " bits)");
        }
        this.bS = i >>> 5;
        this.bR = this.bS + 6;
        this.bT = (this.bR + 1) * 4;
        this.bU = new int[this.bT];
        this.bV = new int[this.bT];
        c(bArr);
        X();
    }

    private void c(byte[] bArr) {
        int i;
        int i2;
        int i3 = 0;
        int i4 = 0;
        while (i4 < this.bS) {
            this.bU[i4] = (bArr[i3] << 24) | ((bArr[i3 + 1] & 255) << 16) | ((bArr[i3 + 2] & 255) << 8) | (bArr[i3 + 3] & 255);
            i4++;
            i3 += 4;
        }
        int i5 = this.bS;
        int i6 = 0;
        int i7 = 0;
        while (i5 < this.bT) {
            int i8 = this.bU[i5 - 1];
            if (i7 == 0) {
                i7 = this.bS;
                int i9 = (bG[(i8 >>> 16) & MotionEventCompat.ACTION_MASK] << 24) | ((bG[(i8 >>> 8) & MotionEventCompat.ACTION_MASK] & 255) << 16) | ((bG[i8 & MotionEventCompat.ACTION_MASK] & 255) << 8) | (bG[i8 >>> 24] & 255);
                i2 = i6 + 1;
                i = bQ[i6] ^ i9;
            } else if (this.bS == 8 && i7 == 4) {
                int i10 = i6;
                i = (bG[i8 & MotionEventCompat.ACTION_MASK] & 255) | (bG[i8 >>> 24] << 24) | ((bG[(i8 >>> 16) & MotionEventCompat.ACTION_MASK] & 255) << 16) | ((bG[(i8 >>> 8) & MotionEventCompat.ACTION_MASK] & 255) << 8);
                i2 = i10;
            } else {
                int i11 = i6;
                i = i8;
                i2 = i11;
            }
            this.bU[i5] = i ^ this.bU[i5 - this.bS];
            i7--;
            i5++;
            i6 = i2;
        }
    }

    public final void a(byte[] bArr, int i) {
        this.bS = 8;
        this.bR = this.bS + 6;
        this.bT = (this.bR + 1) * 4;
        this.bU = new int[this.bT];
        this.bV = new int[this.bT];
        c(bArr);
        X();
    }

    public final void a(byte[] bArr, byte[] bArr2) {
        int i = ((((bArr[0] << 24) | ((bArr[1] & 255) << 16)) | ((bArr[2] & 255) << 8)) | (bArr[3] & 255)) ^ this.bU[0];
        int i2 = ((((bArr[4] << 24) | ((bArr[5] & 255) << 16)) | ((bArr[6] & 255) << 8)) | (bArr[7] & 255)) ^ this.bU[1];
        int i3 = this.bU[2] ^ ((((bArr[8] << 24) | ((bArr[9] & 255) << 16)) | ((bArr[10] & 255) << 8)) | (bArr[11] & 255));
        int i4 = ((((bArr[12] << 24) | ((bArr[13] & 255) << 16)) | ((bArr[14] & 255) << 8)) | (bArr[15] & 255)) ^ this.bU[3];
        int i5 = 1;
        int i6 = i;
        int i7 = i2;
        int i8 = 0;
        while (i5 < this.bR) {
            int i9 = i8 + 4;
            int i10 = (((bH[i6 >>> 24] ^ bI[(i7 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bJ[(i3 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bK[i4 & MotionEventCompat.ACTION_MASK]) ^ this.bU[i9];
            int i11 = this.bU[i9 + 1] ^ (((bH[i7 >>> 24] ^ bI[(i3 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bJ[(i4 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bK[i6 & MotionEventCompat.ACTION_MASK]);
            int i12 = (((bH[i3 >>> 24] ^ bI[(i4 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bJ[(i6 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bK[i7 & MotionEventCompat.ACTION_MASK]) ^ this.bU[i9 + 2];
            i4 = (((bH[i4 >>> 24] ^ bI[(i6 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bJ[(i7 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bK[i3 & MotionEventCompat.ACTION_MASK]) ^ this.bU[i9 + 3];
            i7 = i11;
            i6 = i10;
            i5++;
            i3 = i12;
            i8 = i9;
        }
        int i13 = i8 + 4;
        int i14 = this.bU[i13];
        bArr2[0] = (byte) (bG[i6 >>> 24] ^ (i14 >>> 24));
        bArr2[1] = (byte) (bG[(i7 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i14 >>> 16));
        bArr2[2] = (byte) (bG[(i3 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i14 >>> 8));
        bArr2[3] = (byte) (i14 ^ bG[i4 & MotionEventCompat.ACTION_MASK]);
        int i15 = this.bU[i13 + 1];
        bArr2[4] = (byte) (bG[i7 >>> 24] ^ (i15 >>> 24));
        bArr2[5] = (byte) (bG[(i3 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i15 >>> 16));
        bArr2[6] = (byte) (bG[(i4 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i15 >>> 8));
        bArr2[7] = (byte) (i15 ^ bG[i6 & MotionEventCompat.ACTION_MASK]);
        int i16 = this.bU[i13 + 2];
        bArr2[8] = (byte) (bG[i3 >>> 24] ^ (i16 >>> 24));
        bArr2[9] = (byte) (bG[(i4 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i16 >>> 16));
        bArr2[10] = (byte) (bG[(i6 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i16 >>> 8));
        bArr2[11] = (byte) (i16 ^ bG[i7 & MotionEventCompat.ACTION_MASK]);
        int i17 = this.bU[i13 + 3];
        bArr2[12] = (byte) (bG[i4 >>> 24] ^ (i17 >>> 24));
        bArr2[13] = (byte) (bG[(i6 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i17 >>> 16));
        bArr2[14] = (byte) (bG[(i7 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i17 >>> 8));
        bArr2[15] = (byte) (bG[i3 & MotionEventCompat.ACTION_MASK] ^ i17);
    }

    public final void b(byte[] bArr, byte[] bArr2) {
        int i = ((((bArr[0] << 24) | ((bArr[1] & 255) << 16)) | ((bArr[2] & 255) << 8)) | (bArr[3] & 255)) ^ this.bV[0];
        int i2 = ((((bArr[4] << 24) | ((bArr[5] & 255) << 16)) | ((bArr[6] & 255) << 8)) | (bArr[7] & 255)) ^ this.bV[1];
        int i3 = this.bV[2] ^ ((((bArr[8] << 24) | ((bArr[9] & 255) << 16)) | ((bArr[10] & 255) << 8)) | (bArr[11] & 255));
        int i4 = ((((bArr[12] << 24) | ((bArr[13] & 255) << 16)) | ((bArr[14] & 255) << 8)) | (bArr[15] & 255)) ^ this.bV[3];
        int i5 = 1;
        int i6 = i;
        int i7 = i2;
        int i8 = 0;
        while (i5 < this.bR) {
            int i9 = i8 + 4;
            int i10 = (((bM[i6 >>> 24] ^ bN[(i4 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bO[(i3 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bP[i7 & MotionEventCompat.ACTION_MASK]) ^ this.bV[i9];
            int i11 = this.bV[i9 + 1] ^ (((bM[i7 >>> 24] ^ bN[(i6 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bO[(i4 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bP[i3 & MotionEventCompat.ACTION_MASK]);
            int i12 = (((bM[i3 >>> 24] ^ bN[(i7 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bO[(i6 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bP[i4 & MotionEventCompat.ACTION_MASK]) ^ this.bV[i9 + 2];
            i4 = (((bM[i4 >>> 24] ^ bN[(i3 >>> 16) & MotionEventCompat.ACTION_MASK]) ^ bO[(i7 >>> 8) & MotionEventCompat.ACTION_MASK]) ^ bP[i6 & MotionEventCompat.ACTION_MASK]) ^ this.bV[i9 + 3];
            i7 = i11;
            i6 = i10;
            i5++;
            i3 = i12;
            i8 = i9;
        }
        int i13 = i8 + 4;
        int i14 = this.bV[i13];
        bArr2[0] = (byte) (bL[i6 >>> 24] ^ (i14 >>> 24));
        bArr2[1] = (byte) (bL[(i4 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i14 >>> 16));
        bArr2[2] = (byte) (bL[(i3 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i14 >>> 8));
        bArr2[3] = (byte) (i14 ^ bL[i7 & MotionEventCompat.ACTION_MASK]);
        int i15 = this.bV[i13 + 1];
        bArr2[4] = (byte) (bL[i7 >>> 24] ^ (i15 >>> 24));
        bArr2[5] = (byte) (bL[(i6 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i15 >>> 16));
        bArr2[6] = (byte) (bL[(i4 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i15 >>> 8));
        bArr2[7] = (byte) (i15 ^ bL[i3 & MotionEventCompat.ACTION_MASK]);
        int i16 = this.bV[i13 + 2];
        bArr2[8] = (byte) (bL[i3 >>> 24] ^ (i16 >>> 24));
        bArr2[9] = (byte) (bL[(i7 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i16 >>> 16));
        bArr2[10] = (byte) (bL[(i6 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i16 >>> 8));
        bArr2[11] = (byte) (i16 ^ bL[i4 & MotionEventCompat.ACTION_MASK]);
        int i17 = this.bV[i13 + 3];
        bArr2[12] = (byte) (bL[i4 >>> 24] ^ (i17 >>> 24));
        bArr2[13] = (byte) (bL[(i3 >>> 16) & MotionEventCompat.ACTION_MASK] ^ (i17 >>> 16));
        bArr2[14] = (byte) (bL[(i7 >>> 8) & MotionEventCompat.ACTION_MASK] ^ (i17 >>> 8));
        bArr2[15] = (byte) (bL[i6 & MotionEventCompat.ACTION_MASK] ^ i17);
    }

    protected final void finalize() {
        if (this.bU != null) {
            for (int i = 0; i < this.bU.length; i++) {
                this.bU[i] = 0;
            }
            this.bU = null;
        }
        if (this.bV != null) {
            for (int i2 = 0; i2 < this.bV.length; i2++) {
                this.bV[i2] = 0;
            }
            this.bV = null;
        }
    }
}
