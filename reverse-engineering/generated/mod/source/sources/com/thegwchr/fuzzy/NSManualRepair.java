package com.thegwchr.fuzzy;

import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import com.thegwchr.fuzzy.GtaFrontend;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public final class NSManualRepair implements View.OnClickListener, DialogInterface.OnClickListener, Runnable {
    private String error;
    private final LauncherActivity host;
    private ProgressDialog progress;
    private final boolean refresh;

    private NSManualRepair(LauncherActivity launcherActivity, boolean z) {
        this.host = launcherActivity;
        this.refresh = z;
    }

    private static void checkGameStopped(Context context) {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = ((ActivityManager) context.getSystemService("activity")).getRunningAppProcesses();
        if (runningAppProcesses != null) {
            Iterator<ActivityManager.RunningAppProcessInfo> it = runningAppProcesses.iterator();
            while (it.hasNext()) {
                if ("com.thegwchr.fuzzy:game".equals(it.next().processName)) {
                    throw new IOException(NSLauncherID.l("Game process is still running. Force stop GTA V in Android settings, reopen launcher and try again."));
                }
            }
        }
    }

    private static void clearShaders(File file) {
        deleteCacheTree(new File(file.getCanonicalFile(), "shader-cache"));
    }

    private static void deleteCacheTree(File file) {
        if (file.exists()) {
            if (file.getCanonicalFile().equals(file.getAbsoluteFile())) {
                if (file.isDirectory()) {
                    File[] listFiles = file.listFiles();
                    if (listFiles != null) {
                        for (File file2 : listFiles) {
                            deleteCacheTree(file2);
                        }
                    }
                }
                if (file.delete()) {
                    return;
                }
            }
            throw new IOException(file.getName());
        }
    }

    private static void deleteKnown(File file, String str) {
        File file2 = new File(file, str);
        if (file.getCanonicalFile().equals(file2.getCanonicalFile().getParentFile())) {
            if (!file2.exists()) {
                return;
            }
            if (file2.isFile() && file2.delete()) {
                return;
            }
        }
        throw new IOException(str);
    }

    private static void resetPrefs(Context context, String str) {
        if (!context.getSharedPreferences(str, 0).edit().clear().commit()) {
            throw new IOException(NSLauncherID.l("Could not reset trainer preferences"));
        }
    }

    public static void rows(LauncherActivity launcherActivity, LinearLayout linearLayout) {
        linearLayout.addView(GtaFrontend.sectionHeader(launcherActivity, "NS SERVICE"));
        boolean z = false;
        while (true) {
            String l = NSLauncherID.l("REPAIR TRAINER");
            if (z) {
                l = NSLauncherID.l("REFRESH GAME DATA");
            }
            View row = new GtaFrontend.Row(launcherActivity, l);
            row.setOnClickListener(new NSManualRepair(launcherActivity, z));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = GtaFrontend.dp(launcherActivity, 2.0f);
            linearLayout.addView(row, layoutParams);
            if (z) {
                return;
            } else {
                z = true;
            }
        }
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        LauncherActivity launcherActivity = this.host;
        ProgressDialog progressDialog = new ProgressDialog(launcherActivity, launcherActivity.getResources().getIdentifier("Theme.Material.Dialog.Alert", "style", "android"));
        progressDialog.setTitle("NS SERVICE");
        progressDialog.setMessage(NSLauncherID.l("Checking and repairing data..."));
        progressDialog.setIndeterminate(true);
        progressDialog.setCancelable(false);
        progressDialog.show();
        this.progress = progressDialog;
        this.error = null;
        new Thread(this, "NS-manual-repair").start();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        AlertDialog.Builder builder = NSDialogStyle.builder(this.host);
        String l = NSLauncherID.l("REPAIR TRAINER");
        String l2 = NSLauncherID.l("Exit the game first.\n\nReset overlay and speedometer settings and clear trainer temporary files.\n\nSaves, mods, custom lists, game directory and graphics are kept. Reopen the app after repair.");
        if (this.refresh) {
            l = NSLauncherID.l("REFRESH GAME DATA");
            l2 = NSLauncherID.l("Exit the game first.\n\nBack up saves. Reset graphics and trainer settings; clear shader cache.\nSandbox: Default RPF. Story: safety profile retained.\n\nSaves, mods, language, custom lists and game directory are kept. First launch may take longer.");
        }
        builder.setTitle(l);
        builder.setMessage(l2);
        builder.setNegativeButton(NSLauncherID.l("CANCEL"), (DialogInterface.OnClickListener) null);
        String l3 = NSLauncherID.l("REPAIR");
        if (this.refresh) {
            l3 = NSLauncherID.l("REFRESH");
        }
        builder.setPositiveButton(l3, this);
        NSDialogStyle.show(builder);
    }

    @Override // java.lang.Runnable
    public void run() {
        String concat;
        LauncherActivity launcherActivity = this.host;
        if (Looper.myLooper() != Looper.getMainLooper()) {
            try {
                checkGameStopped(launcherActivity);
                if (this.refresh) {
                    File user = GameFolders.user(launcherActivity);
                    NSRepairTools.backup(launcherActivity, user, false);
                    NSRepairTools.backup(launcherActivity, user, true);
                    clearShaders(user);
                    deleteKnown(user, "ns_gameconfig.xml");
                    File file = new File(user, "ns_graphics_reset_pending");
                    if (!file.createNewFile() && !file.isFile()) {
                        throw new IOException(NSLauncherID.l("Could not schedule graphics reset"));
                    }
                }
                NSRepairTools.clearTemp(launcherActivity);
                resetPrefs(launcherActivity, "ns_overlay_theme");
                resetPrefs(launcherActivity, "ns_speed_hud");
            } catch (Exception e) {
                this.error = e.toString();
                Log.e("NSManualRepair", NSLauncherID.l("Repair failed"), e);
            }
            launcherActivity.runOnUiThread(this);
            return;
        }
        ProgressDialog progressDialog = this.progress;
        if (progressDialog != null) {
            progressDialog.dismiss();
        }
        if (launcherActivity.isFinishing() || launcherActivity.isDestroyed()) {
            return;
        }
        String str = this.error;
        if (str == null) {
            if (this.refresh) {
                try {
                    launcherActivity.nsResetGraphicsDefaults();
                } catch (Exception e2) {
                    str = e2.toString();
                }
            }
            concat = NSLauncherID.l("Repair completed. Close the app, then reopen it before playing. Save games and custom lists were not deleted.");
            AlertDialog.Builder builder = NSDialogStyle.builder(launcherActivity);
            builder.setTitle("NS SERVICE");
            builder.setMessage(concat);
            builder.setPositiveButton("OK", (DialogInterface.OnClickListener) null);
            NSDialogStyle.show(builder);
        }
        concat = NSLauncherID.l("Repair incomplete. Save files were not deleted. Some settings or cache may already have changed. Details: ").concat(str);
        AlertDialog.Builder builder2 = NSDialogStyle.builder(launcherActivity);
        builder2.setTitle("NS SERVICE");
        builder2.setMessage(concat);
        builder2.setPositiveButton("OK", (DialogInterface.OnClickListener) null);
        NSDialogStyle.show(builder2);
    }
}
