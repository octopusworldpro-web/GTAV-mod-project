package com.openiv.gtavloader;

import android.app.usage.UsageStats;
import android.app.usage.UsageStatsManager;
import android.content.Context;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes2.dex */
public class ShellExecutor {
    public static final String GAME_PKG = "com.thegwchr.fuzzy";
    public static final String LAUNCHER_ACT = "com.thegwchr.fuzzy.LauncherActivity";
    private static final String TAG = "OpenIVLoader";
    private static volatile boolean sAutoInjectRunning = false;
    private static volatile long sLastAttachAttempt = 0;

    public static class CommandResult {
        public final int exitCode;
        public final String stderr;
        public final String stdout;

        public CommandResult(int i, String str, String str2) {
            this.exitCode = i;
            this.stdout = str == null ? "" : str;
            this.stderr = str2 == null ? "" : str2;
        }

        public boolean isSuccess() {
            return this.exitCode == 0;
        }

        public String toString() {
            String str;
            int i = this.exitCode;
            String str2 = "";
            if (this.stdout.isEmpty()) {
                str = "";
            } else {
                str = this.stdout + "\n";
            }
            if (!this.stderr.isEmpty()) {
                str2 = "[err] " + this.stderr;
            }
            return "[exit=" + i + "]\n" + str + str2;
        }
    }

    public static boolean canDetectForeground(Context context) {
        if (isRootAvailable()) {
            return true;
        }
        try {
            UsageStatsManager usageStatsManager = (UsageStatsManager) context.getSystemService("usagestats");
            if (usageStatsManager != null) {
                long currentTimeMillis = System.currentTimeMillis();
                List<UsageStats> queryUsageStats = usageStatsManager.queryUsageStats(0, currentTimeMillis - 5000, currentTimeMillis);
                if (queryUsageStats != null) {
                    if (!queryUsageStats.isEmpty()) {
                        return true;
                    }
                }
                return false;
            }
        } catch (Throwable th) {
        }
        return false;
    }

    public static boolean isGameForeground(Context context) {
        if (isRootAvailable()) {
            try {
                CommandResult runCommands = runCommands(Arrays.asList("dumpsys window displays | grep mFocusedApp"));
                Log.i("NS_DEBUG", "dumpsys focused: exit=" + (runCommands != null ? runCommands.exitCode : -1) + " out=[" + (runCommands != null ? runCommands.stdout : "") + "]");
                if (runCommands != null && runCommands.stdout != null && !runCommands.stdout.isEmpty()) {
                    boolean contains = runCommands.stdout.contains(GAME_PKG);
                    Log.i("NS_DEBUG", "isGameForeground: " + contains);
                    return contains;
                }
            } catch (Throwable th) {
                Log.w("NS_DEBUG", "isGameForeground check failed: " + th.getMessage(), th);
            }
        } else {
            Log.w("NS_DEBUG", "isGameForeground: root unavailable");
        }
        try {
            UsageStatsManager usageStatsManager = (UsageStatsManager) context.getSystemService("usagestats");
            if (usageStatsManager != null) {
                long currentTimeMillis = System.currentTimeMillis();
                List<UsageStats> queryUsageStats = usageStatsManager.queryUsageStats(0, currentTimeMillis - 5000, currentTimeMillis);
                if (queryUsageStats != null && !queryUsageStats.isEmpty()) {
                    UsageStats usageStats = null;
                    for (UsageStats usageStats2 : queryUsageStats) {
                        if (usageStats == null || usageStats2.getLastTimeUsed() > usageStats.getLastTimeUsed()) {
                            usageStats = usageStats2;
                        }
                    }
                    if (usageStats != null && usageStats.getPackageName() != null) {
                        return GAME_PKG.equals(usageStats.getPackageName());
                    }
                }
            }
        } catch (Throwable th2) {
        }
        return false;
    }

    public static boolean isRootAvailable() {
        try {
            Process exec = Runtime.getRuntime().exec(new String[]{"su", "-c", "id"});
            String readLine = new BufferedReader(new InputStreamReader(exec.getInputStream())).readLine();
            exec.waitFor();
            if (readLine != null) {
                return readLine.contains("uid=0");
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    private static Process spawnShell() throws Exception {
        if (!isRootAvailable()) {
            return Runtime.getRuntime().exec("sh");
        }
        return Runtime.getRuntime().exec("su");
    }

    public static CommandResult runCommands(List<String> list) {
        Process process;
        try {
            process = spawnShell();
        } catch (Throwable th) {
            th = th;
            process = null;
        }
        try {
            OutputStream outputStream = process.getOutputStream();
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                outputStream.write((it.next() + "\n").getBytes("UTF-8"));
            }
            outputStream.write("exit\n".getBytes("UTF-8"));
            outputStream.flush();
            outputStream.close();
            StringBuilder sb = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                sb.append(readLine).append("\n");
            }
            bufferedReader.close();
            BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(process.getErrorStream()));
            while (true) {
                String readLine2 = bufferedReader2.readLine();
                if (readLine2 == null) {
                    break;
                }
                sb2.append(readLine2).append("\n");
            }
            bufferedReader2.close();
            return new CommandResult(process.waitFor(), sb.toString().trim(), sb2.toString().trim());
        } catch (Throwable th2) {
            th = th2;
            try {
                Log.e(TAG, "Error executing commands", th);
                CommandResult commandResult = new CommandResult(-1, "", th.getMessage());
                if (process != null) {
                    try {
                        process.destroy();
                    } catch (Throwable th3) {
                    }
                }
                return commandResult;
            } finally {
                if (process != null) {
                    try {
                        process.destroy();
                    } catch (Throwable th4) {
                    }
                }
            }
        }
    }

    public static CommandResult runCommand(String str) {
        return runCommands(Arrays.asList(str));
    }

    public static boolean writeAssetToFile(Context context, String str, File file) {
        try {
            if (file.getParentFile() != null && !file.getParentFile().exists()) {
                file.getParentFile().mkdirs();
            }
            InputStream open = context.getAssets().open(str);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                try {
                    byte[] bArr = new byte[ArchiveEntry.AE_IFDIR];
                    while (true) {
                        int read = open.read(bArr);
                        if (read == -1) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, read);
                    }
                    fileOutputStream.flush();
                    fileOutputStream.close();
                    if (open != null) {
                        open.close();
                    }
                    file.setReadable(true, false);
                    file.setExecutable(true, false);
                    return true;
                } finally {
                }
            } finally {
            }
        } catch (Throwable th) {
            Log.w(TAG, "writeAssetToFile failed for " + str + ": " + th.getMessage());
            return false;
        }
    }

    public static String deployAssetLibrary(Context context, String str, StringBuilder sb) {
        sb.append("Extracting and installing ").append(str).append("...\n");
        File externalFilesDir = context.getExternalFilesDir(null);
        File file = externalFilesDir != null ? new File(externalFilesDir, str) : null;
        if (file != null) {
            writeAssetToFile(context, str, file);
        }
        File file2 = new File(context.getFilesDir(), str);
        writeAssetToFile(context, str, file2);
        try {
            context.getFilesDir().setExecutable(true, false);
            context.getFilesDir().setReadable(true, false);
        } catch (Throwable th) {
        }
        File file3 = new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files");
        if (file3.exists()) {
            writeAssetToFile(context, str, new File(file3, str));
        }
        String absolutePath = file != null ? file.getAbsolutePath() : "";
        String absolutePath2 = file2.getAbsolutePath();
        String str2 = "/sdcard/Android/data/" + context.getPackageName() + "/files/" + str;
        String str3 = "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/" + str;
        ArrayList arrayList = new ArrayList();
        arrayList.add("run-as com.thegwchr.fuzzy mkdir -p /data/user/0/com.thegwchr.fuzzy/files 2>/dev/null");
        arrayList.add("mkdir -p /data/user/0/com.thegwchr.fuzzy/files 2>/dev/null");
        arrayList.add("run-as com.thegwchr.fuzzy cp " + str3 + " /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        arrayList.add("run-as com.thegwchr.fuzzy cp " + ("/sdcard/Android/data/com.thegwchr.fuzzy/files/" + str) + " /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        if (!absolutePath.isEmpty()) {
            arrayList.add("run-as com.thegwchr.fuzzy cp " + absolutePath + " /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        }
        arrayList.add("run-as com.thegwchr.fuzzy cp " + str2 + " /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        arrayList.add("run-as com.thegwchr.fuzzy cp " + absolutePath2 + " /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        arrayList.add("rm -f /data/local/tmp/" + str + " 2>/dev/null");
        if (!absolutePath.isEmpty()) {
            arrayList.add("cp " + absolutePath + " /data/local/tmp/" + str + " 2>/dev/null");
        }
        arrayList.add("cp " + str2 + " /data/local/tmp/" + str + " 2>/dev/null");
        arrayList.add("cp " + str3 + " /data/local/tmp/" + str + " 2>/dev/null");
        arrayList.add("cp " + absolutePath2 + " /data/local/tmp/" + str + " 2>/dev/null");
        arrayList.add("chmod 777 /data/local/tmp/" + str + " 2>/dev/null");
        arrayList.add("if [ ! -f /data/user/0/com.thegwchr.fuzzy/files/" + str + " ]; then run-as com.thegwchr.fuzzy cp /data/local/tmp/" + str + " /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null; fi");
        arrayList.add("if [ ! -f /data/user/0/com.thegwchr.fuzzy/files/" + str + " ]; then cp /data/local/tmp/" + str + " /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null; fi");
        arrayList.add("run-as com.thegwchr.fuzzy chmod 755 /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        arrayList.add("chmod 755 /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        arrayList.add("restorecon /data/user/0/com.thegwchr.fuzzy/files/" + str + " 2>/dev/null");
        arrayList.add("if run-as com.thegwchr.fuzzy [ -f /data/user/0/com.thegwchr.fuzzy/files/" + str + " ]; then echo 'LOC:IN_APP'; elif [ -f /data/user/0/com.thegwchr.fuzzy/files/" + str + " ]; then echo 'LOC:IN_APP'; else echo 'LOC:MISSING'; fi");
        runCommands(arrayList);
        String str4 = "/data/user/0/com.thegwchr.fuzzy/files/" + str;
        sb.append("Success: ").append(str).append(" -> ").append(str4).append("\n");
        return str4;
    }

    public static void deployAndStartWatchDaemon(Context context, String str) {
        try {
            File file = new File(context.getFilesDir(), "openiv_daemon");
            writeAssetToFile(context, "openiv_daemon", file);
            runCommand("cp " + file.getAbsolutePath() + " /data/local/tmp/openiv_daemon 2>/dev/null ; chmod 755 /data/local/tmp/openiv_daemon");
        } catch (Throwable th) {
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add("pkill -f openiv_daemon 2>/dev/null");
        arrayList.add("pkill -f openiv_watch 2>/dev/null");
        arrayList.add("chmod 755 /data/local/tmp/openiv_daemon 2>/dev/null");
        arrayList.add("nohup /data/local/tmp/openiv_daemon </dev/null >/dev/null 2>&1 &");
        arrayList.add("echo '#!/system/bin/sh' > /data/local/tmp/openiv_watch.sh");
        arrayList.add("echo 'LIB=\"" + str + "\"' >> /data/local/tmp/openiv_watch.sh");
        arrayList.add("echo 'while true; do' >> /data/local/tmp/openiv_watch.sh");
        arrayList.add("echo '    if cmd activity attach-agent com.thegwchr.fuzzy:game \"$LIB\" 2>/dev/null; then' >> /data/local/tmp/openiv_watch.sh");
        arrayList.add("echo '        sleep 2' >> /data/local/tmp/openiv_watch.sh");
        arrayList.add("echo '    fi' >> /data/local/tmp/openiv_watch.sh");
        arrayList.add("echo '    sleep 0.02' >> /data/local/tmp/openiv_watch.sh");
        arrayList.add("echo 'done' >> /data/local/tmp/openiv_watch.sh");
        arrayList.add("chmod 755 /data/local/tmp/openiv_watch.sh");
        arrayList.add("nohup /system/bin/sh /data/local/tmp/openiv_watch.sh </dev/null >/dev/null 2>&1 &");
        runCommands(arrayList);
    }

    public static CommandResult enableModsAndLaunch(Context context, boolean z, boolean z2) {
        StringBuilder sb = new StringBuilder();
        sb.append("[1/5] Installing libopeniv.so...\n");
        String deployAssetLibrary = deployAssetLibrary(context, "libopeniv.so", sb);
        if (deployAssetLibrary == null) {
            sb.append("ERROR: Failed to install libopeniv.so!\n");
            return new CommandResult(-1, sb.toString(), "Deploy error");
        }
        sb.append("[2/5] Configuring OpenIV mods/ and access permissions...\n");
        ArrayList arrayList = new ArrayList();
        if (z) {
            arrayList.add("rm -f /data/user/0/com.thegwchr.fuzzy/files/openiv.disabled 2>/dev/null");
            arrayList.add("rm -f /sdcard/Android/data/com.thegwchr.fuzzy/files/openiv.disabled 2>/dev/null");
            arrayList.add("mkdir -p /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
            arrayList.add("mkdir -p /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
            arrayList.add("mkdir -p /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
            arrayList.add("if [ ! -f /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf.orig ] && [ -f /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf ]; then cp /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf.orig 2>/dev/null; fi");
            arrayList.add("if [ -f /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods/update/update.rpf ]; then cp /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods/update/update.rpf /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf 2>/dev/null; fi");
            arrayList.add("chown -R media_rw:media_rw /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
            arrayList.add("chmod -R 777 /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
            arrayList.add("chmod -R 777 /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
            arrayList.add("chmod -R 777 /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
            arrayList.add("chmod 777 /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf 2>/dev/null");
            arrayList.add("find /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type d -exec chmod 777 {} + 2>/dev/null");
            arrayList.add("find /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type f -exec chmod 777 {} + 2>/dev/null");
            arrayList.add("find /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type d -exec chmod 777 {} + 2>/dev/null");
            arrayList.add("find /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type f -exec chmod 777 {} + 2>/dev/null");
            sb.append("OpenIV Mods: ENABLED (update.rpf modifications applied, 777 permissions set)\n");
        } else {
            arrayList.add("touch /data/user/0/com.thegwchr.fuzzy/files/openiv.disabled 2>/dev/null");
            arrayList.add("touch /sdcard/Android/data/com.thegwchr.fuzzy/files/openiv.disabled 2>/dev/null");
            arrayList.add("if [ -f /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf.orig ]; then cp /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf.orig /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf 2>/dev/null; fi");
            sb.append("OpenIV Mods: DISABLED (clean launch)\n");
        }
        runCommands(arrayList);
        sb.append("[3/5] Configuring Trainer Menu...\n");
        if (z2) {
            deployAssetLibrary(context, "libshv.so", sb);
            ArrayList arrayList2 = new ArrayList();
            arrayList2.add("touch /data/user/0/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null; chmod 666 /data/user/0/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
            arrayList2.add("touch /sdcard/Android/data/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null; chmod 666 /sdcard/Android/data/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
            arrayList2.add("chmod 666 /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
            runCommands(arrayList2);
            sb.append("Trainer Menu: ENABLED (libshv.so installed)\n");
        } else {
            ArrayList arrayList3 = new ArrayList();
            arrayList3.add("rm -f /data/user/0/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
            arrayList3.add("rm -f /sdcard/Android/data/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
            arrayList3.add("rm -f /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
            runCommands(arrayList3);
            sb.append("Trainer Menu: DISABLED\n");
        }
        sb.append("[4/5] Installing LD_PRELOAD in wrap...\n");
        ArrayList arrayList4 = new ArrayList();
        if (z || z2) {
            arrayList4.add("setprop wrap.com.thegwchr.fuzzy:game \"LD_PRELOAD=" + deployAssetLibrary + "\"");
        } else {
            arrayList4.add("setprop wrap.com.thegwchr.fuzzy:game \"\"");
        }
        arrayList4.add("getprop wrap.com.thegwchr.fuzzy:game");
        sb.append("wrap: ").append(runCommands(arrayList4).stdout).append("\n");
        if (z || z2) {
            sb.append("Starting background mod auto-connect daemon...\n");
            deployAndStartWatchDaemon(context, deployAssetLibrary);
            startAutoInjectDaemon(context, deployAssetLibrary);
        }
        sb.append("[5/5] Launching GTA V...\n");
        ArrayList arrayList5 = new ArrayList();
        arrayList5.add("run-as com.thegwchr.fuzzy kill -9 $(pidof com.thegwchr.fuzzy:game 2>/dev/null) 2>/dev/null");
        arrayList5.add("am force-stop com.thegwchr.fuzzy");
        arrayList5.add("sleep 0.5");
        arrayList5.add("am start -n com.thegwchr.fuzzy/com.thegwchr.fuzzy.LauncherActivity");
        sb.append(runCommands(arrayList5).stdout).append("\n");
        sb.append("Done! Game launched.\n");
        return new CommandResult(0, sb.toString(), "");
    }

    public static boolean isPortListening(int i) {
        try {
            Socket socket = new Socket();
            try {
                socket.connect(new InetSocketAddress("127.0.0.1", i), 250);
                socket.close();
                return true;
            } finally {
            }
        } catch (Throwable th) {
            return false;
        }
    }

    public static void startAutoInjectDaemon(Context context, final String str) {
        sAutoInjectRunning = true;
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.ShellExecutor$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ShellExecutor.lambda$startAutoInjectDaemon$0(str);
            }
        }, "AutoInjectDaemon").start();
    }

    static /* synthetic */ void lambda$startAutoInjectDaemon$0(String str) {
        Log.i(TAG, "AutoInjectDaemon started, watching for com.thegwchr.fuzzy:game");
        long currentTimeMillis = System.currentTimeMillis();
        while (sAutoInjectRunning && System.currentTimeMillis() - currentTimeMillis < 300000) {
            try {
                Thread.sleep(System.currentTimeMillis() - currentTimeMillis < 20000 ? 25L : 500L);
                if (isPortListening(Bridge.PORT)) {
                    try {
                        Thread.sleep(2000L);
                    } catch (InterruptedException e) {
                    }
                } else {
                    CommandResult runCommand = runCommand("cmd activity attach-agent com.thegwchr.fuzzy:game " + str + " 2>/dev/null");
                    if (runCommand != null && runCommand.isSuccess()) {
                        Log.i(TAG, "Attached agent via AutoInjectDaemon!");
                        try {
                            Thread.sleep(1500L);
                        } catch (InterruptedException e2) {
                        }
                    }
                }
            } catch (InterruptedException e3) {
            }
        }
        sAutoInjectRunning = false;
        Log.i(TAG, "AutoInjectDaemon stopped");
    }

    public static void ensureAgentAttached(Context context) {
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - sLastAttachAttempt < 500) {
            return;
        }
        sLastAttachAttempt = currentTimeMillis;
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.ShellExecutor$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ShellExecutor.lambda$ensureAgentAttached$1();
            }
        }, "EnsureAttach").start();
    }

    static /* synthetic */ void lambda$ensureAgentAttached$1() {
        runCommand("pgrep -f openiv_daemon >/dev/null || nohup /data/local/tmp/openiv_daemon </dev/null >/dev/null 2>&1 &");
        if (isPortListening(Bridge.PORT)) {
            return;
        }
        Log.i(TAG, "ensureAgentAttached triggering cmd activity attach-agent...");
        runCommand("cmd activity attach-agent com.thegwchr.fuzzy:game /data/user/0/com.thegwchr.fuzzy/files/libopeniv.so 2>/dev/null");
    }

    public static CommandResult disableMods() {
        sAutoInjectRunning = false;
        StringBuilder sb = new StringBuilder();
        sb.append("Disabling mod interception...\n");
        ArrayList arrayList = new ArrayList();
        arrayList.add("setprop wrap.com.thegwchr.fuzzy:game \"\"");
        arrayList.add("touch /data/user/0/com.thegwchr.fuzzy/files/openiv.disabled 2>/dev/null");
        arrayList.add("touch /sdcard/Android/data/com.thegwchr.fuzzy/files/openiv.disabled 2>/dev/null");
        arrayList.add("rm -f /data/user/0/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
        arrayList.add("rm -f /sdcard/Android/data/com.thegwchr.fuzzy/files/shv.enabled 2>/dev/null");
        arrayList.add("if [ -f /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf.orig ]; then cp /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf.orig /sdcard/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf 2>/dev/null; fi");
        arrayList.add("am force-stop com.thegwchr.fuzzy");
        runCommands(arrayList);
        sb.append("Mods disabled, original update.rpf restored.\nGame process stopped.\n");
        return new CommandResult(0, sb.toString(), "");
    }

    public static CommandResult fixModsPermissions() {
        StringBuilder sb = new StringBuilder();
        sb.append("Setting access permissions (chmod 777) on the mods/ folder...\n");
        ArrayList arrayList = new ArrayList();
        arrayList.add("mkdir -p /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        arrayList.add("mkdir -p /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        arrayList.add("mkdir -p /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        arrayList.add("chown -R media_rw:media_rw /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        arrayList.add("chmod -R 777 /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        arrayList.add("chmod -R 777 /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        arrayList.add("chmod -R 777 /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        arrayList.add("find /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type d -exec chmod 777 {} + 2>/dev/null");
        arrayList.add("find /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type f -exec chmod 777 {} + 2>/dev/null");
        arrayList.add("find /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type d -exec chmod 777 {} + 2>/dev/null");
        arrayList.add("find /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods -type f -exec chmod 777 {} + 2>/dev/null");
        arrayList.add("find /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods -type d -exec chmod 777 {} + 2>/dev/null");
        arrayList.add("find /sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods -type f -exec chmod 777 {} + 2>/dev/null");
        arrayList.add("ls -la /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null || ls -la /data/media/0/Android/data/com.thegwchr.fuzzy/files/game/mods 2>/dev/null");
        CommandResult runCommands = runCommands(arrayList);
        sb.append("Permission commands executed.\n");
        if (!runCommands.stdout.isEmpty()) {
            sb.append("Contents of mods/:\n").append(runCommands.stdout).append("\n");
        }
        if (!runCommands.stderr.isEmpty()) {
            sb.append("Errors/warnings output:\n").append(runCommands.stderr).append("\n");
        }
        try {
            fixJavaPermissions(new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods"));
            fixJavaPermissions(new File("/sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods"));
        } catch (Throwable th) {
        }
        sb.append("Success: chmod 777 access set on all files and folders in mods!\n");
        return new CommandResult(0, sb.toString(), "");
    }

    private static void fixJavaPermissions(File file) {
        File[] listFiles;
        if (file == null || !file.exists()) {
            return;
        }
        try {
            file.setReadable(true, false);
            file.setWritable(true, false);
            file.setExecutable(true, false);
            if (file.isDirectory() && (listFiles = file.listFiles()) != null) {
                for (File file2 : listFiles) {
                    fixJavaPermissions(file2);
                }
            }
        } catch (Throwable th) {
        }
    }

    public static String getWrapProperty() {
        return runCommand("getprop wrap.com.thegwchr.fuzzy:game").stdout.trim();
    }

    public static String readModsLog() {
        CommandResult runCommand = runCommand("run-as com.thegwchr.fuzzy tail -n 50 /data/user/0/com.thegwchr.fuzzy/files/mods.log 2>/dev/null || tail -n 50 /data/user/0/com.thegwchr.fuzzy/files/mods.log 2>/dev/null");
        if (!runCommand.stdout.trim().isEmpty()) {
            return runCommand.stdout.trim();
        }
        File file = new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/mods.log");
        if (!file.exists()) {
            file = new File("/sdcard/Android/data/com.thegwchr.fuzzy/files/mods.log");
        }
        if (!file.exists() || !file.canRead()) {
            CommandResult runCommand2 = runCommand("tail -n 50 /storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/mods.log 2>/dev/null || tail -n 50 /sdcard/Android/data/com.thegwchr.fuzzy/files/mods.log 2>/dev/null");
            if (!runCommand2.stdout.isEmpty()) {
                return runCommand2.stdout;
            }
            return "(The mods.log file is still empty. Launch the game to generate redirect entries)";
        }
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file)));
            try {
                ArrayList arrayList = new ArrayList();
                while (true) {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    arrayList.add(readLine);
                    if (arrayList.size() > 50) {
                        arrayList.remove(0);
                    }
                }
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    sb.append((String) it.next()).append("\n");
                }
                bufferedReader.close();
                return sb.toString().trim();
            } finally {
            }
        } catch (Throwable th) {
            return "Error reading log: " + th.getMessage();
        }
    }
}
