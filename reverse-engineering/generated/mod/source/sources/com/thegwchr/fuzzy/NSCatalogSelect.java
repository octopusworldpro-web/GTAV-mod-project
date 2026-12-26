package com.thegwchr.fuzzy;

import android.content.DialogInterface;
import java.util.List;

/* loaded from: classes.dex */
final class NSCatalogSelect implements DialogInterface.OnClickListener {
    private LauncherActivity a;
    private List rows;

    NSCatalogSelect(LauncherActivity launcherActivity, List list) {
        this.a = launcherActivity;
        this.rows = list;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        int intValue = ((Integer) this.rows.get(i)).intValue();
        LauncherActivity launcherActivity = this.a;
        if (intValue == -2) {
            NSDriverCatalog.choose(launcherActivity, "");
            launcherActivity.recreate();
        } else if (intValue != -1) {
            NSCatalogJob.start(launcherActivity, intValue);
        } else {
            NSDriverCatalog.choose(launcherActivity, "");
            launcherActivity.recreate();
        }
    }
}
