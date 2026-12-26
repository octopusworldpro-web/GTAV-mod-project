package com.thegwchr.fuzzy;

import android.view.View;

/* loaded from: classes.dex */
final class NSModManagerClick implements View.OnClickListener {
    private final LauncherActivity launcher;

    NSModManagerClick(LauncherActivity launcherActivity) {
        this.launcher = launcherActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        LauncherActivity launcherActivity = this.launcher;
    }
}
