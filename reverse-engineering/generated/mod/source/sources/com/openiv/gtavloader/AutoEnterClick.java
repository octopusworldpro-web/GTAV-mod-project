package com.openiv.gtavloader;

import android.system.Os;
import android.view.View;
import android.widget.TextView;
import com.openiv.gtavloader.ui.Glass;
import com.openiv.gtavloader.ui.NSRedStyle;

/* loaded from: classes2.dex */
final class AutoEnterClick implements View.OnClickListener {
    AutoEnterClick() {
    }

    public static void render(TextView textView) {
        String str;
        int i;
        float f;
        if ("1".equals(Os.getenv("NS_VEH_AUTO_ENTER"))) {
            str = "AUTO ENTER ●";
            i = -43445;
            f = 0.3f;
        } else {
            str = "AUTO ENTER";
            i = -1;
            f = 0.11f;
        }
        textView.setText(str);
        textView.setTextColor(Glass.TEXT);
        Glass.surface(textView.getContext(), 10.0f, i, f);
        NSRedStyle.chip(textView, i);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Os.setenv("NS_VEH_AUTO_ENTER", "1".equals(Os.getenv("NS_VEH_AUTO_ENTER")) ? "0" : "1", true);
        render((TextView) view);
    }
}
