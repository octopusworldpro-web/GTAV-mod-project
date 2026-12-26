package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.Toast;
import com.thegwchr.fuzzy.GtaFrontend;

/* loaded from: classes.dex */
public final class NSLauncherLanguage implements View.OnClickListener {
    public static GtaFrontend.Row addRow(Context context, LinearLayout linearLayout) {
        GtaFrontend.Row row = new GtaFrontend.Row(context, NSLauncherID.l("LAUNCHER LANGUAGE"));
        row.value.setText(NSLauncherID.indonesian ? "<  INDONESIA  >" : "<  ENGLISH  >");
        row.setOnClickListener(new NSLauncherLanguage());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = GtaFrontend.dp(context, 2.0f);
        linearLayout.addView(row, layoutParams);
        return row;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Context context = view.getContext();
        if (context instanceof LauncherActivity) {
            LauncherActivity launcherActivity = (LauncherActivity) context;
            SharedPreferences.Editor edit = launcherActivity.getSharedPreferences("ns_launcher_language", 0).edit();
            boolean z = !NSLauncherID.indonesian;
            if (!edit.putBoolean("indonesian", z).commit()) {
                Toast.makeText(launcherActivity, NSLauncherID.l("Could not save launcher language."), 0).show();
                return;
            }
            NSLauncherID.indonesian = z;
            NSLauncherID.reopenSettings = true;
            launcherActivity.recreate();
        }
    }
}
