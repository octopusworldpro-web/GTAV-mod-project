package com.thegwchr.fuzzy;

import android.app.Activity;

/* loaded from: classes.dex */
final class NSSplitExit implements Runnable {
    private final Activity a;

    public NSSplitExit(Activity activity) {
        this.a = activity;
    }

    @Override // java.lang.Runnable
    public void run() {
        new NSExitGameClick((LauncherActivity) this.a).onClick(null);
    }
}
