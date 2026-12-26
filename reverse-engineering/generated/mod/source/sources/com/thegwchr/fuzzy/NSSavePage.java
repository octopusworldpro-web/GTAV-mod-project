package com.thegwchr.fuzzy;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.thegwchr.fuzzy.GtaFrontend;
import com.thegwchr.fuzzy.LauncherActivity;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* loaded from: classes.dex */
public final class NSSavePage {
    public static void append(List list, LinearLayout linearLayout) {
        View childAt = linearLayout.getChildAt(2);
        if (childAt instanceof LinearLayout) {
            LinearLayout linearLayout2 = (LinearLayout) childAt;
            int childCount = linearLayout2.getChildCount();
            for (int i = 0; i < childCount; i++) {
                View childAt2 = linearLayout2.getChildAt(i);
                if (childAt2 instanceof GtaFrontend.Row) {
                    list.add(childAt2);
                }
            }
        }
    }

    public static GtaFrontend.Row[] install(LauncherActivity launcherActivity, LinearLayout linearLayout, LinearLayout linearLayout2, GtaFrontend.Row row, GtaFrontend.Row row2) {
        GtaFrontend.Row row3 = new GtaFrontend.Row(launcherActivity, NSLauncherID.l("Save Data"));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = GtaFrontend.dp(launcherActivity, 2.0f);
        linearLayout.addView(row3, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(launcherActivity);
        linearLayout3.setOrientation(1);
        NSSaveBackup.rows(launcherActivity, linearLayout3);
        NSRepairGame.rows(launcherActivity, linearLayout3);
        linearLayout3.setVisibility(8);
        linearLayout2.addView(linearLayout3);
        return new GtaFrontend.Row[]{row, row2, row3};
    }

    public static void setup(LauncherActivity launcherActivity, LinearLayout linearLayout, TextView textView) {
        ArrayList<GtaFrontend.Row> arrayList = new ArrayList();
        append(arrayList, linearLayout);
        HashMap hashMap = new HashMap();
        for (GtaFrontend.Row row : arrayList) {
            hashMap.put(row, NSLauncherID.l("Back up or restore save data. Story and Sandbox are kept separate."));
            row.onSelect = new LauncherActivity.AnonymousClass36(launcherActivity, row, arrayList, hashMap, textView);
        }
    }
}
