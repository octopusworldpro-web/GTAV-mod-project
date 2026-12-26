package com.thegwchr.fuzzy;

import android.view.View;

/* loaded from: classes.dex */
final class NSSandboxClick implements View.OnClickListener {
    private final LauncherActivity launcher;

    NSSandboxClick(LauncherActivity launcherActivity) {
        this.launcher = launcherActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.launcher.nsSelectSandbox();
    }
}
