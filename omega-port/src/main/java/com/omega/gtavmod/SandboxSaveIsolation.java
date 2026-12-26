package com.omega.gtavmod;

import java.io.File;
import java.io.IOException;

/** Resolves Sandbox saves in a dedicated directory; never changes Story saves. */
public final class SandboxSaveIsolation {
    private SandboxSaveIsolation() {}

    public static File resolveSandboxSave(File storySaveDirectory, File sandboxSaveDirectory,
                                          String saveFileName) throws IOException {
        if (storySaveDirectory == null || sandboxSaveDirectory == null)
            throw new IllegalArgumentException("Save directories must not be null");
        if (saveFileName == null || saveFileName.isEmpty() || ".".equals(saveFileName)
                || "..".equals(saveFileName) || saveFileName.contains("/")
                || saveFileName.contains("\\"))
            throw new IllegalArgumentException("Save name must be a single safe path segment");

        File storyRoot = storySaveDirectory.getCanonicalFile();
        File sandboxRoot = sandboxSaveDirectory.getCanonicalFile();
        String story = storyRoot.getPath();
        String sandbox = sandboxRoot.getPath();
        if (sandbox.equals(story) || sandbox.startsWith(story + File.separator)
                || story.startsWith(sandbox + File.separator))
            throw new SecurityException("Story and Sandbox save roots must be separate");

        File target = new File(sandboxRoot, saveFileName).getCanonicalFile();
        if (!target.getPath().startsWith(sandbox + File.separator))
            throw new SecurityException("Sandbox save escaped its dedicated directory");
        return target;
    }
}
