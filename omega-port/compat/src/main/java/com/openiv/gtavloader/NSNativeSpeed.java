package com.openiv.gtavloader;

/**
 * JNI compatibility bridge retained at the legacy binary name.
 *
 * The rest of the Trainer can move to com.omega.gtavmod, but
 * libnsspeednative.so exports symbols for this exact class name.
 */
@Deprecated
public final class NSNativeSpeed {
    private static boolean loaded;

    static {
        try {
            System.loadLibrary("nsspeednative");
            loaded = true;
        } catch (Throwable ignored) {
            loaded = false;
        }
    }

    private NSNativeSpeed() {}

    private static native void clear();
    private static native int sample();

    public static int read() {
        if (!loaded) return -2;
        try {
            return sample();
        } catch (Throwable ignored) {
            return -2;
        }
    }

    public static void reset() {
        if (!loaded) return;
        try {
            clear();
        } catch (Throwable ignored) {
            // Keep the overlay stable if the optional native helper is absent.
        }
    }
}
