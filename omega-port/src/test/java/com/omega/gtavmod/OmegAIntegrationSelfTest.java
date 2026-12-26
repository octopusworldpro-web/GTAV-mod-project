package com.omega.gtavmod;

import java.io.File;

/** Run with assertions enabled or invoke main directly. */
public final class OmegAIntegrationSelfTest {
    public static void main(String[] args) throws Exception {
        check(!TrainerLaunchPolicy.defaultEnabled(TrainerLaunchPolicy.Mode.STORY), "Story default OFF");
        check(TrainerLaunchPolicy.defaultEnabled(TrainerLaunchPolicy.Mode.SANDBOX), "Sandbox default ON");
        check(!TrainerLaunchPolicy.mayStart(TrainerLaunchPolicy.Mode.SANDBOX, true, true), "online denied");
        check(!TrainerLaunchPolicy.mayStart(TrainerLaunchPolicy.Mode.STORY, true, true), "Story online denied");

        TrainerRuntimeGate.BooleanStore defaults = (key, fallback) -> fallback;
        check(!TrainerRuntimeGate.mayStart(defaults, TrainerLaunchPolicy.Mode.STORY, false), "Story runtime default OFF");
        check(TrainerRuntimeGate.mayStart(defaults, TrainerLaunchPolicy.Mode.SANDBOX, false), "Sandbox runtime default ON");
        TrainerRuntimeGate.BooleanStore optedIn = (key, fallback) -> true;
        check(TrainerRuntimeGate.mayStart(optedIn, TrainerLaunchPolicy.Mode.STORY, false), "Story explicit opt-in");
        check(!TrainerRuntimeGate.mayStart(optedIn, TrainerLaunchPolicy.Mode.SANDBOX, true), "runtime online deny");

        File root = new File(System.getProperty("java.io.tmpdir"), "omega-test-" + System.nanoTime());
        File story = new File(root, "story");
        File sandbox = new File(root, "sandbox");
        File target = SandboxSaveIsolation.resolveSandboxSave(story, sandbox, "slot1.dat");
        check(target.getPath().startsWith(sandbox.getCanonicalPath() + File.separator), "sandbox containment");
        expect(IllegalArgumentException.class, () -> SandboxSaveIsolation.resolveSandboxSave(story, sandbox, "../story/slot1.dat"));
        expect(IllegalArgumentException.class, () -> SandboxSaveIsolation.resolveSandboxSave(story, sandbox, "sub/slot1.dat"));
        expect(SecurityException.class, () -> SandboxSaveIsolation.resolveSandboxSave(story, story, "slot1.dat"));

        NativeTrainerBridge.clearAdapterForTests();
        check(!NativeTrainerBridge.isAvailable(), "native bridge unavailable without verified adapter");
        check(!NativeTrainerBridge.enqueue("test"), "native command rejected without adapter");
        NativeTrainerBridge.installVerifiedAdapter(new FakeAdapter(true));
        check(!NativeTrainerBridge.isAvailable(), "native bridge unavailable in online session");
        check(!NativeTrainerBridge.enqueue("test"), "native command rejected online");
        NativeTrainerBridge.installVerifiedAdapter(new FakeAdapter(false));
        check(NativeTrainerBridge.isAvailable(), "verified offline adapter available");
        check(NativeTrainerBridge.enqueue("test"), "verified offline adapter accepts command");
        NativeTrainerBridge.clearAdapterForTests();
        check(!NativeTrainerBridge.isAvailable(), "native bridge reset to fail-closed");

        System.out.println("PASS: mode defaults, online deny, sandbox path isolation, traversal rejection, native fail-closed gate");
    }

    private static final class FakeAdapter implements NativeTrainerBridge.EngineAdapter {
        private final boolean online;
        FakeAdapter(boolean online) { this.online = online; }
        public boolean isReady() { return true; }
        public boolean isOnlineSession() { return online; }
        public boolean enqueue(String command) { return true; }
    }

    private static void check(boolean value, String name) {
        if (!value) throw new AssertionError(name);
    }

    private static void expect(Class<? extends Throwable> type, ThrowingRunnable action) throws Exception {
        try { action.run(); } catch (Throwable actual) {
            if (type.isInstance(actual)) return;
            throw actual;
        }
        throw new AssertionError("Expected " + type.getSimpleName());
    }

    private interface ThrowingRunnable { void run() throws Exception; }
}
