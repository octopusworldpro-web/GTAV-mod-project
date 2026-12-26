package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.File;
import java.nio.file.Path;

/**
 * Compatibility shim for the legacy Trainer port.
 *
 * Deliberately does not scan directories, change file permissions, or touch
 * Story/Sandbox saves. Keep this class under the original namespace because
 * legacy call sites reference it until the Trainer package is fully rewritten.
 */
@Deprecated
public final class NSFileAccess {
    private NSFileAccess() {}

    public static void apply(Context context) {
        // Intentionally no-op: legacy permission scanning is not safe to port.
    }

    public static void file(File file) {
        // Intentionally no-op: never chmod game or save files.
    }

    public static void path(Path path) {
        // Intentionally no-op: never chmod game or save files.
    }
}
