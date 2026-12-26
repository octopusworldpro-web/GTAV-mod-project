package com.thegwchr.fuzzy;

import android.util.Log;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

/* loaded from: classes.dex */
public final class NSGraphicsRestore {
    private static void copy(File file, File file2) {
        Files.copy(file.toPath(), file2.toPath(), StandardCopyOption.REPLACE_EXISTING);
    }

    public static void prepare(File file, boolean z) {
        if (file != null) {
            try {
                File file2 = new File(file, "pc_settings.bin");
                File file3 = new File(file, "ns_pre_potato_pc_settings.bak");
                File file4 = new File(file, "ns_potato_active");
                File file5 = new File(file, "ns_graphics_reset_pending");
                if (file5.exists()) {
                    if (file2.isFile()) {
                        copy(file2, new File(file, "ns_graphics_reset_pc_settings.bak"));
                        if (!file2.delete()) {
                            return;
                        }
                    }
                    file4.delete();
                    file3.delete();
                    file5.delete();
                }
                boolean exists = file4.exists();
                if (z) {
                    if (exists) {
                        return;
                    }
                    if (file2.isFile()) {
                        copy(file2, file3);
                    } else {
                        file3.delete();
                    }
                    file4.createNewFile();
                    return;
                }
                if (exists) {
                    if (file2.isFile()) {
                        copy(file2, new File(file, "ns_last_potato_pc_settings.bak"));
                    }
                    if (file3.isFile()) {
                        if (!file3.renameTo(file2)) {
                            return;
                        }
                    } else if (file2.exists() && !file2.delete()) {
                        return;
                    }
                    file4.delete();
                }
            } catch (Exception e) {
                Log.w("NSGraphicsRestore", "Graphics snapshot/restore skipped", e);
            }
        }
    }

    public static void requestReset(File file) {
        if (file != null) {
            try {
                new File(file, "ns_graphics_reset_pending").createNewFile();
            } catch (Exception e) {
                Log.w("NSGraphicsRestore", "Could not schedule graphics reset", e);
            }
        }
    }
}
