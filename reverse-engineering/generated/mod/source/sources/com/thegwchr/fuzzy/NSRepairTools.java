package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* loaded from: classes.dex */
public final class NSRepairTools {
    public static void backup(Context context, File file, boolean z) {
        File file2 = file;
        if (z) {
            file2 = new File(file, "save_sandbox");
        }
        if (file2.exists()) {
            File[] listFiles = file2.listFiles();
            if (listFiles != null) {
                for (File file3 : listFiles) {
                    if (file3.isFile() && file3.getName().matches("SGTA500(0[0-9]|1[0-5])([.]bak)?")) {
                        File file4 = new File(file, "ns_repair_backups");
                        file4.mkdirs();
                        if (file4.isDirectory()) {
                            File createTempFile = File.createTempFile(z ? "Sandbox-" : "Story-", ".zip", file4);
                            try {
                                FileOutputStream fileOutputStream = new FileOutputStream(createTempFile);
                                try {
                                    NSSaveBackup.repairZip(file2, fileOutputStream);
                                    return;
                                } finally {
                                    fileOutputStream.close();
                                }
                            } catch (Throwable th) {
                                createTempFile.delete();
                                throw th;
                            }
                        }
                    }
                }
                return;
            }
            throw new IOException(NSLauncherID.l("Cannot read or back up save folder"));
        }
    }

    public static void clearTemp(Context context) {
        File cacheDir = context.getCacheDir();
        if (cacheDir != null) {
            removeTemp(cacheDir, "driver-import.zip");
            removeTemp(cacheDir, "fuzzy-update.download");
            removeTemp(cacheDir, "fuzzy-update.apk");
        }
    }

    private static void removeTemp(File file, String str) {
        File file2 = new File(file, str);
        if (file2.isFile() && !file2.delete()) {
            throw new IOException(str);
        }
    }
}
