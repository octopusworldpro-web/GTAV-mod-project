package com.thegwchr.fuzzy;

import android.widget.LinearLayout;
import android.widget.TextView;

/* loaded from: classes.dex */
final class NSModButtonInstall implements Runnable {
    private final LauncherActivity launcher;

    NSModButtonInstall(LauncherActivity launcherActivity) {
        this.launcher = launcherActivity;
    }

    @Override // java.lang.Runnable
    public void run() {
        LinearLayout linearLayout;
        TextView textView;
        LauncherActivity launcherActivity = this.launcher;
        TextView textView2 = launcherActivity.bottomLine;
        if (textView2 == null || (linearLayout = (LinearLayout) textView2.getParent()) == null || linearLayout.findViewWithTag("ns_mod_manager") != null || (textView = (TextView) linearLayout.getChildAt(1)) == null) {
            return;
        }
        TextView textView3 = new TextView(launcherActivity);
        textView3.setText("MOD MANAGER");
        GtaFrontend.stylePill(textView3, "M");
        textView3.setTextSize(0, textView.getTextSize());
        textView3.setTag("ns_mod_manager");
        textView3.setOnClickListener(new NSModManagerClick(launcherActivity));
        linearLayout.addView(textView3, 1, new LinearLayout.LayoutParams((LinearLayout.LayoutParams) textView.getLayoutParams()));
    }
}
