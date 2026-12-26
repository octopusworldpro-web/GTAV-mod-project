package com.thegwchr.fuzzy;

/* loaded from: classes.dex */
final class b {
    b() {
    }

    static String a() {
        return b(96, 43, 56, 55, 55, 52, 15, 56, 36, 33, 41, 112);
    }

    private static String b(int... iArr) {
        char[] cArr = new char[iArr.length];
        for (int i = 0; i < iArr.length; i++) {
            cArr[i] = (char) (iArr[i] ^ 77);
        }
        return new String(cArr);
    }

    static String c() {
        return b(47, 56, 36, 33, 41, 31, 40, 61, 34, 63, 57);
    }

    static String d(String str, boolean z) {
        if (!z || str == null || !str.matches("[0-9a-f]{64}")) {
            return "invalid";
        }
        return "v1_" + str;
    }

    static String e() {
        return b(127, 117, 47, 125, 120, 121, 47, 46, 127, 116, 43, 116, 46, 116, 40, 41, 127, 117, 124, 125, 120, 117, 122, 40, 41, 40, 40, 123, 122, 44, 126, 40, 124, 116, 41, 43, 126, 124, 43, 120, 46, 116, 46, 124, 124, 47, 43, 124, 124, 122, 127, 127, 121, 116, 125, 126, 43, 120, 125, 116, 123, 47, 125, 47);
    }
}
