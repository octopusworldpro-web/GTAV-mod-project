package com.openiv.gtavloader;

import android.view.View;
import android.widget.TextView;
import com.openiv.gtavloader.ui.Glass;
import com.openiv.gtavloader.ui.NSRedStyle;

/* loaded from: classes2.dex */
public final class NSAntiEjectToggle implements View.OnClickListener {
    public static boolean active;
    private String off;
    private String on;
    private NSMenuService service;

    public NSAntiEjectToggle(NSMenuService nSMenuService, String str, String str2) {
        this.service = nSMenuService;
        this.on = str;
        this.off = str2;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        String str;
        int i;
        float f;
        boolean z = !active;
        active = z;
        if (z) {
            str = this.on;
            i = -43445;
            f = 0.3f;
        } else {
            str = this.off;
            i = -1;
            f = 0.11f;
        }
        this.service.nsRunCustomCommand(str);
        TextView textView = (TextView) view;
        textView.setTextColor(i);
        Glass.surface(textView.getContext(), 8.0f, i, f);
        NSRedStyle.chip(textView, i);
    }
}
