package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSNativeSpeed {
    private static boolean loaded;

    static {
        try {
            System.loadLibrary("nsspeednative");
            loaded = true;
        } catch (Throwable th) {
        }
    }

    private static native void clear();

    public static int read() {
        if (!loaded) {
            return -2;
        }
        try {
            return sample();
        } catch (Throwable th) {
            return -2;
        }
    }

    public static void reset() {
        if (loaded) {
            try {
                clear();
            } catch (Throwable th) {
            }
        }
    }

    private static native int sample();
}
