package com.openiv.gtavloader;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes2.dex */
public final class ImportClick implements View.OnClickListener, Runnable {
    private final Context ctx;

    public ImportClick(Context context) {
        this.ctx = context;
    }

    private static boolean copy(InputStream inputStream, File file) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            byte[] bArr = new byte[ArchiveEntry.AE_IFDIR];
            while (true) {
                int read = inputStream.read(bArr);
                if (read == -1) {
                    fileOutputStream.close();
                    inputStream.close();
                    return true;
                }
                fileOutputStream.write(bArr, 0, read);
            }
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean direct(File file, String str, File file2) {
        try {
            FileInputStream fileInputStream = new FileInputStream(new File(file, str));
            File file3 = new File(file2, str);
            if (!file3.exists()) {
                return copy(fileInputStream, file3);
            }
            fileInputStream.close();
            return true;
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean stage(Context context, String str, File file) {
        try {
            return copy(context.getAssets().open("savedata/" + str), new File(file, str));
        } catch (Throwable th) {
            return false;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Toast.makeText(this.ctx, "Importing save data...", 0).show();
        new Thread(this).start();
    }

    @Override // java.lang.Runnable
    public void run() {
        Context context = this.ctx;
        File externalCacheDir = context.getExternalCacheDir();
        if (externalCacheDir == null) {
            externalCacheDir = context.getCacheDir();
        }
        File file = new File(externalCacheDir, "savedata");
        file.mkdirs();
        String[] strArr = {"SGTA50000", "SGTA50000.bak"};
        for (String str : strArr) {
            stage(context, str, file);
        }
        String absolutePath = file.getAbsolutePath();
        boolean isSuccess = ShellExecutor.runCommand("(D=/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/userdata/save_sandbox; mkdir -p $D; cp -n " + absolutePath + "/SGTA50000* $D/; chmod 777 $D 2>/dev/null; chmod 666 $D/SGTA* 2>/dev/null; [ -f $D/SGTA50000.bak ]) || (D=/data/media/0/Android/data/com.thegwchr.fuzzy/files/userdata/save_sandbox; mkdir -p $D; cp -n " + absolutePath + "/SGTA50000* $D/; chmod 777 $D 2>/dev/null; chmod 666 $D/SGTA* 2>/dev/null; [ -f $D/SGTA50000.bak ])").isSuccess();
        if (!isSuccess) {
            File file2 = new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/userdata/save_sandbox");
            file2.mkdirs();
            isSuccess = true;
            for (String str2 : strArr) {
                if (!direct(file, str2, file2)) {
                    isSuccess = false;
                }
            }
        }
        new Handler(Looper.getMainLooper()).post(new ImportToast(context, isSuccess ? "Import Save Data 100% done: 2 files sent to userdata/save_sandbox/" : "Failed: enable All files access or use the custom directory"));
    }
}
