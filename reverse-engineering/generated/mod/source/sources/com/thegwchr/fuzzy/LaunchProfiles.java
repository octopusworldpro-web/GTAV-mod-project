package com.thegwchr.fuzzy;

import android.app.Activity;
import android.content.Intent;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes4.dex */
public final class LaunchProfiles {
    private static final String MODE_KEY = "com.thegwchr.fuzzy.NS_SANDBOX";
    private static final String[] MOD_CONFIGS = {"ns_dclist.xml", "dlclist.xml", "gameconfig.xml"};
    private static final String STORY_DLC = "ns_story_dlclist.xml";

    private static void ensureSandboxSave(Activity activity, File file) {
        if (new File(file, "SGTA50000").isFile() || new File(file, "SGTA50001").isFile() || new File(file, "SGTA50002").isFile() || new File(file, "SGTA50003").isFile() || new File(file, "SGTA50004").isFile() || new File(file, "SGTA50005").isFile() || new File(file, "SGTA50006").isFile() || new File(file, "SGTA50007").isFile() || new File(file, "SGTA50008").isFile() || new File(file, "SGTA50009").isFile() || new File(file, "SGTA50010").isFile() || new File(file, "SGTA50011").isFile() || new File(file, "SGTA50012").isFile() || new File(file, "SGTA50013").isFile() || new File(file, "SGTA50014").isFile() || new File(file, "SGTA50015").isFile()) {
            return;
        }
        seed(activity, file, "SGTA50000");
        seed(activity, file, "SGTA50000.bak");
        if (!new File(file, "SGTA50000").isFile()) {
            throw new IOException("Sandbox save missing");
        }
    }

    private static void moveAllSaves(File file, File file2) {
        moveSave(file, file2, "SGTA50000");
        moveSave(file, file2, "SGTA50000.bak");
        moveSave(file, file2, "SGTA50001");
        moveSave(file, file2, "SGTA50001.bak");
        moveSave(file, file2, "SGTA50002");
        moveSave(file, file2, "SGTA50002.bak");
        moveSave(file, file2, "SGTA50003");
        moveSave(file, file2, "SGTA50003.bak");
        moveSave(file, file2, "SGTA50004");
        moveSave(file, file2, "SGTA50004.bak");
        moveSave(file, file2, "SGTA50005");
        moveSave(file, file2, "SGTA50005.bak");
        moveSave(file, file2, "SGTA50006");
        moveSave(file, file2, "SGTA50006.bak");
        moveSave(file, file2, "SGTA50007");
        moveSave(file, file2, "SGTA50007.bak");
        moveSave(file, file2, "SGTA50008");
        moveSave(file, file2, "SGTA50008.bak");
        moveSave(file, file2, "SGTA50009");
        moveSave(file, file2, "SGTA50009.bak");
        moveSave(file, file2, "SGTA50010");
        moveSave(file, file2, "SGTA50010.bak");
        moveSave(file, file2, "SGTA50011");
        moveSave(file, file2, "SGTA50011.bak");
        moveSave(file, file2, "SGTA50012");
        moveSave(file, file2, "SGTA50012.bak");
        moveSave(file, file2, "SGTA50013");
        moveSave(file, file2, "SGTA50013.bak");
        moveSave(file, file2, "SGTA50014");
        moveSave(file, file2, "SGTA50014.bak");
        moveSave(file, file2, "SGTA50015");
        moveSave(file, file2, "SGTA50015.bak");
    }

    private static void moveAutosaves(File file, File file2) {
        moveSave(file, file2, "SGTA50015");
        moveSave(file, file2, "SGTA50015.bak");
    }

    private static void moveSave(File file, File file2, String str) {
        File file3 = new File(file, str);
        if (file3.exists()) {
            File file4 = new File(file2, str);
            if (file4.exists() || !file3.renameTo(file4)) {
                throw new IOException("Autosave move failed or destination exists");
            }
        }
    }

    private static String nsProfileFile(Activity activity) {
        String stringExtra = activity.getIntent().getStringExtra("ns_gameconfig_profile");
        if ("default".equals(stringExtra)) {
            return null;
        }
        if ("custom_ns".equals(stringExtra)) {
            return "custom_ns_gameconfig.xml";
        }
        if ("balanced_plus".equals(stringExtra)) {
            return "balanced_plus_gameconfig.xml";
        }
        if ("extreme".equals(stringExtra)) {
            return "extreme_gameconfig.xml";
        }
        if ("balanced".equals(stringExtra)) {
            return "balanced_gameconfig.xml";
        }
        return null;
    }

    private static void protectAutosave(File file, boolean z) {
        File file2 = new File(file, ".ns_story_autosave");
        boolean exists = file2.exists();
        if (z) {
            if (!exists) {
                ensureFolder(file2);
                moveAutosaves(file, file2);
                return;
            }
        } else if (!exists) {
            return;
        }
        moveAutosaves(file, Files.createTempDirectory(file.toPath(), ".ns_sandbox_autosave_", new FileAttribute[0]).toFile());
        if (z) {
            return;
        }
        moveAutosaves(file2, file);
        file2.delete();
    }

    public static void setGameconfigProfile(Activity activity, Intent intent) {
        intent.putExtra("ns_gameconfig_profile", activity.getSharedPreferences("launcher", 0).getString("ns_gameconfig_profile", "default"));
    }

    private static void switchSaves(Activity activity, File file, boolean z) {
        if (z) {
            File file2 = new File(file, "save_sandbox");
            ensureFolder(file2);
            ensureSandboxSave(activity, file2);
        }
    }

    public static void setSandbox(Intent intent, boolean z) {
        intent.putExtra(MODE_KEY, z);
    }

    public static File resolve(Activity activity, File file) {
        String str;
        Intent intent = activity.getIntent();
        boolean z = false;
        if (intent != null && intent.getBooleanExtra(MODE_KEY, false)) {
            z = true;
        }
        try {
            ensureFolder(file);
            switchSaves(activity, file, z);
            File file2 = new File(file, "ns_gameconfig.xml");
            if (z) {
                str = nsProfileFile(activity);
                if (str == null) {
                    if (!file2.exists() || file2.delete()) {
                        return file;
                    }
                    throw new IOException("Could not remove Sandbox gameconfig override");
                }
            } else {
                str = "ori_gameconfig.xml";
            }
            InputStream open = activity.getAssets().open("savedata/test/" + str);
            try {
                install(open, file2);
                if (open != null) {
                    open.close();
                }
                return file;
            } catch (Throwable th) {
                if (open != null) {
                    try {
                        open.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException | SecurityException e) {
            throw new IllegalStateException("Could not prepare NS gameconfig", e);
        }
    }

    public static boolean prepare(Activity activity, File file, boolean z) {
        try {
            if (z) {
                ensureFolder(file);
                Files.deleteIfExists(new File(file, STORY_DLC).toPath());
            } else {
                ensureFolder(file);
                InputStream open = activity.getAssets().open("savedata/ns_story_dlclist.xml");
                try {
                    install(open, new File(file, STORY_DLC));
                    if (open != null) {
                        open.close();
                    }
                } finally {
                }
            }
            return true;
        } catch (IOException | SecurityException e) {
            Log.e("NSLaunchProfiles", "Could not prepare game profile", e);
            NSBanner.show(activity, z ? "Could not prepare GTA Sandbox save data." : "Could not enable Story Safe.", 1);
            return false;
        }
    }

    public static boolean matchesStorySafeList(Activity activity, File file) throws IOException {
        InputStream open = activity.getAssets().open("savedata/ns_story_dlclist.xml");
        try {
            for (byte b : Files.readAllBytes(file.toPath())) {
                if (open.read() != (b & 255)) {
                    if (open != null) {
                        open.close();
                    }
                    return false;
                }
            }
            boolean z = open.read() == -1;
            if (open != null) {
                open.close();
            }
            return z;
        } catch (Throwable th) {
            if (open != null) {
                try {
                    open.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private static void ensureFolder(File file) throws IOException {
        if (!file.isDirectory() && !file.mkdirs()) {
            throw new IOException("Could not create " + file);
        }
    }

    private static void seed(Activity activity, File file, String str) throws IOException {
        File file2 = new File(file, str);
        if (!file2.exists()) {
            InputStream open = activity.getAssets().open("savedata/" + str);
            try {
                install(open, file2);
                if (open != null) {
                    open.close();
                }
            } catch (Throwable th) {
                if (open != null) {
                    try {
                        open.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
    }

    public static void install(InputStream inputStream, File file) throws IOException {
        File createTempFile = File.createTempFile(".ns-", ".tmp", file.getParentFile());
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(createTempFile);
            try {
                byte[] bArr = new byte[ArchiveEntry.AE_IFDIR];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read != -1) {
                        fileOutputStream.write(bArr, 0, read);
                    } else {
                        fileOutputStream.close();
                        Path path = createTempFile.toPath();
                        Path path2 = file.toPath();
                        Files.move(path, path2, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
                        NSFileAccess.file(path2.toFile());
                        return;
                    }
                }
            } finally {
            }
        } finally {
            Files.deleteIfExists(createTempFile.toPath());
        }
    }
}
