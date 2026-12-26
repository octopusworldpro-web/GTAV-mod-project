package com.thegwchr.fuzzy;

import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.CopyOption;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Arrays;

/* loaded from: classes12.dex */
public final class NSRpfRename {
    static int u(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    static void put(byte[] bArr, int i, int i2) {
        for (int i3 = 0; i3 < 4; i3++) {
            bArr[i + i3] = (byte) (i2 >>> (i3 * 8));
        }
    }

    static boolean dir(byte[] bArr, int i) {
        return u(bArr, (i * 16) + 4) == 2147483392;
    }

    static String name(byte[] bArr, int i, byte[] bArr2) throws IOException {
        int u = u(bArr, i * 16);
        if (!dir(bArr, i)) {
            u &= 65535;
        }
        if (u < 0 || u >= bArr2.length) {
            throw new IOException("RPF rename: invalid name");
        }
        int i2 = u;
        while (i2 < bArr2.length && bArr2[i2] != 0) {
            i2++;
        }
        if (i2 != bArr2.length) {
            return new String(bArr2, u, i2 - u, StandardCharsets.UTF_8);
        }
        throw new IOException("RPF rename: invalid name terminator");
    }

    public static boolean rename(Path path) throws IOException {
        String str;
        boolean z;
        RandomAccessFile randomAccessFile = new RandomAccessFile(path.toFile(), "rw");
        try {
            byte[] bArr = new byte[16];
            randomAccessFile.readFully(bArr);
            int u = u(bArr, 4);
            int u2 = u(bArr, 8);
            if (u(bArr, 0) != 1380992567 || u(bArr, 12) != 1313165391 || u < 1 || u > 2000000 || u2 < 1 || u2 > 67108864) {
                throw new IOException("RPF rename: invalid OPEN header");
            }
            long j = u;
            long j2 = (j * 16) + 16 + u2;
            if (j2 > randomAccessFile.length()) {
                throw new IOException("RPF rename: truncated header");
            }
            int i = u * 16;
            byte[] bArr2 = new byte[i];
            byte[] bArr3 = new byte[u2];
            randomAccessFile.readFully(bArr2);
            randomAccessFile.readFully(bArr3);
            int u3 = u(bArr2, 8);
            int u4 = u(bArr2, 12);
            if (dir(bArr2, 0) && u3 >= 1 && u4 >= 0) {
                int i2 = u3;
                if (u3 + u4 <= j) {
                    long length = randomAccessFile.length();
                    int i3 = -1;
                    int i4 = 0;
                    boolean z2 = false;
                    while (i4 < u) {
                        if (dir(bArr2, i4)) {
                            str = "android";
                            z = z2;
                        } else {
                            str = "android";
                            z = z2;
                            long u5 = ((u(bArr2, (i4 * 16) + 4) >>> 8) & 8388607) * 512;
                            if (u5 < j2 || u5 > randomAccessFile.length()) {
                                throw new IOException("RPF rename: invalid payload offset");
                            }
                            length = Math.min(length, u5);
                        }
                        int i5 = i2;
                        if (i4 >= i5 && i4 < i5 + u4) {
                            String name = name(bArr2, i4, bArr3);
                            if (name.equalsIgnoreCase("x64") && dir(bArr2, i4)) {
                                if (i3 >= 0) {
                                    throw new IOException("RPF rename: duplicate x64");
                                }
                                i3 = i4;
                            }
                            if (name.equalsIgnoreCase(str)) {
                                z2 = true;
                                i4++;
                                i2 = i5;
                            }
                        }
                        z2 = z;
                        i4++;
                        i2 = i5;
                    }
                    boolean z3 = z2;
                    int i6 = i2;
                    if (i3 >= 0 && length - j2 >= 16) {
                        if (z3) {
                            throw new IOException("RPF rename: android already exists");
                        }
                        byte[] copyOf = Arrays.copyOf(bArr3, u2 + 16);
                        byte[] bytes = "android".getBytes(StandardCharsets.US_ASCII);
                        System.arraycopy(bytes, 0, copyOf, u2, bytes.length);
                        put(bArr2, i3 * 16, u2);
                        byte[][] bArr4 = new byte[u4][];
                        String[] strArr = new String[u4];
                        for (int i7 = 0; i7 < u4; i7++) {
                            int i8 = i6 + i7;
                            bArr4[i7] = Arrays.copyOfRange(bArr2, i8 * 16, (i8 + 1) * 16);
                            strArr[i7] = name(bArr2, i8, copyOf);
                        }
                        for (int i9 = 1; i9 < u4; i9++) {
                            byte[] bArr5 = bArr4[i9];
                            String str2 = strArr[i9];
                            int i10 = i9;
                            while (i10 > 0) {
                                int i11 = i10 - 1;
                                if (strArr[i11].compareToIgnoreCase(str2) > 0) {
                                    bArr4[i10] = bArr4[i11];
                                    strArr[i10] = strArr[i11];
                                    i10--;
                                }
                            }
                            bArr4[i10] = bArr5;
                            strArr[i10] = str2;
                        }
                        for (int i12 = 0; i12 < u4; i12++) {
                            System.arraycopy(bArr4[i12], 0, bArr2, (i6 + i12) * 16, 16);
                        }
                        put(bArr, 8, copyOf.length);
                        randomAccessFile.seek(0L);
                        randomAccessFile.write(bArr);
                        randomAccessFile.write(bArr2);
                        randomAccessFile.write(copyOf);
                        randomAccessFile.getFD().sync();
                        randomAccessFile.seek(0L);
                        byte[] bArr6 = new byte[16];
                        byte[] bArr7 = new byte[i];
                        byte[] bArr8 = new byte[copyOf.length];
                        randomAccessFile.readFully(bArr6);
                        randomAccessFile.readFully(bArr7);
                        randomAccessFile.readFully(bArr8);
                        if (!Arrays.equals(bArr, bArr6) || !Arrays.equals(bArr2, bArr7) || !Arrays.equals(copyOf, bArr8)) {
                            throw new IOException("RPF rename: verification failed");
                        }
                        boolean z4 = false;
                        for (int i13 = i6; i13 < i6 + u4; i13++) {
                            String name2 = name(bArr7, i13, bArr8);
                            if (name2.equalsIgnoreCase("x64")) {
                                throw new IOException("RPF rename: x64 remains");
                            }
                            if (dir(bArr7, i13) && name2.equals("android")) {
                                z4 = true;
                            }
                        }
                        if (!z4) {
                            throw new IOException("RPF rename: android missing");
                        }
                        randomAccessFile.close();
                        return true;
                    }
                    randomAccessFile.close();
                    return false;
                }
            }
            throw new IOException("RPF rename: invalid root range");
        } catch (Throwable th) {
            try {
                randomAccessFile.close();
                throw th;
            } catch (Throwable th2) {
                th.addSuppressed(th2);
                throw th;
            }
        }
    }

    public static Path replace(Path path, Path path2, CopyOption[] copyOptionArr) throws IOException {
        try {
            return Files.move(path, path2, copyOptionArr);
        } catch (AtomicMoveNotSupportedException e) {
            return Files.move(path, path2, StandardCopyOption.REPLACE_EXISTING);
        }
    }
}
