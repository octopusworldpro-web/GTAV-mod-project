package com.thegwchr.fuzzy;

import android.app.ActivityManager;
import android.content.Intent;
import android.os.Process;
import android.view.View;
import com.openiv.gtavloader.NSMenuService;
import java.util.List;

/* loaded from: classes5.dex */
final class NSExitGameClick implements View.OnClickListener {
    private final LauncherActivity launcher;

    NSExitGameClick(LauncherActivity launcherActivity) {
        this.launcher = launcherActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses;
        int i;
        LauncherActivity launcherActivity = this.launcher;
        NSHistory.exit(launcherActivity);
        launcherActivity.stopService(new Intent(launcherActivity, (Class<?>) NSMenuService.class));
        ActivityManager activityManager = (ActivityManager) launcherActivity.getSystemService("activity");
        if (activityManager != null && (runningAppProcesses = activityManager.getRunningAppProcesses()) != null) {
            int myUid = Process.myUid();
            for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
                if (runningAppProcessInfo.uid == myUid && "com.thegwchr.fuzzy:game".equals(runningAppProcessInfo.processName) && (i = runningAppProcessInfo.pid) != 0) {
                    Process.killProcess(i);
                }
            }
        }
        launcherActivity.finishAndRemoveTask();
        Process.killProcess(Process.myPid());
    }
}
