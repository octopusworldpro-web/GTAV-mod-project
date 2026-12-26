package com.thegwchr.fuzzy;

import android.app.ProgressDialog;

/* loaded from: classes.dex */
final class NSAutoGpuJob implements Runnable {
    private LauncherActivity activity;
    private String arg1;
    private String arg2;
    private ProgressDialog dialog;
    private String message;
    private boolean mode;
    private boolean success;
    private boolean ui;

    private NSAutoGpuJob(LauncherActivity launcherActivity, boolean z, String str, String str2, ProgressDialog progressDialog) {
        this.activity = launcherActivity;
        this.mode = z;
        this.arg1 = str;
        this.arg2 = str2;
        this.dialog = progressDialog;
    }

    static NSAutoGpuJob make(LauncherActivity launcherActivity, boolean z, String str, String str2, ProgressDialog progressDialog) {
        return new NSAutoGpuJob(launcherActivity, z, str, str2, progressDialog);
    }

    @Override // java.lang.Runnable
    public void run() {
        if (!this.ui) {
            try {
                NSAutoGpu.install(this.activity);
                this.success = true;
                this.message = "Automatic Turnip driver installed. Starting game...";
            } catch (Exception e) {
                this.message = e.getMessage();
            }
            this.ui = true;
            this.activity.runOnUiThread(this);
            return;
        }
        NSAutoGpu.done();
        LauncherActivity launcherActivity = this.activity;
        if (launcherActivity.isFinishing() || launcherActivity.isDestroyed()) {
            return;
        }
        this.dialog.dismiss();
        NSBanner.show(launcherActivity, this.message, 1);
        if (this.success) {
            launcherActivity.nsResumeAutoLaunch(this.mode, this.arg1, this.arg2);
        }
    }
}
