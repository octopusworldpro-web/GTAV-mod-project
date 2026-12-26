package com.openiv.gtavloader.ui;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/* loaded from: classes2.dex */
public final class GlassDrawable extends Drawable {
    private float corner;
    private boolean pressed;
    private final float radius;
    private final float rimWidth;
    private final float strength;
    private final int tint;
    private final Paint fillPaint = new Paint(1);
    private final Paint rimPaint = new Paint(1);
    private final Paint sheenPaint = new Paint(1);
    private final RectF box = new RectF();
    private final Path clip = new Path();
    private int alpha = 255;

    public GlassDrawable(float radiusPx, float rimWidthPx, int tint, float strength) {
        this.radius = radiusPx;
        this.rimWidth = rimWidthPx;
        this.tint = tint;
        this.strength = strength;
        this.rimPaint.setStyle(Paint.Style.STROKE);
        this.rimPaint.setStrokeWidth(rimWidthPx);
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect bounds) {
        super.onBoundsChange(bounds);
        rebuild();
    }

    private void rebuild() {
        Rect b = getBounds();
        float half = this.rimWidth / 2.0f;
        this.box.set(b.left + half, b.top + half, b.right - half, b.bottom - half);
        if (this.box.width() <= 0.0f || this.box.height() <= 0.0f) {
            return;
        }
        this.corner = Math.min(this.radius, Math.min(this.box.width(), this.box.height()) / 2.0f);
        this.clip.reset();
        this.clip.addRoundRect(this.box, this.corner, this.corner, Path.Direction.CW);
        float k = this.pressed ? 1.55f : 1.0f;
        int rgb = this.tint & 16777215;
        int topAlpha = Math.min(255, Math.round(this.strength * 255.0f * 1.25f * k));
        int bottomAlpha = Math.min(255, Math.round(this.strength * 255.0f * 0.75f * k));
        this.fillPaint.setShader(new LinearGradient(0.0f, this.box.top, 0.0f, this.box.bottom, (topAlpha << 24) | rgb, (bottomAlpha << 24) | rgb, Shader.TileMode.CLAMP));
        this.rimPaint.setShader(new LinearGradient(this.box.left, this.box.top, this.box.right, this.box.bottom, new int[]{-1711276033, 352321535, 1308622847}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
        this.sheenPaint.setShader(new LinearGradient(0.0f, this.box.top, 0.0f, this.box.top + (this.box.height() * 0.55f), 788529151, 16777215, Shader.TileMode.CLAMP));
        this.fillPaint.setAlpha(this.alpha);
        this.rimPaint.setAlpha(this.alpha);
        this.sheenPaint.setAlpha(this.alpha);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (this.box.width() > 0.0f && this.box.height() > 0.0f) {
            canvas.drawRoundRect(this.box, this.corner, this.corner, this.fillPaint);
            int save = canvas.save();
            canvas.clipPath(this.clip);
            canvas.drawRect(this.box.left, this.box.top, this.box.right, this.box.top + (this.box.height() * 0.55f), this.sheenPaint);
            canvas.restoreToCount(save);
            canvas.drawRoundRect(this.box, this.corner, this.corner, this.rimPaint);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] state) {
        boolean nowPressed = false;
        int length = state.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            int s = state[i];
            if (s != 16842919) {
                i++;
            } else {
                nowPressed = true;
                break;
            }
        }
        if (nowPressed == this.pressed) {
            return false;
        }
        this.pressed = nowPressed;
        rebuild();
        invalidateSelf();
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int alpha) {
        this.alpha = alpha;
        this.fillPaint.setAlpha(alpha);
        this.rimPaint.setAlpha(alpha);
        this.sheenPaint.setAlpha(alpha);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.fillPaint.setColorFilter(colorFilter);
        this.rimPaint.setColorFilter(colorFilter);
        this.sheenPaint.setColorFilter(colorFilter);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }
}
