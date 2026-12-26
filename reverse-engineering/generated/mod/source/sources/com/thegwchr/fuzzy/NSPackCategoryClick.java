package com.thegwchr.fuzzy;

import android.content.DialogInterface;

/* loaded from: classes6.dex */
public final class NSPackCategoryClick implements DialogInterface.OnClickListener {
    private final NSLauncherModManager owner;

    public NSPackCategoryClick(NSLauncherModManager nSLauncherModManager) {
        this.owner = nSLauncherModManager;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        NSPackMaker.category = i != 0 ? i == 1 ? 4 : 0 : 1;
        this.owner.nsPickZip();
    }
}
