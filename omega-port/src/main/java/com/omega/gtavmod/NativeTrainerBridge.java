package com.omega.gtavmod;

/**
 * Version-gated boundary between the overlay and game-native code.
 *
 * The legacy libshv.so has not been proven compatible with the Updated
 * game's native engine. Therefore no native implementation is installed by
 * default. A future adapter must be built and verified for the exact engine
 * build before it can be registered here.
 */
public final class NativeTrainerBridge {
    public interface EngineAdapter {
        boolean isReady();
        boolean isOnlineSession();
        boolean enqueue(String command);
    }

    private static volatile EngineAdapter verifiedAdapter;

    private NativeTrainerBridge() {}

    /** Called only by a version-specific adapter after its ABI checks pass. */
    public static synchronized void installVerifiedAdapter(EngineAdapter adapter) {
        if (adapter == null) throw new IllegalArgumentException("adapter must not be null");
        verifiedAdapter = adapter;
    }

    /** Fail-closed until a matching engine adapter is verified and installed. */
    public static boolean isAvailable() {
        EngineAdapter adapter = verifiedAdapter;
        if (adapter == null) return false;
        try {
            return adapter.isReady() && !adapter.isOnlineSession();
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Commands are never sent in online sessions, and never without a verified adapter. */
    public static boolean enqueue(String command) {
        if (command == null || command.isEmpty()) return false;
        EngineAdapter adapter = verifiedAdapter;
        if (adapter == null) return false;
        try {
            return adapter.isReady() && !adapter.isOnlineSession()
                    && adapter.enqueue(command);
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Test/process reset; does not load or unload native libraries. */
    static synchronized void clearAdapterForTests() {
        verifiedAdapter = null;
    }
}
