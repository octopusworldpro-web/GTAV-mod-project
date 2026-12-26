package com.openiv.gtavloader.ui;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;

/* loaded from: classes2.dex */
public final class ConstrainedLayout extends LinearLayout {
    private final int maxWidthPx;

    public ConstrainedLayout(Context context, float maxWidthDp) {
        super(context);
        this.maxWidthPx = Glass.dp(context, maxWidthDp);
        setOrientation(1);
    }

    @Override // android.widget.LinearLayout, android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int mode = View.MeasureSpec.getMode(widthMeasureSpec);
        int size = View.MeasureSpec.getSize(widthMeasureSpec);
        if (mode != 0 && size > this.maxWidthPx) {
            widthMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.maxWidthPx, mode);
        }
        super.onMeasure(widthMeasureSpec, heightMeasureSpec);
    }
}
