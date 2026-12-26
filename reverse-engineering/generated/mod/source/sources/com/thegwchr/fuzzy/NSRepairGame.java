package com.thegwchr.fuzzy;

import android.content.SharedPreferences;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import com.thegwchr.fuzzy.GtaFrontend;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes.dex */
public final class NSRepairGame implements View.OnClickListener {
    private final LauncherActivity host;
    private final boolean sandbox;

    private NSRepairGame(LauncherActivity launcherActivity, boolean z) {
        this.host = launcherActivity;
        this.sandbox = z;
    }

    public static void rows(LauncherActivity launcherActivity, LinearLayout linearLayout) {
        linearLayout.addView(GtaFrontend.sectionHeader(launcherActivity, NSLauncherID.l("REPAIR GAME")));
        boolean z = false;
        while (true) {
            View row = new GtaFrontend.Row(launcherActivity, !z ? NSLauncherID.l("Repair Story") : NSLauncherID.l("Repair Sandbox"));
            row.setOnClickListener(new NSRepairGame(launcherActivity, z));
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

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        String l;
        File user;
        LauncherActivity launcherActivity = this.host;
        boolean z = this.sandbox;
        try {
            user = GameFolders.user(launcherActivity);
            NSRepairTools.backup(launcherActivity, user, z);
        } catch (Exception e) {
            th = e;
        }
        if (z || LaunchProfiles.prepare(launcherActivity, user, z)) {
            File file = new File(user, "ns_gameconfig.xml");
            if (!z) {
                InputStream open = launcherActivity.getAssets().open("savedata/test/ori_gameconfig.xml");
                try {
                    LaunchProfiles.install(open, file);
                    open.close();
                } catch (Throwable th) {
                    th = th;
                    try {
                        open.close();
                    } catch (Exception e2) {
                    }
                    Log.e("NSRepairGame", NSLauncherID.l("Repair failed"), th);
                    l = NSLauncherID.l("Repair failed. Save files were not deleted.");
                    NSBanner.show(launcherActivity, l, 1);
                }
            } else if (file.exists() && !file.delete()) {
                throw new IOException(NSLauncherID.l("Could not remove gameconfig override"));
            }
            SharedPreferences.Editor edit = launcherActivity.getSharedPreferences("launcher", 0).edit();
            edit.remove("ns_ped_density");
            edit.remove("ns_vehicle_density");
            if (z) {
                edit.putString("ns_gameconfig_profile", "default");
            }
            if (!edit.commit()) {
                throw new IOException(NSLauncherID.l("Could not save repaired settings"));
            }
            NSRepairTools.clearTemp(launcherActivity);
            l = z ? NSLauncherID.l("Sandbox repaired. Default RPF; temporary cache cleared. Existing saves retained. Backup if present.") : NSLauncherID.l("Story repaired. Original gameconfig; temporary cache cleared. Existing saves retained. Backup if present.");
            NSBanner.show(launcherActivity, l, 1);
        }
    }
}
