package com.openiv.gtavloader;

import android.util.DisplayMetrics;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;

/* loaded from: classes2.dex */
public final class NSCameraDrag implements View.OnTouchListener {
    private WindowManager.LayoutParams lp;
    private int ox;
    private int oy;
    private View root;
    private float sx;
    private float sy;
    private WindowManager wm;

    public NSCameraDrag(WindowManager windowManager, View view, WindowManager.LayoutParams layoutParams) {
        this.wm = windowManager;
        this.root = view;
        this.lp = layoutParams;
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        WindowManager.LayoutParams layoutParams = this.lp;
        if (actionMasked == 0) {
            this.sx = motionEvent.getRawX();
            this.sy = motionEvent.getRawY();
            this.ox = layoutParams.x;
            this.oy = layoutParams.y;
            return true;
        }
        if (actionMasked != 2) {
            return true;
        }
        int rawX = ((int) (motionEvent.getRawX() - this.sx)) + this.ox;
        int rawY = ((int) (motionEvent.getRawY() - this.sy)) + this.oy;
        View view2 = this.root;
        DisplayMetrics displayMetrics = view2.getResources().getDisplayMetrics();
        int width = displayMetrics.widthPixels - view2.getWidth();
        int height = displayMetrics.heightPixels - view2.getHeight();
        int min = Math.min(rawX, width);
        int min2 = Math.min(rawY, height);
        int max = Math.max(min, 0);
        int max2 = Math.max(min2, 0);
        layoutParams.x = max;
        layoutParams.y = max2;
        try {
            this.wm.updateViewLayout(view2, layoutParams);
            return true;
        } catch (RuntimeException e) {
            return true;
        }
    }
}
