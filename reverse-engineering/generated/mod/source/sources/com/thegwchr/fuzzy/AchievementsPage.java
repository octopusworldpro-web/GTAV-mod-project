package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.util.SparseArray;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.thegwchr.fuzzy.Achievements;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class AchievementsPage {
    private AchievementsPage() {
    }

    private static int dp(Activity activity, int i) {
        return Math.round(i * activity.getResources().getDisplayMetrics().density);
    }

    private static TextView label(Activity activity, String str, int i, int i2, boolean z) {
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(i2);
        textView.setTypeface(GtaFrontend.font(activity), z ? 1 : 0);
        textView.setTextSize(2, i);
        return textView;
    }

    private static LinearLayout row(Activity activity, int i, boolean z, String str) {
        String t;
        Achievements.Definition definition = Achievements.get(activity, i);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(activity, 10), dp(activity, 8), dp(activity, 12), dp(activity, 8));
        linearLayout.setBackgroundColor(-1610612736);
        linearLayout.setAlpha(z ? 1.0f : 0.55f);
        ImageView imageView = new ImageView(activity);
        imageView.setImageBitmap(Achievements.icon(activity, definition, !z));
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(activity, 44), dp(activity, 44)));
        boolean z2 = (z || definition == null || !definition.hidden) ? false : true;
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(activity, 12), 0, dp(activity, 8), 0);
        if (definition == null) {
            t = "#" + i;
        } else {
            t = z2 ? NSLauncherID.t(Tr.HIDDEN_ACHIEVEMENT) : definition.title;
        }
        linearLayout2.addView(label(activity, t, 15, -1, true));
        String str2 = (definition == null || z2) ? "" : definition.description;
        if (!str2.isEmpty()) {
            linearLayout2.addView(label(activity, str2, 12, -4671304, false));
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (!str.isEmpty()) {
            linearLayout.addView(label(activity, str, 12, -4671304, false));
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(activity, 2);
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    static List<LinearLayout> rows(Activity activity, SparseArray<Achievements.Unlock> sparseArray) {
        int i;
        int max = Math.max(Achievements.count(activity), 77);
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < sparseArray.size(); i2++) {
            arrayList.add(sparseArray.valueAt(i2));
        }
        Collections.sort(arrayList, new Comparator<Achievements.Unlock>() { // from class: com.thegwchr.fuzzy.AchievementsPage.1
            @Override // java.util.Comparator
            public int compare(Achievements.Unlock unlock, Achievements.Unlock unlock2) {
                return Long.compare(unlock2.at, unlock.at);
            }
        });
        ArrayList arrayList2 = new ArrayList();
        DateFormat dateInstance = DateFormat.getDateInstance(2);
        int size = arrayList.size();
        int i3 = 0;
        while (true) {
            String str = "";
            if (i3 >= size) {
                break;
            }
            Object obj = arrayList.get(i3);
            i3++;
            Achievements.Unlock unlock = (Achievements.Unlock) obj;
            int i4 = unlock.id;
            if (unlock.at > 0) {
                str = dateInstance.format(new Date(unlock.at * 1000));
            }
            arrayList2.add(row(activity, i4, true, str));
        }
        for (i = 1; i <= max; i++) {
            if (sparseArray.get(i) == null) {
                arrayList2.add(row(activity, i, false, ""));
            }
        }
        return arrayList2;
    }

    static Dialog show(Activity activity, String str, SparseArray<Achievements.Unlock> sparseArray, final Runnable runnable) {
        int max = Math.max(Achievements.count(activity), 77);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.addView(GtaFrontend.description(activity, NSLauncherID.f(Tr.ACH_PROGRESS, Integer.valueOf(sparseArray.size()), Integer.valueOf(max))));
        Iterator<LinearLayout> it = rows(activity, sparseArray).iterator();
        while (it.hasNext()) {
            linearLayout.addView(it.next());
        }
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(activity, 44), dp(activity, 16), dp(activity, 44), dp(activity, 14));
        linearLayout2.addView(GtaFrontend.title(activity, str));
        ScrollView scrollView = new ScrollView(activity);
        scrollView.addView(linearLayout);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = dp(activity, 12);
        linearLayout2.addView(scrollView, layoutParams);
        LinearLayout pillBar = GtaFrontend.pillBar(activity);
        GtaFrontend.addPill(pillBar, GtaFrontend.pill(activity, "B", NSLauncherID.t(Tr.BACK), new Runnable() { // from class: com.thegwchr.fuzzy.AchievementsPage.2
            @Override // java.lang.Runnable
            public void run() {
                r1[0].dismiss();
            }
        }));
        linearLayout2.addView(pillBar);
        Dialog screen = GtaFrontend.screen(activity, linearLayout2, -16777216);
        final Dialog[] dialogArr = {screen};
        if (runnable != null) {
            screen.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.thegwchr.fuzzy.AchievementsPage.3
                @Override // android.content.DialogInterface.OnDismissListener
                public void onDismiss(DialogInterface dialogInterface) {
                    runnable.run();
                }
            });
        }
        dialogArr[0].show();
        return dialogArr[0];
    }
}
