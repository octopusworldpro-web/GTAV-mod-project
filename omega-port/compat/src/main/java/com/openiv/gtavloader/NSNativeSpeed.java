package com.openiv.gtavloader;

/**
 * Inert compatibility stub for the legacy Trainer speed helper.
 *
 * The old JNI library has not been validated against the Updated engine.
 * Keep this legacy class name so old bytecode resolves, but do not load or
 * execute the old native library until a compatible replacement is verified.
 */
@Deprecated
public final class NSNativeSpeed {
    private NSNativeSpeed() {}

    public static int read() {
        return -2; // unavailable: ABI intentionally fail-closed
    }

    public static void reset() {
        // no-op until a version-matched native implementation exists
    }
}
