package com.thegwchr.fuzzy;

import android.content.Context;
import android.system.Os;
import android.util.Log;
import java.io.File;
import java.nio.file.Path;

/* loaded from: classes.dex */
public final class NSFileAccess {
    public static void apply(Context context) {
        try {
            File user = GameFolders.user(context);
            scan(user);
            scan(new File(user, "save_sandbox"));
            scan(GameFolders.game(context));
        } catch (Exception e) {
            Log.w("NSFileAccess", "Permission check skipped", e);
        }
    }

    public static void file(File file) {
        if (file != null) {
            try {
                if (file.isFile()) {
                    String name = file.getName();
                    if (name.matches("(?i)(SGTA5[0-9]{4}(\\.bak)?|ns_(story_|test_)?dlclist\\.xml|ns_gameconfig\\.xml|ns_indonesia\\.rpf|custom_(vehicles|skins)\\.txt|pc_settings\\.bin|settings\\.xml)")) {
                        if (!file.setReadable(true, false)) {
                            Log.w("NSFileAccess", "setReadable denied: ".concat(name));
                        }
                        if (!file.setWritable(true, false)) {
                            Log.w("NSFileAccess", "setWritable denied; use NS Trainer Files");
                        }
                        if ((Os.stat(file.getAbsolutePath()).st_mode & 4) == 0) {
                            Log.w("NSFileAccess", "Other-read bit unavailable: ".concat(name));
                        }
                    }
                }
            } catch (Exception e) {
                Log.w("NSFileAccess", "File permission request unavailable", e);
            }
        }
    }

    public static void path(Path path) {
        if (path != null) {
            try {
                file(path.toFile());
            } catch (Exception e) {
            }
        }
    }

    private static void scan(File file) {
        File[] listFiles;
        if (file == null || (listFiles = file.listFiles()) == null) {
            return;
        }
        for (File file2 : listFiles) {
            file(file2);
        }
    }
}
