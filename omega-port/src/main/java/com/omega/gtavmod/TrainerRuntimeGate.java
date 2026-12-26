package com.omega.gtavmod;

/**
 * Runtime gate used by the overlay service before it creates any UI or sends
 * a game command. The Android host adapts SharedPreferences to BooleanStore.
 */
public final class TrainerRuntimeGate {
    public interface BooleanStore {
        boolean getBoolean(String key, boolean defaultValue);
    }

    public static final String STORY_ENABLED = "omega_trainer_story_enabled";
    public static final String SANDBOX_ENABLED = "omega_trainer_sandbox_enabled";

    private TrainerRuntimeGate() {}

    public static boolean mayStart(BooleanStore store, TrainerLaunchPolicy.Mode mode,
                                   boolean onlineSession) {
        if (store == null || mode == null || onlineSession) return false;
        String key = mode == TrainerLaunchPolicy.Mode.STORY
                ? STORY_ENABLED : SANDBOX_ENABLED;
        boolean enabled = store.getBoolean(key, TrainerLaunchPolicy.defaultEnabled(mode));
        return TrainerLaunchPolicy.mayStart(mode, enabled, false);
    }
}
