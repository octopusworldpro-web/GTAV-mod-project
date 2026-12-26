package com.thegwchr.fuzzy;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import android.widget.Toast;
import java.io.File;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.CopyOption;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

/* loaded from: classes.dex */
public class NSApplication extends Application {
    /* JADX WARN: Code restructure failed: missing block: B:12:0x005a, code lost:
    
        r0.edit().putBoolean("done", true).apply();
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x0068, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void nsAutoImportSave(Context context) {
        try {
            SharedPreferences sharedPreferences = context.getSharedPreferences("ns_save_import", 0);
            if (sharedPreferences.getBoolean("done", false)) {
                return;
            }
            File user = GameFolders.user(context);
            user.mkdirs();
            String[] list = user.list();
            if (list == null) {
                return;
            }
            int length = list.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    String[] list2 = context.getAssets().list("savedata");
                    if (list2 == null || (list2.length) < 4) {
                        return;
                    }
                    for (String str : list2) {
                        if (str.startsWith("SGTA")) {
                            nsCopySave(context, user, str);
                        }
                    }
                    Toast.makeText(context, "Save game berhasil diimpor", 1).show();
                } else if (list[i].startsWith("SGTA")) {
                    break;
                } else {
                    i++;
                }
            }
        } catch (Exception e) {
            Log.e("NS_SaveImport", "Import failed", e);
            Toast.makeText(context, "Import save gagal; periksa userdata", 1).show();
        }
    }

    private static void nsCopySave(Context context, File file, String str) {
        File file2 = new File(file, str);
        if (file2.exists()) {
            return;
        }
        File createTempFile = File.createTempFile("ns-save-", ".tmp", file);
        InputStream inputStream = null;
        try {
            InputStream open = context.getAssets().open("savedata/".concat(str));
            Path path = createTempFile.toPath();
            Files.copy(open, path, StandardCopyOption.REPLACE_EXISTING);
            open.close();
            inputStream = null;
            Files.move(path, file2.toPath(), new CopyOption[0]);
        } catch (Throwable th) {
            createTempFile.delete();
            if (inputStream != null) {
                inputStream.close();
            }
            throw th;
        }
    }

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        if (Application.getProcessName().equals(getPackageName())) {
            try {
                File user = GameFolders.user(this);
                user.mkdirs();
                nsCopySave(this, user, new String("ns_dlclist.xml".getBytes(), StandardCharsets.UTF_8));
                nsCopySave(this, user, new String("ns_gameconfig.xml".getBytes(), StandardCharsets.UTF_8));
            } catch (Throwable th) {
                Log.e("NS_SaveImport", new String("Default mod XML import failed".getBytes(), StandardCharsets.UTF_8), th);
            }
        }
    }
}
