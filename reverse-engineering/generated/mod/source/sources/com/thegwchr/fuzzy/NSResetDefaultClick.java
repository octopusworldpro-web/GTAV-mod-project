package com.thegwchr.fuzzy;

import android.view.View;

/* loaded from: classes.dex */
final class NSResetDefaultClick implements View.OnClickListener {
    private final LauncherActivity activity;

    NSResetDefaultClick(LauncherActivity launcherActivity) {
        this.activity = launcherActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.activity.nsResetGraphicsDefaults();
    }
}
