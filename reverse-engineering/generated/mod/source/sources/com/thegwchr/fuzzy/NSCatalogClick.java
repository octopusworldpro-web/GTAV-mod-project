package com.thegwchr.fuzzy;

import android.view.View;

/* loaded from: classes.dex */
final class NSCatalogClick implements View.OnClickListener {
    private LauncherActivity a;

    NSCatalogClick(LauncherActivity launcherActivity) {
        this.a = launcherActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        NSCatalogJob.start(this.a, -3);
    }
}
