package com.thegwchr.fuzzy;

import android.app.ProgressDialog;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.view.View;
import android.widget.LinearLayout;
import com.thegwchr.fuzzy.GtaFrontend;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Locale;
import java.util.UUID;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes.dex */
public final class NSSaveBackup implements View.OnClickListener, Runnable {
    private int code;
    private LauncherActivity host;
    private String message;
    private boolean notify;
    private ProgressDialog progress;
    private Uri uri;

    private NSSaveBackup(LauncherActivity launcherActivity, int i) {
        this.host = launcherActivity;
        this.code = i;
    }

    private static void cleanWork(File file) {
        File[] listFiles;
        try {
            if (!file.isDirectory() || (listFiles = file.listFiles()) == null) {
                return;
            }
            for (File file2 : listFiles) {
                if (!file2.isFile() || !valid(file2.getName())) {
                    return;
                }
            }
            for (File file3 : listFiles) {
                file3.delete();
            }
            file.delete();
        } catch (Exception e) {
        }
    }

    private static int copy(InputStream inputStream, OutputStream outputStream) {
        byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
        int i = 0;
        while (true) {
            int read = inputStream.read(bArr);
            if (read < 0) {
                return i;
            }
            i += read;
            if (i > 4194304) {
                fail(NSLauncherID.l("Save file exceeds 4 MB"));
            }
            outputStream.write(bArr, 0, read);
        }
    }

    private String displayName() {
        try {
            Cursor query = this.host.getContentResolver().query(this.uri, new String[]{"_display_name"}, null, null, null);
            if (query != null) {
                try {
                    if (query.moveToFirst()) {
                        String string = query.getString(0);
                        query.close();
                        if (string != null) {
                            return string;
                        }
                    } else {
                        query.close();
                    }
                } catch (Throwable th) {
                    query.close();
                }
            }
        } catch (Exception e) {
        }
        String lastPathSegment = this.uri.getLastPathSegment();
        return lastPathSegment != null ? new File(lastPathSegment).getName() : lastPathSegment;
    }

    private void exportSave(File file) {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            fail(NSLauncherID.l("Save folder is empty"));
        }
        ZipOutputStream zipOutputStream = new ZipOutputStream(this.host.getContentResolver().openOutputStream(this.uri));
        int i = 0;
        for (File file2 : listFiles) {
            try {
                if (file2.isFile()) {
                    String name = file2.getName();
                    if (valid(name)) {
                        zipOutputStream.putNextEntry(new ZipEntry(name));
                        FileInputStream fileInputStream = new FileInputStream(file2);
                        int copy = copy(fileInputStream, zipOutputStream);
                        fileInputStream.close();
                        nonempty(copy);
                        zipOutputStream.closeEntry();
                        i++;
                    }
                }
            } finally {
                zipOutputStream.close();
            }
        }
        nonempty(i);
    }

    private static void fail(String str) {
        throw new IOException(str);
    }

    private static void finishBackup(File file, File file2) {
        File[] listFiles = file2.listFiles();
        if (listFiles != null) {
            if (listFiles.length == 0) {
                file2.delete();
                return;
            }
            File file3 = new File(file, file2.getName().replace(".ns_save_backup_r3_pending_", ".ns_save_backup_r3_"));
            if (file2.renameTo(file3)) {
                pruneWork(file, "[.]ns_save_backup_r3_[0-9a-fA-F-]{36}", file3);
            }
        }
    }

    private File folder() {
        File user = GameFolders.user(this.host);
        return this.code >= 25906 ? new File(user, "save_sandbox") : user;
    }

    private void importSave(File file) {
        makeDir(file);
        pruneWork(file, "[.]ns_import_[0-9a-fA-F-]{36}", null);
        File unique = unique(file, ".ns_import_");
        try {
            importStaged(file, unique);
        } finally {
            cleanWork(unique);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:51:0x006d A[Catch: all -> 0x0118, TryCatch #0 {all -> 0x0118, blocks: (B:42:0x0026, B:44:0x002c, B:46:0x003e, B:49:0x0067, B:51:0x006d, B:58:0x0078, B:54:0x0081, B:62:0x0048, B:65:0x004e, B:68:0x005d, B:71:0x0063, B:76:0x008b), top: B:41:0x0026 }] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x0081 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void importStaged(File file, File file2) {
        String displayName = displayName();
        if (displayName == null || !valid(displayName)) {
            ZipInputStream zipInputStream = new ZipInputStream(this.host.getContentResolver().openInputStream(this.uri));
            String str = null;
            int i = 0;
            while (true) {
                try {
                    ZipEntry nextEntry = zipInputStream.getNextEntry();
                    if (nextEntry == null) {
                        break;
                    }
                    String name = nextEntry.getName();
                    String lowerCase = name.toLowerCase(Locale.ROOT);
                    String str2 = "story/";
                    if (!lowerCase.startsWith("story/")) {
                        str2 = "sandbox/";
                        if (!lowerCase.startsWith("sandbox/")) {
                            if (!valid(name)) {
                                File file3 = new File(file2, name);
                                if (!file3.exists()) {
                                    writeStage(zipInputStream, file3);
                                    zipInputStream.closeEntry();
                                    i++;
                                }
                            }
                            fail(NSLauncherID.l("Invalid or mixed-mode backup ZIP"));
                        }
                    }
                    if (str == null || str.equals(str2)) {
                        str = str2;
                        name = name.substring(str2.length());
                        if (nextEntry.isDirectory()) {
                            if (name.isEmpty()) {
                                zipInputStream.closeEntry();
                            }
                        } else if (!valid(name)) {
                        }
                    }
                    fail(NSLauncherID.l("Invalid or mixed-mode backup ZIP"));
                } finally {
                    zipInputStream.close();
                }
            }
            nonempty(i);
        } else {
            stageRaw(file2, displayName);
        }
        File unique = unique(file, ".ns_save_backup_r3_pending_");
        File[] listFiles = file2.listFiles();
        int length = listFiles.length;
        for (File file4 : listFiles) {
            String name2 = file4.getName();
            File file5 = new File(file, name2);
            if (file5.exists()) {
                File file6 = new File(unique, name2);
                FileInputStream fileInputStream = new FileInputStream(file5);
                FileOutputStream fileOutputStream = new FileOutputStream(file6);
                copy(fileInputStream, fileOutputStream);
                fileInputStream.close();
                fileOutputStream.close();
            }
        }
        int i2 = 0;
        while (i2 < length) {
            File file7 = listFiles[i2];
            if (!file7.renameTo(new File(file, file7.getName()))) {
                i2 = 0;
                while (i2 < length) {
                    File file8 = listFiles[i2];
                    if (!file8.exists()) {
                        String name3 = file8.getName();
                        File file9 = new File(file, name3);
                        File file10 = new File(unique, name3);
                        if (file10.exists()) {
                            file10.renameTo(file9);
                        } else {
                            file9.delete();
                        }
                    }
                    i2++;
                }
                fail(NSLauncherID.l("Could not restore save; previous files backed up"));
            }
            i2++;
        }
        finishBackup(file, unique);
    }

    private static void makeDir(File file) {
        if (file.isDirectory() || file.mkdirs()) {
            return;
        }
        fail(NSLauncherID.l("Could not create save folder"));
    }

    private static void nonempty(int i) {
        if (i <= 0) {
            fail(NSLauncherID.l("No valid save files found"));
        }
    }

    private static String prefix(int i) {
        return i >= 25906 ? "sandbox/" : "story/";
    }

    private static void pruneWork(File file, String str, File file2) {
        try {
            File[] listFiles = file.listFiles();
            if (listFiles != null) {
                for (File file3 : listFiles) {
                    if (!file3.equals(file2) && file3.getName().matches(str)) {
                        cleanWork(file3);
                    }
                }
            }
        } catch (Exception e) {
        }
    }

    public static void repairZip(File file, OutputStream outputStream) {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            fail(NSLauncherID.l("Save folder is empty"));
        }
        ZipOutputStream zipOutputStream = new ZipOutputStream(outputStream);
        int i = 0;
        for (File file2 : listFiles) {
            try {
                if (file2.isFile()) {
                    String name = file2.getName();
                    if (valid(name)) {
                        zipOutputStream.putNextEntry(new ZipEntry(name));
                        FileInputStream fileInputStream = new FileInputStream(file2);
                        int copy = copy(fileInputStream, zipOutputStream);
                        fileInputStream.close();
                        nonempty(copy);
                        zipOutputStream.closeEntry();
                        i++;
                    }
                }
            } finally {
                zipOutputStream.close();
            }
        }
        nonempty(i);
    }

    public static boolean result(LauncherActivity launcherActivity, int i, int i2, Intent intent) {
        Uri data;
        if (i < 25904 || i > 25907) {
            return false;
        }
        if (i2 != -1 || intent == null || (data = intent.getData()) == null) {
            return true;
        }
        NSSaveBackup nSSaveBackup = new NSSaveBackup(launcherActivity, i);
        nSSaveBackup.uri = data;
        nSSaveBackup.progress = ProgressDialog.show(launcherActivity, NSLauncherID.l("Save Data"), NSLauncherID.l("Please wait..."), true, false);
        new Thread(nSSaveBackup).start();
        return true;
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x0011, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void rows(LauncherActivity launcherActivity, LinearLayout linearLayout) {
        String l;
        linearLayout.addView(GtaFrontend.sectionHeader(launcherActivity, NSLauncherID.l("STORY SAVE DATA")));
        int i = 0;
        while (true) {
            switch (i) {
                case 0:
                    l = NSLauncherID.l("Export Story Data");
                    break;
                case 1:
                    l = NSLauncherID.l("Import Story Data");
                    break;
                case 2:
                    linearLayout.addView(GtaFrontend.sectionHeader(launcherActivity, NSLauncherID.l("SANDBOX SAVE DATA")));
                    l = NSLauncherID.l("Export Sandbox Data");
                    break;
                case 3:
                    l = NSLauncherID.l("Import Sandbox Data");
                    break;
            }
            View row = new GtaFrontend.Row(launcherActivity, l);
            row.setOnClickListener(new NSSaveBackup(launcherActivity, i + 25904));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = GtaFrontend.dp(launcherActivity, 2.0f);
            linearLayout.addView(row, layoutParams);
            i++;
        }
    }

    private void stageRaw(File file, String str) {
        File file2 = new File(file, str);
        InputStream openInputStream = this.host.getContentResolver().openInputStream(this.uri);
        if (openInputStream == null) {
            fail(NSLauncherID.l("Could not open save file"));
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                nonempty(copy(openInputStream, fileOutputStream));
                fileOutputStream.close();
                openInputStream.close();
            } catch (Throwable th) {
                th = th;
                fileOutputStream.close();
                openInputStream.close();
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    private static File unique(File file, String str) {
        File file2 = new File(file, str + UUID.randomUUID().toString());
        makeDir(file2);
        return file2;
    }

    private static boolean valid(String str) {
        return str.matches("SGTA500(0[0-9]|1[0-5])([.]bak)?");
    }

    private static void writeStage(InputStream inputStream, File file) {
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            nonempty(copy(inputStream, fileOutputStream));
        } finally {
            fileOutputStream.close();
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Intent intent;
        try {
            int i = this.code;
            int i2 = i & 1;
            if (i2 == 0) {
                intent = new Intent("android.intent.action.CREATE_DOCUMENT");
                intent.putExtra("android.intent.extra.TITLE", i >= 25906 ? "NS_Sandbox_Save.zip" : "NS_Story_Save.zip");
            } else {
                intent = new Intent("android.intent.action.OPEN_DOCUMENT");
            }
            intent.addCategory("android.intent.category.OPENABLE");
            intent.setType(i2 != 0 ? "*/*" : "application/zip");
            this.host.startActivityForResult(intent, i);
        } catch (Exception e) {
            NSBanner.show(this.host, NSLauncherID.l("Could not open file picker"), 1);
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        String l;
        if (this.notify) {
            this.progress.dismiss();
            NSBanner.show(this.host, this.message, 1);
            return;
        }
        try {
            File folder = folder();
            if ((this.code & 1) == 0) {
                exportSave(folder);
                l = NSLauncherID.l("Export successful");
            } else {
                importSave(folder);
                NSFileAccess.apply(this.host);
                l = NSLauncherID.l("Import successful; matching saves replaced");
            }
            this.message = l;
        } catch (Exception e) {
            String message = e.getMessage();
            String l2 = NSLauncherID.l("Save operation failed: ");
            if (message != null) {
                l2 = l2.concat(message);
            }
            this.message = l2;
        }
        this.notify = true;
        this.host.runOnUiThread(this);
    }
}
