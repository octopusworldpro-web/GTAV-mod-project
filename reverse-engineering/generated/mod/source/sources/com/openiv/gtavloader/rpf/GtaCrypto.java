package com.openiv.gtavloader.rpf;

import android.content.Context;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Array;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes2.dex */
public class GtaCrypto {
    private static final String TAG = "GtaCrypto";
    private static byte[] aesKey;
    private static boolean keysLoaded = false;
    private static int[][] ngSubKeys;
    private static int[][][] ngTables;

    private static void logI(String str, String str2) {
        try {
            Log.i(str, str2);
        } catch (Throwable th) {
            System.out.println("[" + str + "] " + str2);
        }
    }

    private static void logE(String str, String str2, Throwable th) {
        try {
            Log.e(str, str2, th);
        } catch (Throwable th2) {
            System.err.println("[" + str + "] " + str2 + ": " + (th != null ? th.getMessage() : ""));
        }
    }

    public static synchronized boolean isKeysLoaded() {
        boolean z;
        synchronized (GtaCrypto.class) {
            z = keysLoaded;
        }
        return z;
    }

    public static synchronized boolean init(Context context) {
        synchronized (GtaCrypto.class) {
            if (keysLoaded) {
                return true;
            }
            try {
                init(context.getAssets().open("keys/gtav_aes_key.dat"), context.getAssets().open("keys/gtav_ng_key.dat"), context.getAssets().open("keys/gtav_ng_decrypt_tables.dat"));
                return true;
            } catch (Throwable th) {
                logE(TAG, "Failed to load keys from assets", th);
                return false;
            }
        }
    }

    public static synchronized void init(InputStream inputStream, InputStream inputStream2, InputStream inputStream3) throws Exception {
        synchronized (GtaCrypto.class) {
            aesKey = readFully(inputStream);
            if (aesKey.length != 32) {
                throw new IllegalArgumentException("gtav_aes_key.dat must be 32 bytes, got " + aesKey.length);
            }
            byte[] readFully = readFully(inputStream2);
            if (readFully.length < 27472) {
                throw new IllegalArgumentException("gtav_ng_key.dat must be at least 27472 bytes");
            }
            ngSubKeys = (int[][]) Array.newInstance((Class<?>) Integer.TYPE, 101, 68);
            ByteBuffer order = ByteBuffer.wrap(readFully).order(ByteOrder.LITTLE_ENDIAN);
            for (int i = 0; i < 101; i++) {
                for (int i2 = 0; i2 < 68; i2++) {
                    ngSubKeys[i][i2] = order.getInt();
                }
            }
            byte[] readFully2 = readFully(inputStream3);
            if (readFully2.length < 278528) {
                throw new IllegalArgumentException("gtav_ng_decrypt_tables.dat must be 278800 bytes");
            }
            ngTables = (int[][][]) Array.newInstance((Class<?>) Integer.TYPE, 17, 16, 256);
            ByteBuffer order2 = ByteBuffer.wrap(readFully2).order(ByteOrder.LITTLE_ENDIAN);
            for (int i3 = 0; i3 < 17; i3++) {
                for (int i4 = 0; i4 < 16; i4++) {
                    for (int i5 = 0; i5 < 256; i5++) {
                        ngTables[i3][i4][i5] = order2.getInt();
                    }
                }
            }
            keysLoaded = true;
            logI(TAG, "GTA V Cryptographic Keys loaded successfully!");
        }
    }

    private static byte[] readFully(InputStream inputStream) throws Exception {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
        while (true) {
            int read = inputStream.read(bArr);
            if (read != -1) {
                byteArrayOutputStream.write(bArr, 0, read);
            } else {
                inputStream.close();
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    public static byte[] decryptAes(byte[] bArr) {
        if (!keysLoaded || aesKey == null) {
            return bArr;
        }
        try {
            Cipher cipher = Cipher.getInstance("AES/ECB/NoPadding");
            cipher.init(2, new SecretKeySpec(aesKey, "AES"));
            byte[] bArr2 = new byte[bArr.length];
            int length = (bArr.length / 16) * 16;
            if (length > 0) {
                cipher.doFinal(bArr, 0, length, bArr2, 0);
            }
            if (bArr.length > length) {
                System.arraycopy(bArr, length, bArr2, length, bArr.length - length);
            }
            return bArr2;
        } catch (Throwable th) {
            logE(TAG, "AES decryption error", th);
            return bArr;
        }
    }

    public static int jenkinsHash(String str) {
        int i = 0;
        for (byte b : str.toLowerCase().getBytes(StandardCharsets.UTF_8)) {
            int i2 = i + (b & 255);
            int i3 = i2 + (i2 << 10);
            i = i3 ^ (i3 >>> 6);
        }
        int i4 = i + (i << 3);
        int i5 = (i4 >>> 11) ^ i4;
        return i5 + (i5 << 15);
    }

    public static int getNgKeyIndex(String str, int i) {
        return (int) ((((jenkinsHash(str) & 4294967295L) + (i & 4294967295L)) + 61) % 101);
    }

    public static byte[] decryptNg(byte[] bArr, String str, int i) {
        if (!keysLoaded || ngSubKeys == null || ngTables == null) {
            return bArr;
        }
        int[] iArr = ngSubKeys[getNgKeyIndex(str, i)];
        byte[] bArr2 = new byte[bArr.length];
        int length = bArr.length / 16;
        byte[] bArr3 = new byte[16];
        byte[] bArr4 = new byte[16];
        for (int i2 = 0; i2 < length; i2++) {
            int i3 = i2 * 16;
            System.arraycopy(bArr, i3, bArr3, 0, 16);
            decryptNgBlock(bArr3, iArr, bArr4);
            System.arraycopy(bArr4, 0, bArr2, i3, 16);
        }
        int length2 = bArr.length % 16;
        if (length2 != 0) {
            int length3 = bArr.length - length2;
            System.arraycopy(bArr, length3, bArr2, length3, length2);
        }
        return bArr2;
    }

    private static void decryptNgBlock(byte[] bArr, int[] iArr, byte[] bArr2) {
        byte[] bArr3 = (byte[]) bArr.clone();
        roundA(bArr3, iArr, 0, 0);
        roundA(bArr3, iArr, 1, 4);
        for (int i = 2; i <= 15; i++) {
            roundB(bArr3, iArr, i, i * 4);
        }
        roundA(bArr3, iArr, 16, 64);
        System.arraycopy(bArr3, 0, bArr2, 0, 16);
    }

    private static void roundA(byte[] bArr, int[] iArr, int i, int i2) {
        int[][] iArr2 = ngTables[i];
        int i3 = (((iArr2[0][bArr[0] & 255] ^ iArr2[1][bArr[1] & 255]) ^ iArr2[2][bArr[2] & 255]) ^ iArr2[3][bArr[3] & 255]) ^ iArr[i2];
        int i4 = (((iArr2[4][bArr[4] & 255] ^ iArr2[5][bArr[5] & 255]) ^ iArr2[6][bArr[6] & 255]) ^ iArr2[7][bArr[7] & 255]) ^ iArr[i2 + 1];
        int i5 = (((iArr2[8][bArr[8] & 255] ^ iArr2[9][bArr[9] & 255]) ^ iArr2[10][bArr[10] & 255]) ^ iArr2[11][bArr[11] & 255]) ^ iArr[i2 + 2];
        int i6 = iArr[i2 + 3] ^ (iArr2[15][bArr[15] & 255] ^ ((iArr2[12][bArr[12] & 255] ^ iArr2[13][bArr[13] & 255]) ^ iArr2[14][bArr[14] & 255]));
        putIntLe(bArr, 0, i3);
        putIntLe(bArr, 4, i4);
        putIntLe(bArr, 8, i5);
        putIntLe(bArr, 12, i6);
    }

    private static void roundB(byte[] bArr, int[] iArr, int i, int i2) {
        int[][] iArr2 = ngTables[i];
        int i3 = (((iArr2[0][bArr[0] & 255] ^ iArr2[7][bArr[7] & 255]) ^ iArr2[10][bArr[10] & 255]) ^ iArr2[13][bArr[13] & 255]) ^ iArr[i2];
        int i4 = (((iArr2[1][bArr[1] & 255] ^ iArr2[4][bArr[4] & 255]) ^ iArr2[11][bArr[11] & 255]) ^ iArr2[14][bArr[14] & 255]) ^ iArr[i2 + 1];
        int i5 = (iArr2[15][bArr[15] & 255] ^ (iArr2[8][bArr[8] & 255] ^ (iArr2[2][bArr[2] & 255] ^ iArr2[5][bArr[5] & 255]))) ^ iArr[i2 + 2];
        int i6 = (iArr2[12][bArr[12] & 255] ^ (iArr2[9][bArr[9] & 255] ^ (iArr2[6][bArr[6] & 255] ^ iArr2[3][bArr[3] & 255]))) ^ iArr[i2 + 3];
        bArr[0] = (byte) (i3 & 255);
        bArr[1] = (byte) ((i3 >>> 8) & 255);
        bArr[2] = (byte) ((i3 >>> 16) & 255);
        bArr[3] = (byte) ((i3 >>> 24) & 255);
        bArr[4] = (byte) (i4 & 255);
        bArr[5] = (byte) ((i4 >>> 8) & 255);
        bArr[6] = (byte) ((i4 >>> 16) & 255);
        bArr[7] = (byte) ((i4 >>> 24) & 255);
        bArr[8] = (byte) (i5 & 255);
        bArr[9] = (byte) ((i5 >>> 8) & 255);
        bArr[10] = (byte) ((i5 >>> 16) & 255);
        bArr[11] = (byte) ((i5 >>> 24) & 255);
        bArr[12] = (byte) (i6 & 255);
        bArr[13] = (byte) ((i6 >>> 8) & 255);
        bArr[14] = (byte) ((i6 >>> 16) & 255);
        bArr[15] = (byte) ((i6 >>> 24) & 255);
    }

    private static void putIntLe(byte[] bArr, int i, int i2) {
        bArr[i] = (byte) (i2 & 255);
        bArr[i + 1] = (byte) ((i2 >>> 8) & 255);
        bArr[i + 2] = (byte) ((i2 >>> 16) & 255);
        bArr[i + 3] = (byte) ((i2 >>> 24) & 255);
    }
}
