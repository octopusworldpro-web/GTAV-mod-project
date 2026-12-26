package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class L10n {
    public static boolean isSlavic() {
        return false;
    }

    private L10n() {
    }

    public static String tr(String str, String str2) {
        return isSlavic() ? str : str2;
    }
}
