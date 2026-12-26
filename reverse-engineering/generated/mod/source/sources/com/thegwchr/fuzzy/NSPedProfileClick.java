package com.thegwchr.fuzzy;

import android.content.DialogInterface;

/* loaded from: classes6.dex */
public final class NSPedProfileClick implements DialogInterface.OnClickListener {
    private final NSLauncherModManager owner;

    public NSPedProfileClick(NSLauncherModManager nSLauncherModManager) {
        this.owner = nSLauncherModManager;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        NSPackMaker.category = i + 2;
        this.owner.nsPickZip();
    }
}
