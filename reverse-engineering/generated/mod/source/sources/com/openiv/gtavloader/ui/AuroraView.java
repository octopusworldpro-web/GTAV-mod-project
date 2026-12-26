package com.openiv.gtavloader.ui;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* loaded from: classes2.dex */
public final class AuroraView extends View {
    private ValueAnimator animator;
    private final Paint basePaint;
    private final Blob[] blobs;
    private float t;

    private static final class Blob {
        final float ampX;
        final float ampY;
        final int color;
        final float cx;
        final float cy;
        final Paint paint = new Paint(1);
        final float phase;
        final float radius;

        Blob(float cx, float cy, float radius, int color, float phase, float ampX, float ampY) {
            this.cx = cx;
            this.cy = cy;
            this.radius = radius;
            this.color = color;
            this.phase = phase;
            this.ampX = ampX;
            this.ampY = ampY;
        }
    }

    public AuroraView(Context context) {
        super(context);
        this.blobs = new Blob[]{new Blob(0.15f, 0.1f, 0.6f, -8626945, 0.0f, 0.08f, 0.05f), new Blob(0.92f, 0.28f, 0.52f, -14494738, 1.7f, 0.07f, 0.08f), new Blob(0.28f, 0.86f, 0.62f, -41814, 3.1f, 0.09f, 0.05f), new Blob(0.88f, 0.96f, 0.48f, -12877066, 4.4f, 0.06f, 0.07f)};
        this.basePaint = new Paint();
    }

    @Override // android.view.View
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        this.basePaint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, h, -16381676, -15986640, Shader.TileMode.CLAMP));
        float big = Math.max(w, h);
        for (Blob b : this.blobs) {
            float r = Math.max(1.0f, b.radius * big);
            int center = (b.color & 16777215) | 1543503872;
            int edge = b.color & 16777215;
            b.paint.setShader(new RadialGradient(0.0f, 0.0f, r, center, edge, Shader.TileMode.CLAMP));
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        canvas.drawRect(0.0f, 0.0f, w, h, this.basePaint);
        float big = Math.max(w, h);
        for (Blob b : this.blobs) {
            float dx = ((float) Math.sin(this.t + b.phase)) * b.ampX * w;
            float dy = ((float) Math.cos(this.t + (b.phase * 0.7f))) * b.ampY * h;
            int save = canvas.save();
            canvas.translate((b.cx * w) + dx, (b.cy * h) + dy);
            canvas.drawCircle(0.0f, 0.0f, Math.max(1.0f, b.radius * big), b.paint);
            canvas.restoreToCount(save);
        }
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.animator = ValueAnimator.ofFloat(0.0f, 6.2831855f);
        this.animator.setDuration(36000L);
        this.animator.setInterpolator(new LinearInterpolator());
        this.animator.setRepeatCount(-1);
        this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.openiv.gtavloader.ui.AuroraView$$ExternalSyntheticLambda0
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                AuroraView.this.lambda$onAttachedToWindow$0(valueAnimator);
            }
        });
        this.animator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onAttachedToWindow$0(ValueAnimator a) {
        this.t = ((Float) a.getAnimatedValue()).floatValue();
        invalidate();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        if (this.animator != null) {
            this.animator.cancel();
            this.animator = null;
        }
        super.onDetachedFromWindow();
    }
}
