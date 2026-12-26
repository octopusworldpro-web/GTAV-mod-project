package com.thegwchr.fuzzy;

import android.app.ProgressDialog;
import java.io.IOException;

/* loaded from: classes.dex */
final class NSCatalogJob implements Runnable {
    private LauncherActivity a;
    private ProgressDialog dialog;
    private String gpu;
    private int idx;
    private String msg;
    private boolean success;
    private boolean ui;

    NSCatalogJob(LauncherActivity launcherActivity, int i, ProgressDialog progressDialog) {
        this.a = launcherActivity;
        this.idx = i;
        this.dialog = progressDialog;
    }

    static void start(LauncherActivity launcherActivity, int i) {
        ProgressDialog progressDialog = new ProgressDialog(launcherActivity);
        progressDialog.setMessage(i == -3 ? "Detecting GPU..." : "Verifying and installing selected driver...");
        progressDialog.setCancelable(false);
        progressDialog.show();
        new Thread(new NSCatalogJob(launcherActivity, i, progressDialog)).start();
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.ui) {
            LauncherActivity launcherActivity = this.a;
            if (launcherActivity.isFinishing() || launcherActivity.isDestroyed()) {
                return;
            }
            this.dialog.dismiss();
            if (this.success && this.idx == -3) {
                NSDriverCatalog.show(launcherActivity, this.gpu);
                return;
            }
            NSBanner.show(launcherActivity, this.msg, 1);
            if (this.success) {
                launcherActivity.recreate();
                return;
            }
            return;
        }
        try {
            String gpu = NSAutoGpu.gpu();
            this.gpu = gpu;
            int i = this.idx;
            if (i != -3) {
                if (!NSDriverCatalog.allowed(NSDriverCatalog.group(gpu), i)) {
                    throw new IOException("Selected driver is not supported by detected GPU.");
                }
                LauncherActivity launcherActivity2 = this.a;
                NSDriverCatalog.choose(launcherActivity2, NSDriverCatalog.ensure(launcherActivity2, i));
                this.msg = "Driver installed and selected. Start the game when ready.";
            }
            this.success = true;
        } catch (Exception e) {
            this.msg = e.getMessage();
        }
        this.ui = true;
        this.a.runOnUiThread(this);
    }
}
