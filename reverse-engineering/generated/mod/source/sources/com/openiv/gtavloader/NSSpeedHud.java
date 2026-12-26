package com.openiv.gtavloader;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import com.openiv.gtavloader.ui.Glass;

/* loaded from: classes2.dex */
public final class NSSpeedHud extends View {
    private boolean added;
    private boolean background;
    private NSNeonRPM cyber0;
    private NSCyberAmber cyber1;
    private NSCyberPurple cyber2;
    private NSCyberMatrix cyber3;
    private NSAuroraDash cyber4;
    private NSVioletCircuit cyber5;
    private NSTechGreen cyber7;
    private NSDigitalNeon digitalNeon;
    private float downX;
    private float downY;
    private boolean dragged;
    private boolean gear;
    private boolean mph;
    private Paint paint;
    private WindowManager.LayoutParams params;
    private SharedPreferences prefs;
    private RectF rect;
    private boolean rpm;
    private int size;
    private boolean slanted;
    private int speed;
    private int startX;
    private int startY;
    private int style;
    private WindowManager wm;

    /* JADX WARN: Multi-variable type inference failed */
    public NSSpeedHud(Context context, WindowManager windowManager, WindowManager.LayoutParams layoutParams) {
        super(context);
        this.wm = windowManager;
        SharedPreferences sharedPreferences = context.getSharedPreferences("ns_speed_hud", 0);
        this.prefs = sharedPreferences;
        this.style = readStyle(sharedPreferences);
        int i = sharedPreferences.getInt("ns_layout_slanted", 0);
        this.slanted = i != 0 ? 1 : i;
        int i2 = sharedPreferences.getInt("ns_background", 1);
        this.background = i2 != 0 ? 1 : i2;
        this.mph = false;
        this.gear = true;
        this.rpm = true;
        this.size = sharedPreferences.getInt("ns_size", 1);
        this.paint = new Paint(3);
        this.rect = new RectF();
        int dp = dp(nsScale(120.0f));
        int dp2 = dp(nsScale(90.0f));
        WindowManager.LayoutParams layoutParams2 = new WindowManager.LayoutParams(dp, dp2, layoutParams.type, 296, -3);
        layoutParams2.gravity = 51;
        layoutParams2.token = layoutParams.token;
        layoutParams2.setTitle("NS Speedometer");
        this.params = layoutParams2;
        DisplayMetrics displayMetrics = new DisplayMetrics();
        windowManager.getDefaultDisplay().getRealMetrics(displayMetrics);
        int dp3 = (displayMetrics.widthPixels - dp) - dp(12.0f);
        SharedPreferences sharedPreferences2 = this.prefs;
        layoutParams2.x = sharedPreferences2.getInt("x", dp3);
        layoutParams2.y = sharedPreferences2.getInt("y", (displayMetrics.heightPixels - dp2) - dp(100.0f));
        clamp();
    }

    private void applyDigitalLayout(Canvas canvas) {
        if (this.slanted) {
            canvas.translate(60.0f, 45.0f);
            canvas.scale(0.8f, 1.0f);
            canvas.skew(-0.31f, 0.0f);
            canvas.translate(-60.0f, -45.0f);
        }
    }

    private void clamp() {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        this.wm.getDefaultDisplay().getRealMetrics(displayMetrics);
        WindowManager.LayoutParams layoutParams = this.params;
        layoutParams.x = Math.max(Math.min(layoutParams.x, displayMetrics.widthPixels - layoutParams.width), 0);
        layoutParams.y = Math.max(Math.min(layoutParams.y, displayMetrics.heightPixels - layoutParams.height), 0);
    }

    private int dp(float f) {
        return Math.round(f * getResources().getDisplayMetrics().density);
    }

    /* JADX WARN: Unreachable blocks removed: 3, instructions: 3 */
    private void drawBlue(Canvas canvas) {
        Paint paint = this.paint;
        RectF rectF = this.rect;
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(19.0f);
        rectF.set(21.0f, 13.0f, 99.0f, 91.0f);
        paint.setColor(-647775777);
        canvas.drawArc(rectF, 155.0f, 205.0f, false, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setColor(-1);
        paint.setTextSize(32.0f);
        canvas.drawText(String.valueOf(this.speed & 1023), 60.0f, 57.0f, paint);
        paint.setTextSize(11.0f);
        StringBuilder sb = new StringBuilder("KM/H");
        int i = this.speed;
        int i2 = (i >>> 10) & 15;
        if (i2 != 0) {
            sb.append(": ");
            sb.append(i2 - 1);
            sb.append("/");
            sb.append((i >>> 14) & 127);
        }
        canvas.drawText(sb.toString(), 60.0f, 76.0f, paint);
    }

    private void drawDigitalR53(Canvas canvas) {
        int i = this.style;
        int i2 = this.speed;
        boolean z = this.background;
        if (i == 0) {
            NSNeonRPM nSNeonRPM = this.cyber0;
            if (nSNeonRPM == null) {
                nSNeonRPM = new NSNeonRPM();
                this.cyber0 = nSNeonRPM;
            }
            nSNeonRPM.render(canvas, i2, z);
            return;
        }
        if (i == 1) {
            NSCyberAmber nSCyberAmber = this.cyber1;
            if (nSCyberAmber == null) {
                nSCyberAmber = new NSCyberAmber();
                this.cyber1 = nSCyberAmber;
            }
            nSCyberAmber.render(canvas, i2, z);
            return;
        }
        if (i == 2) {
            NSCyberPurple nSCyberPurple = this.cyber2;
            if (nSCyberPurple == null) {
                nSCyberPurple = new NSCyberPurple();
                this.cyber2 = nSCyberPurple;
            }
            nSCyberPurple.render(canvas, i2, z);
            return;
        }
        if (i == 3) {
            NSCyberMatrix nSCyberMatrix = this.cyber3;
            if (nSCyberMatrix == null) {
                nSCyberMatrix = new NSCyberMatrix();
                this.cyber3 = nSCyberMatrix;
            }
            nSCyberMatrix.render(canvas, i2, z);
            return;
        }
        if (i == 4) {
            NSAuroraDash nSAuroraDash = this.cyber4;
            if (nSAuroraDash == null) {
                nSAuroraDash = new NSAuroraDash();
                this.cyber4 = nSAuroraDash;
            }
            nSAuroraDash.render(canvas, i2, z);
            return;
        }
        if (i == 5) {
            NSVioletCircuit nSVioletCircuit = this.cyber5;
            if (nSVioletCircuit == null) {
                nSVioletCircuit = new NSVioletCircuit();
                this.cyber5 = nSVioletCircuit;
            }
            nSVioletCircuit.render(canvas, i2, z);
            return;
        }
        if (i == 6) {
            NSDigitalNeon nSDigitalNeon = this.digitalNeon;
            if (nSDigitalNeon == null) {
                nSDigitalNeon = new NSDigitalNeon();
                this.digitalNeon = nSDigitalNeon;
            }
            nSDigitalNeon.render(canvas, i2, z);
            return;
        }
        if (i == 7) {
            NSTechGreen nSTechGreen = this.cyber7;
            if (nSTechGreen == null) {
                nSTechGreen = new NSTechGreen();
                this.cyber7 = nSTechGreen;
            }
            nSTechGreen.render(canvas, i2, z);
        }
    }

    private void drawExtraR54(Canvas canvas) {
        Paint paint = this.paint;
        int i = this.speed;
        int i2 = this.style;
        paint.setStyle(Paint.Style.FILL);
        if (this.background) {
            paint.setColor(-652795864);
            RectF rectF = this.rect;
            rectF.set(3.0f, 8.0f, 117.0f, 84.0f);
            canvas.drawRoundRect(rectF, 7.0f, 7.0f, paint);
        }
        if (i2 == 4) {
            paint.setColor(-3418655);
            paint.setTextSize(8.0f);
            canvas.drawText("KM/H", 37.0f, 59.0f, paint);
            paint.setTextSize(7.0f);
            canvas.drawText("GEAR", 97.0f, 59.0f, paint);
            paint.setTextSize(6.0f);
            canvas.drawText("RPM", 14.0f, 74.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 1) {
                paint.setColor(-8530948);
            }
            RectF rectF2 = this.rect;
            rectF2.set(29.0f, 68.0f, 35.0f, 76.0f);
            canvas.drawRoundRect(rectF2, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 11) {
                paint.setColor(-8530948);
            }
            RectF rectF3 = this.rect;
            rectF3.set(37.1f, 68.0f, 43.1f, 76.0f);
            canvas.drawRoundRect(rectF3, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 21) {
                paint.setColor(-8530948);
            }
            RectF rectF4 = this.rect;
            rectF4.set(45.2f, 68.0f, 51.2f, 76.0f);
            canvas.drawRoundRect(rectF4, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 31) {
                paint.setColor(-8530948);
            }
            RectF rectF5 = this.rect;
            rectF5.set(53.3f, 68.0f, 59.3f, 76.0f);
            canvas.drawRoundRect(rectF5, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 41) {
                paint.setColor(-8530948);
            }
            RectF rectF6 = this.rect;
            rectF6.set(61.4f, 68.0f, 67.4f, 76.0f);
            canvas.drawRoundRect(rectF6, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 51) {
                paint.setColor(-8530948);
            }
            RectF rectF7 = this.rect;
            rectF7.set(69.5f, 68.0f, 75.5f, 76.0f);
            canvas.drawRoundRect(rectF7, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 61) {
                paint.setColor(-8530948);
            }
            RectF rectF8 = this.rect;
            rectF8.set(77.6f, 68.0f, 83.6f, 76.0f);
            canvas.drawRoundRect(rectF8, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 71) {
                paint.setColor(-8530948);
            }
            RectF rectF9 = this.rect;
            rectF9.set(85.7f, 68.0f, 91.7f, 76.0f);
            canvas.drawRoundRect(rectF9, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 81) {
                paint.setColor(Glass.BAD);
            }
            RectF rectF10 = this.rect;
            rectF10.set(93.8f, 68.0f, 99.8f, 76.0f);
            canvas.drawRoundRect(rectF10, 1.0f, 1.0f, paint);
            paint.setColor(-11378579);
            if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 91) {
                paint.setColor(Glass.BAD);
            }
            RectF rectF11 = this.rect;
            rectF11.set(101.9f, 68.0f, 107.9f, 76.0f);
            canvas.drawRoundRect(rectF11, 1.0f, 1.0f, paint);
            paint.setColor(-1);
            String valueOf = String.valueOf(i & 1023);
            paint.setTextSize(32.0f);
            canvas.drawText(valueOf, 37.0f, 48.0f, paint);
            paint.setColor(-8530948);
            int i3 = (i >>> 10) & 15;
            String valueOf2 = i3 != 0 ? String.valueOf(i3 - 1) : "-";
            paint.setTextSize(23.0f);
            canvas.drawText(valueOf2, 97.0f, 48.0f, paint);
            return;
        }
        paint.setColor(-1452545);
        paint.setTextSize(7.0f);
        canvas.drawText("RPM", 14.0f, 20.0f, paint);
        paint.setTextSize(8.0f);
        canvas.drawText("KM/H", 60.0f, 75.0f, paint);
        paint.setTextSize(6.0f);
        canvas.drawText("GEAR", 104.0f, 48.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 1) {
            paint.setColor(-4160260);
        }
        RectF rectF12 = this.rect;
        rectF12.set(8.0f, 21.9f, 16.0f, 29.9f);
        canvas.drawRoundRect(rectF12, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 11) {
            paint.setColor(-4160260);
        }
        RectF rectF13 = this.rect;
        rectF13.set(18.5f, 23.7f, 26.5f, 31.7f);
        canvas.drawRoundRect(rectF13, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 21) {
            paint.setColor(-4160260);
        }
        RectF rectF14 = this.rect;
        rectF14.set(29.0f, 25.5f, 37.0f, 33.5f);
        canvas.drawRoundRect(rectF14, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 31) {
            paint.setColor(-4160260);
        }
        RectF rectF15 = this.rect;
        rectF15.set(39.5f, 27.3f, 47.5f, 35.3f);
        canvas.drawRoundRect(rectF15, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 41) {
            paint.setColor(-4160260);
        }
        RectF rectF16 = this.rect;
        rectF16.set(50.0f, 29.1f, 58.0f, 37.1f);
        canvas.drawRoundRect(rectF16, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 51) {
            paint.setColor(-4160260);
        }
        RectF rectF17 = this.rect;
        rectF17.set(60.5f, 29.1f, 68.5f, 37.1f);
        canvas.drawRoundRect(rectF17, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 61) {
            paint.setColor(-4160260);
        }
        RectF rectF18 = this.rect;
        rectF18.set(71.0f, 27.3f, 79.0f, 35.3f);
        canvas.drawRoundRect(rectF18, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 71) {
            paint.setColor(-4160260);
        }
        RectF rectF19 = this.rect;
        rectF19.set(81.5f, 25.5f, 89.5f, 33.5f);
        canvas.drawRoundRect(rectF19, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 81) {
            paint.setColor(Glass.BAD);
        }
        RectF rectF20 = this.rect;
        rectF20.set(92.0f, 23.7f, 100.0f, 31.7f);
        canvas.drawRoundRect(rectF20, 1.0f, 1.0f, paint);
        paint.setColor(-11378579);
        if (((i >>> 10) & 15) != 0 && ((i >>> 14) & 127) >= 91) {
            paint.setColor(Glass.BAD);
        }
        RectF rectF21 = this.rect;
        rectF21.set(102.5f, 21.9f, 110.5f, 29.9f);
        canvas.drawRoundRect(rectF21, 1.0f, 1.0f, paint);
        paint.setColor(-1);
        String valueOf3 = String.valueOf(i & 1023);
        paint.setTextSize(32.0f);
        canvas.drawText(valueOf3, 55.0f, 64.0f, paint);
        paint.setColor(-4160260);
        int i4 = (i >>> 10) & 15;
        String valueOf4 = i4 != 0 ? String.valueOf(i4 - 1) : "-";
        paint.setTextSize(23.0f);
        canvas.drawText(valueOf4, 104.0f, 66.0f, paint);
    }

    private boolean isDrag(MotionEvent motionEvent) {
        boolean z = this.dragged;
        if (z) {
            return z;
        }
        float rawX = motionEvent.getRawX() - this.downX;
        float rawY = motionEvent.getRawY() - this.downY;
        float f = (rawX * rawX) + (rawY * rawY);
        float scaledTouchSlop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
        if (f <= scaledTouchSlop * scaledTouchSlop) {
            return z;
        }
        this.dragged = true;
        return true;
    }

    private void nextStyle() {
        int i = (this.style + 1) % 8;
        this.style = i;
        SharedPreferences.Editor edit = this.prefs.edit();
        edit.putInt("ns_style_r53", i);
        edit.apply();
        Context context = getContext();
        if (context instanceof NSMenuService) {
            ((NSMenuService) context).nsHudRefreshLabels();
        }
        invalidate();
    }

    private float nsScale(float f) {
        int i = this.size;
        return i != 0 ? i == 2 ? f * 1.25f : f : f * 0.75f;
    }

    public static int readStyle(SharedPreferences sharedPreferences) {
        int i = sharedPreferences.getInt("ns_style_r53", -1);
        if (i >= 0) {
            return i % 8;
        }
        int i2 = sharedPreferences.getInt("speedo_classic_blue_v30r3", 0);
        if (i2 == 4) {
            return 1;
        }
        if (i2 == 5) {
            return 2;
        }
        return i2 == 3 ? 3 : 0;
    }

    public void hide() {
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
        canvas.save();
        canvas.scale(getWidth() / 120.0f, getHeight() / 90.0f);
        applyDigitalLayout(canvas);
        drawDigitalR53(canvas);
        canvas.restore();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        WindowManager.LayoutParams layoutParams = this.params;
        if (actionMasked == 0) {
            this.dragged = false;
            this.downX = motionEvent.getRawX();
            this.downY = motionEvent.getRawY();
            this.startX = layoutParams.x;
            this.startY = layoutParams.y;
            return true;
        }
        if (actionMasked == 2) {
            if (!isDrag(motionEvent)) {
                return true;
            }
            layoutParams.x = ((int) (motionEvent.getRawX() - this.downX)) + this.startX;
            layoutParams.y = ((int) (motionEvent.getRawY() - this.downY)) + this.startY;
            clamp();
            try {
                this.wm.updateViewLayout(this, layoutParams);
                return true;
            } catch (RuntimeException e) {
                return true;
            }
        }
        if (actionMasked != 1) {
            return true;
        }
        if (!isDrag(motionEvent)) {
            nextStyle();
            return true;
        }
        SharedPreferences.Editor edit = this.prefs.edit();
        edit.putInt("x", layoutParams.x);
        edit.putInt("y", layoutParams.y);
        edit.apply();
        return true;
    }

    public void show(int i) {
        this.speed = i;
        if (!this.added) {
            try {
                clamp();
                this.wm.addView(this, this.params);
                this.added = true;
            } catch (RuntimeException e) {
                Log.w("NSSpeedHud", "Unable to attach speedometer window", e);
                return;
            }
        }
        invalidate();
    }
}
