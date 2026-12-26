package com.thegwchr.fuzzy;

import android.content.Context;

/**
 * Compatibility shim for the one legacy Trainer call site.
 * The old history store is not required for the floating overlay.
 */
@Deprecated
public final class NSHistory {
    private NSHistory() {}

    public static void exit(Context context) {
        // Intentionally no-op: no history files are cleared or rewritten.
    }
}
