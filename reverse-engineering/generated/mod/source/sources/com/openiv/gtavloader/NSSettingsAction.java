package com.openiv.gtavloader;

import android.app.ActivityManager;
import android.os.Process;
import com.thegwchr.fuzzy.NSHistory;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
final class NSSettingsAction implements Runnable {
    private final int action;
    private final NSMenuService service;

    NSSettingsAction(NSMenuService nSMenuService, int i) {
        this.service = nSMenuService;
        this.action = i;
    }

    private static void exitNow(NSMenuService nSMenuService) {
        List<ActivityManager.AppTask> appTasks;
        NSHistory.exit(nSMenuService);
        try {
            nSMenuService.stopSelf();
        } catch (RuntimeException e) {
        }
        try {
            ActivityManager activityManager = (ActivityManager) nSMenuService.getSystemService("activity");
            if (activityManager != null && (appTasks = activityManager.getAppTasks()) != null) {
                Iterator<ActivityManager.AppTask> it = appTasks.iterator();
                while (it.hasNext()) {
                    it.next().finishAndRemoveTask();
                }
            }
        } catch (RuntimeException e2) {
        }
        Process.killProcess(Process.myPid());
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.action == 0) {
            this.service.nsRestartTrainer();
        } else if (2 == this.action) {
            this.service.nsWantedToggle();
        } else {
            exitNow(this.service);
        }
    }
}
