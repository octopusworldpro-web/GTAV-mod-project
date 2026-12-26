package com.thegwchr.fuzzy;

import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.Locale;

/* loaded from: classes14.dex */
public final class NSCompatibility {
    static int u(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    static boolean folder(String str) {
        for (String str2 : str.replace('\\', '/').split("/")) {
            if (str2.toLowerCase(Locale.ROOT).replaceFirst("\\.(zip|rar|7z|oiv)$", "").trim().replaceAll("[ _-]+", " ").matches("(?:gta ?v? ?5? )?(?:enhanced|enchanced|gen ?9)(?: version)?")) {
                return true;
            }
        }
        return false;
    }

    static int target(String str) {
        if (str.endsWith(".ydr") || str.endsWith(".ydd")) {
            return 159;
        }
        if (str.endsWith(".ytd")) {
            return 5;
        }
        if (str.endsWith(".yft")) {
            return 171;
        }
        return str.endsWith(".ypt") ? 71 : -1;
    }

    public static void check(Path path) throws IOException {
        RandomAccessFile randomAccessFile = new RandomAccessFile(path.toFile(), "r");
        try {
            String scan = scan(randomAccessFile, 0L, randomAccessFile.length(), 0, new int[]{0});
            if (scan != null) {
                throw new IOException("Enhanced resource not supported: " + scan);
            }
            randomAccessFile.close();
        } catch (Throwable th) {
            try {
                randomAccessFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static String scan(RandomAccessFile randomAccessFile, long j, long j2, int i, int[] iArr) throws IOException {
        int i2;
        byte[] bArr;
        int i3;
        boolean z;
        char c;
        int i4;
        boolean z2;
        char c2;
        byte[] bArr2;
        char c3;
        boolean z3;
        char c4;
        if (i > 8 || j2 < 16 || j < 0 || j > randomAccessFile.length() - j2) {
            return null;
        }
        boolean z4 = false;
        if (iArr[0] > 200000) {
            return null;
        }
        byte[] bArr3 = new byte[16];
        randomAccessFile.seek(j);
        randomAccessFile.readFully(bArr3);
        char c5 = 4;
        int u = u(bArr3, 4);
        int u2 = u(bArr3, 8);
        int i5 = 12;
        int u3 = u(bArr3, 12);
        if (u(bArr3, 0) != 1380992567) {
            return null;
        }
        if ((u3 != 1313165391 && u3 != 0) || u < 1 || u > 200000 || u2 < 1 || u2 > 8388608) {
            return null;
        }
        long j3 = (u * 16) + 16 + u2;
        if (j3 > j2 || iArr[0] + u > 200000) {
            return null;
        }
        iArr[0] = iArr[0] + u;
        byte[] bArr4 = new byte[u * 16];
        byte[] bArr5 = new byte[u2];
        randomAccessFile.readFully(bArr4);
        randomAccessFile.readFully(bArr5);
        int i6 = 0;
        while (i6 < u) {
            int i7 = i6 * 16;
            int u4 = u(bArr4, i7);
            int u5 = u(bArr4, i7 + 4);
            int u6 = u(bArr4, i7 + 8);
            int u7 = u(bArr4, i7 + i5);
            if (u5 != 2147483392 && (i2 = 65535 & u4) < u2) {
                int i8 = i2;
                while (i8 < u2 && bArr5[i8] != 0) {
                    i8++;
                }
                if (i8 == u2) {
                    i3 = i6;
                    bArr = bArr5;
                    c = c5;
                    z = true;
                    i4 = 12;
                    z2 = false;
                } else {
                    int i9 = i6;
                    String lowerCase = new String(bArr5, i2, i8 - i2, StandardCharsets.UTF_8).toLowerCase(Locale.ROOT);
                    byte[] bArr6 = bArr4;
                    byte[] bArr7 = bArr5;
                    long j4 = ((u5 >>> 8) & 8388607) * 512;
                    if (j4 < j3) {
                        bArr = bArr7;
                        i3 = i9;
                        z = true;
                        c = 4;
                        i4 = 12;
                        z2 = false;
                        c2 = 16;
                        bArr2 = bArr6;
                    } else if (j4 > j2 - 8) {
                        bArr = bArr7;
                        i3 = i9;
                        z = true;
                        c = 4;
                        i4 = 12;
                        z2 = false;
                        c2 = 16;
                        bArr2 = bArr6;
                    } else if ((Integer.MIN_VALUE & u5) != 0) {
                        int i10 = (u7 >>> 28) | ((u6 >>> 28) << 4);
                        if (target(lowerCase) == i10) {
                            randomAccessFile.seek(j + j4);
                            c3 = '\b';
                            byte[] bArr8 = new byte[8];
                            randomAccessFile.readFully(bArr8);
                            z3 = false;
                            if (u(bArr8, 0) == 927159122) {
                                c4 = 4;
                                if (u(bArr8, 4) == i10) {
                                    return lowerCase + " (v" + i10 + ")";
                                }
                                z2 = z3;
                                c = c4;
                                bArr = bArr7;
                                i3 = i9;
                                z = true;
                                i4 = 12;
                                c2 = 16;
                                bArr2 = bArr6;
                            }
                        } else {
                            c3 = '\b';
                            z3 = false;
                        }
                        c4 = 4;
                        z2 = z3;
                        c = c4;
                        bArr = bArr7;
                        i3 = i9;
                        z = true;
                        i4 = 12;
                        c2 = 16;
                        bArr2 = bArr6;
                    } else {
                        c = 4;
                        z2 = false;
                        if (lowerCase.endsWith(".rpf")) {
                            if (((u4 >>> 16) | ((u5 & 255) << 16)) == 0 && u7 == 0 && u6 >= 16) {
                                long j5 = u6;
                                if (j5 <= j2 - j4) {
                                    z = true;
                                    i3 = i9;
                                    bArr = bArr7;
                                    bArr2 = bArr6;
                                    c2 = 16;
                                    i4 = 12;
                                    String scan = scan(randomAccessFile, j + j4, j5, i + 1, iArr);
                                    if (scan != null) {
                                        return lowerCase + "/" + scan;
                                    }
                                }
                            }
                            c2 = 16;
                            bArr = bArr7;
                            i3 = i9;
                            z = true;
                            i4 = 12;
                        } else {
                            bArr = bArr7;
                            i3 = i9;
                            z = true;
                            i4 = 12;
                            c2 = 16;
                        }
                        bArr2 = bArr6;
                    }
                    i6 = i3 + 1;
                    bArr4 = bArr2;
                    c5 = c;
                    i5 = i4;
                    z4 = z2;
                    bArr5 = bArr;
                }
            } else {
                i3 = i6;
                bArr = bArr5;
                z2 = z4;
                c = c5;
                z = true;
                i4 = 12;
            }
            c2 = 16;
            bArr2 = bArr4;
            i6 = i3 + 1;
            bArr4 = bArr2;
            c5 = c;
            i5 = i4;
            z4 = z2;
            bArr5 = bArr;
        }
        return null;
    }
}
