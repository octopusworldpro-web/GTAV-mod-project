package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Build;
import android.provider.MediaStore;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;
import me.zhanghai.android.libarchive.Archive;

/* loaded from: classes.dex */
final class CrashReport {
    private static final int CRASH_LINES = 1500;
    private static final int GAME_LINES = 6000;
    private static final String KEY_SEEN = "seenAt";
    private static final String PREFS = "crash-report";
    private static final String TAG = "GTAVCrash";

    static final class Found {
        final File file;
        final int reason;
        final Uri shared;
        final String sharedName;

        Found(int i, File file, Uri uri, String str) {
            this.reason = i;
            this.file = file;
            this.shared = uri;
            this.sharedName = str;
        }

        boolean lowMemory() {
            return this.reason == 3;
        }
    }

    private CrashReport() {
    }

    static Found collect(Context context, File file) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS, 0);
        long j = 0;
        ApplicationExitInfo applicationExitInfo = null;
        for (ApplicationExitInfo applicationExitInfo2 : ((ActivityManager) context.getSystemService("activity")).getHistoricalProcessExitReasons(context.getPackageName(), 0, 16)) {
            j = Math.max(j, applicationExitInfo2.getTimestamp());
            if (applicationExitInfo2.getProcessName().endsWith(":game") && reportable(applicationExitInfo2.getReason()) && (applicationExitInfo == null || applicationExitInfo2.getTimestamp() > applicationExitInfo.getTimestamp())) {
                applicationExitInfo = applicationExitInfo2;
            }
        }
        if (!sharedPreferences.contains(KEY_SEEN)) {
            sharedPreferences.edit().putLong(KEY_SEEN, Math.max(j, System.currentTimeMillis())).apply();
            return null;
        }
        if (applicationExitInfo == null || applicationExitInfo.getTimestamp() <= sharedPreferences.getLong(KEY_SEEN, 0L)) {
            return null;
        }
        sharedPreferences.edit().putLong(KEY_SEEN, applicationExitInfo.getTimestamp()).apply();
        String report = report(context, applicationExitInfo);
        File file2 = new File(file, "GameCrash.log");
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                fileOutputStream.write(report.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } finally {
            }
        } catch (Exception e) {
            Log.w(TAG, "GameCrash.log: " + e);
        }
        String str = "GameCrash-" + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.ROOT).format(new Date(applicationExitInfo.getTimestamp())) + ".txt";
        return new Found(applicationExitInfo.getReason(), file2, toDownloads(context, str, report), str);
    }

    private static void logcat(StringBuilder sb, int i, String... strArr) {
        String[] strArr2 = new String[strArr.length + 4];
        strArr2[0] = "logcat";
        strArr2[1] = "-d";
        strArr2[2] = "-v";
        strArr2[3] = "threadtime";
        System.arraycopy(strArr, 0, strArr2, 4, strArr.length);
        ArrayDeque arrayDeque = new ArrayDeque(i);
        try {
            Process start = new ProcessBuilder(strArr2).redirectErrorStream(true).start();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(start.getInputStream(), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    if (arrayDeque.size() == i) {
                        arrayDeque.removeFirst();
                    }
                    arrayDeque.addLast(readLine);
                } finally {
                }
            }
            bufferedReader.close();
            start.waitFor();
        } catch (Exception e) {
            sb.append("(logcat failed: ");
            sb.append(e);
            sb.append(")\n");
        }
        if (arrayDeque.isEmpty()) {
            sb.append("(no lines)\n");
        }
        Iterator it = arrayDeque.iterator();
        while (it.hasNext()) {
            sb.append((String) it.next());
            sb.append('\n');
        }
    }

    private static String reasonName(int i) {
        if (i == 3) {
            return "killed for low memory";
        }
        if (i == 4) {
            return "Java crash";
        }
        if (i == 5) {
            return "native crash";
        }
        if (i == 6) {
            return "not responding (ANR)";
        }
        if (i == 7) {
            return "failed to start";
        }
        return "reason " + i;
    }

    private static String report(Context context, ApplicationExitInfo applicationExitInfo) {
        String str;
        String str2;
        StringBuilder sb = new StringBuilder(Archive.FORMAT_RAR_V5);
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss Z", Locale.ROOT);
        sb.append("GTA V (Fuzzy) game crash report\n");
        sb.append("Crashed: ");
        sb.append(simpleDateFormat.format(new Date(applicationExitInfo.getTimestamp())));
        sb.append('\n');
        sb.append("Reason: ");
        sb.append(reasonName(applicationExitInfo.getReason()));
        if (applicationExitInfo.getReason() == 5) {
            sb.append(", signal ");
            sb.append(applicationExitInfo.getStatus());
        }
        sb.append('\n');
        if (applicationExitInfo.getDescription() != null) {
            sb.append("Description: ");
            sb.append(applicationExitInfo.getDescription());
            sb.append('\n');
        }
        sb.append("Process: ");
        sb.append(applicationExitInfo.getProcessName());
        sb.append(" pid ");
        sb.append(applicationExitInfo.getPid());
        sb.append(", PSS ");
        sb.append(applicationExitInfo.getPss() / 1024);
        sb.append(" MB, RSS ");
        sb.append(applicationExitInfo.getRss() / 1024);
        sb.append(" MB\n");
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            sb.append("App: ");
            sb.append(context.getPackageName());
            sb.append(' ');
            sb.append(packageInfo.versionName);
            sb.append(" (");
            sb.append(packageInfo.getLongVersionCode());
            sb.append("), build ");
            sb.append(AppUpdate.buildStamp(context));
            sb.append('\n');
        } catch (Exception unused) {
        }
        sb.append("Device: ");
        sb.append(Build.MANUFACTURER);
        sb.append(' ');
        sb.append(Build.MODEL);
        sb.append(" (");
        sb.append(Build.DEVICE);
        sb.append("), Android ");
        sb.append(Build.VERSION.RELEASE);
        sb.append(" (API ");
        int i = Build.VERSION.SDK_INT;
        sb.append(i);
        sb.append(')');
        if (i >= 31) {
            sb.append(", ");
            str = Build.SOC_MANUFACTURER;
            sb.append(str);
            sb.append(' ');
            str2 = Build.SOC_MODEL;
            sb.append(str2);
        }
        sb.append('\n');
        sb.append("\n===== Crash (DEBUG / crash buffer) =====\n");
        logcat(sb, CRASH_LINES, "-T", new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.ROOT).format(new Date(applicationExitInfo.getTimestamp() - 60000)), "-b", "crash", "-b", "main", "DEBUG:V", "libc:F", "AndroidRuntime:E", "*:S");
        sb.append("\n===== Game process ");
        sb.append(applicationExitInfo.getPid());
        sb.append(" (last ");
        sb.append(GAME_LINES);
        sb.append(" lines) =====\n");
        logcat(sb, GAME_LINES, "-b", "main", "-b", "system", "-b", "crash", "--pid=" + applicationExitInfo.getPid());
        return sb.toString();
    }

    private static boolean reportable(int i) {
        return i == 3 || i == 4 || i == 5 || i == 6 || i == 7;
    }

    static void share(Activity activity, Found found) {
        if (found.shared == null) {
            return;
        }
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.STREAM", found.shared);
        intent.putExtra("android.intent.extra.SUBJECT", found.sharedName);
        intent.addFlags(1);
        activity.startActivity(Intent.createChooser(intent, found.sharedName));
    }

    private static Uri toDownloads(Context context, String str, String str2) {
        try {
            ContentResolver contentResolver = context.getContentResolver();
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", str);
            contentValues.put("mime_type", "text/plain");
            contentValues.put("relative_path", "Download/GTAV Log/");
            Uri insert = contentResolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, contentValues);
            if (insert == null) {
                return null;
            }
            OutputStream openOutputStream = contentResolver.openOutputStream(insert);
            try {
                openOutputStream.write(str2.getBytes(StandardCharsets.UTF_8));
                openOutputStream.close();
                return insert;
            } finally {
            }
        } catch (Exception e) {
            Log.w(TAG, "Download/GTAV Log/" + e);
            return null;
        }
    }
}
