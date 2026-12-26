package com.omega.gtavmod;

import java.io.File;

/** Run with assertions enabled or invoke main directly. */
public final class OmegAIntegrationSelfTest {
    public static void main(String[] args) throws Exception {
        check(!TrainerLaunchPolicy.defaultEnabled(TrainerLaunchPolicy.Mode.STORY), "Story default OFF");
        check(TrainerLaunchPolicy.defaultEnabled(TrainerLaunchPolicy.Mode.SANDBOX), "Sandbox default ON");
        check(!TrainerLaunchPolicy.mayStart(TrainerLaunchPolicy.Mode.SANDBOX, true, true), "online denied");
        File root = new File(System.getProperty("java.io.tmpdir"), "omega-test-" + System.nanoTime());
        File story = new File(root, "story");
        File sandbox = new File(root, "sandbox");
        File target = SandboxSaveIsolation.resolveSandboxSave(story, sandbox, "slot1.dat");
        check(target.getPath().startsWith(sandbox.getCanonicalPath() + File.separator), "sandbox containment");
        expect(IllegalArgumentException.class, () -> SandboxSaveIsolation.resolveSandboxSave(story, sandbox, "../story/slot1.dat"));
        expect(SecurityException.class, () -> SandboxSaveIsolation.resolveSandboxSave(story, story, "slot1.dat"));
        System.out.println("PASS: launch defaults, online deny, path containment, traversal rejection, root separation");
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
