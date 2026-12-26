package com.omega.gtavmod;

/**
 * Pure policy for deciding whether the OmegA overlay may start.
 * The caller supplies the selected launch mode and persisted opt-in.
 * No native checks, online restrictions, or game-engine state are bypassed.
 */
public final class TrainerLaunchPolicy {
    public enum Mode { STORY, SANDBOX }
    private TrainerLaunchPolicy() {}

    /** Sandbox defaults to enabled; Story defaults to disabled. */
    public static boolean defaultEnabled(Mode mode) {
        if (mode == null) throw new IllegalArgumentException("mode must not be null");
        return mode == Mode.SANDBOX;
    }

    /** Online sessions always deny Trainer, regardless of the saved toggle. */
    public static boolean mayStart(Mode mode, boolean userEnabled, boolean onlineSession) {
        if (mode == null || onlineSession) return false;
        return userEnabled;
    }
}
