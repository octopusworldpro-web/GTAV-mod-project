package com.openiv.gtavloader;

import android.util.DisplayMetrics;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;

/* loaded from: classes2.dex */
public final class NSCameraCollapse implements View.OnClickListener {
    private boolean collapsed;
    private int height;
    private WindowManager.LayoutParams lp;
    private LinearLayout root;
    private int width;
    private WindowManager wm;

    public NSCameraCollapse(LinearLayout linearLayout, WindowManager windowManager, WindowManager.LayoutParams layoutParams) {
        this.root = linearLayout;
        this.wm = windowManager;
        this.lp = layoutParams;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        boolean z;
        int i;
        String str;
        String str2;
        WindowManager.LayoutParams layoutParams;
        LinearLayout linearLayout = this.root;
        if (this.collapsed) {
            z = false;
            i = 0;
            str = "▲";
            str2 = "Minimize Free Cam controls";
        } else {
            this.width = this.lp.width;
            this.height = linearLayout.getHeight();
            z = true;
            i = 8;
            str = "▼";
            str2 = "Expand Free Cam controls";
        }
        this.collapsed = z;
        TextView textView = (TextView) view;
        textView.setText(str);
        textView.setContentDescription(str2);
        int childCount = linearLayout.getChildCount();
        for (int i2 = 1; i2 < childCount; i2++) {
            linearLayout.getChildAt(i2).setVisibility(i);
        }
        if (z) {
            layoutParams = this.lp;
            layoutParams.width = linearLayout.getChildAt(0).getLayoutParams().width;
        } else {
            layoutParams = this.lp;
            layoutParams.width = this.width;
            DisplayMetrics displayMetrics = linearLayout.getResources().getDisplayMetrics();
            layoutParams.x = Math.max(Math.min(displayMetrics.widthPixels - this.width, layoutParams.x), 0);
            layoutParams.y = Math.max(Math.min(displayMetrics.heightPixels - this.height, layoutParams.y), 0);
        }
        try {
            this.wm.updateViewLayout(linearLayout, layoutParams);
        } catch (RuntimeException e) {
        }
    }
}
