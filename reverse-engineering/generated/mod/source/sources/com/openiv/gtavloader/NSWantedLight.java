package com.openiv.gtavloader;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.WindowManager;

/* loaded from: classes2.dex */
final class NSWantedLight extends View {
    private boolean added;
    private GradientDrawable blue;
    private int level;
    private WindowManager.LayoutParams params;
    private GradientDrawable red;
    private WindowManager wm;

    NSWantedLight(Context context, WindowManager windowManager, WindowManager.LayoutParams layoutParams) {
        super(context);
        this.wm = windowManager;
        WindowManager.LayoutParams layoutParams2 = new WindowManager.LayoutParams(-1, -1, layoutParams.type, 792, -3);
        layoutParams2.token = layoutParams.token;
        layoutParams2.gravity = 51;
        int i = Build.VERSION.SDK_INT;
        if (i >= 30) {
            layoutParams2.layoutInDisplayCutoutMode = 3;
            layoutParams2.setFitInsetsTypes(0);
        } else if (i >= 28) {
            layoutParams2.layoutInDisplayCutoutMode = 1;
        }
        layoutParams2.setTitle("NS Wanted Lighting");
        this.params = layoutParams2;
        GradientDrawable.Orientation orientation = GradientDrawable.Orientation.LEFT_RIGHT;
        this.red = new GradientDrawable(orientation, new int[]{1358897200, 452927536, 16719920, 0, 0, 0, 2117887, 438325503, 1344295167});
        this.blue = new GradientDrawable(orientation, new int[]{1344295167, 438325503, 2117887, 0, 0, 0, 16719920, 452927536, 1358897200});
        setFocusable(false);
        setClickable(false);
    }

    public void hide() {
        this.level = 0;
        if (this.added) {
            this.added = false;
            try {
                this.wm.removeViewImmediate(this);
            } catch (RuntimeException e) {
            }
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        if (!this.added || (i = this.level) <= 0) {
            return;
        }
        int i2 = 1500 - (i * 100);
        long j = i2;
        long j2 = j + j;
        long elapsedRealtime = SystemClock.elapsedRealtime() % j2;
        if (elapsedRealtime > j) {
            elapsedRealtime = j2 - elapsedRealtime;
        }
        int i3 = (((int) elapsedRealtime) * 255) / i2;
        int width = getWidth();
        int height = getHeight();
        GradientDrawable gradientDrawable = this.red;
        gradientDrawable.setBounds(0, 0, width, height);
        gradientDrawable.setAlpha(i3);
        gradientDrawable.draw(canvas);
        GradientDrawable gradientDrawable2 = this.blue;
        gradientDrawable2.setBounds(0, 0, width, height);
        gradientDrawable2.setAlpha(255 - i3);
        gradientDrawable2.draw(canvas);
        postInvalidateDelayed(100L);
    }

    public void show(int i) {
        this.level = i;
        if (!this.added) {
            try {
                this.wm.addView(this, this.params);
                this.added = true;
            } catch (RuntimeException e) {
                Log.w("NS_WANTED", e);
                return;
            }
        }
        invalidate();
    }
}
