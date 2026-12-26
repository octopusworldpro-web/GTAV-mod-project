package com.openiv.gtavloader.ui;

import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;

/* loaded from: classes2.dex */
public final class GlassSwitch extends View {
    private static final int OFF_TRACK = 872415231;
    private static final int ON_TRACK = -1285627393;
    private final ArgbEvaluator argb;
    private final RectF box;
    private boolean checked;
    private final Paint knob;
    private final Paint knobShadow;
    private OnCheckedChangeListener listener;
    private float position;
    private final Paint rim;
    private final Paint track;

    public interface OnCheckedChangeListener {
        void onCheckedChanged(GlassSwitch glassSwitch, boolean z);
    }

    public GlassSwitch(Context context) {
        super(context);
        this.track = new Paint(1);
        this.rim = new Paint(1);
        this.knobShadow = new Paint(1);
        this.knob = new Paint(1);
        this.box = new RectF();
        this.argb = new ArgbEvaluator();
        this.rim.setStyle(Paint.Style.STROKE);
        this.rim.setStrokeWidth(Glass.dp(context, 1.0f));
        this.rim.setColor(1728053247);
        this.knob.setColor(-1);
        this.knobShadow.setColor(855638016);
        setClickable(true);
        setFocusable(true);
        setOnClickListener(new View.OnClickListener() { // from class: com.openiv.gtavloader.ui.GlassSwitch$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GlassSwitch.this.lambda$new$0(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$0(View v) {
        setChecked(!this.checked, true);
    }

    public void setOnCheckedChangeListener(OnCheckedChangeListener l) {
        this.listener = l;
    }

    public boolean isChecked() {
        return this.checked;
    }

    public void setChecked(boolean value) {
        setChecked(value, false);
    }

    private void setChecked(boolean value, boolean animate) {
        if (this.checked == value) {
            return;
        }
        this.checked = value;
        float target = value ? 1.0f : 0.0f;
        if (animate && isAttachedToWindow()) {
            ValueAnimator a = ValueAnimator.ofFloat(this.position, target);
            a.setDuration(180L);
            a.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.openiv.gtavloader.ui.GlassSwitch$$ExternalSyntheticLambda1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    GlassSwitch.this.lambda$setChecked$1(valueAnimator);
                }
            });
            a.start();
        } else {
            this.position = target;
            invalidate();
        }
        if (this.listener != null) {
            this.listener.onCheckedChanged(this, value);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setChecked$1(ValueAnimator an) {
        this.position = ((Float) an.getAnimatedValue()).floatValue();
        invalidate();
    }

    @Override // android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        setMeasuredDimension(Glass.dp(getContext(), 54.0f), Glass.dp(getContext(), 32.0f));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float w = getWidth();
        float h = getHeight();
        float inset = this.rim.getStrokeWidth() / 2.0f;
        this.box.set(inset, inset, w - inset, h - inset);
        this.track.setColor(((Integer) this.argb.evaluate(this.position, Integer.valueOf(OFF_TRACK), Integer.valueOf(ON_TRACK))).intValue());
        float r = this.box.height() / 2.0f;
        canvas.drawRoundRect(this.box, r, r, this.track);
        canvas.drawRoundRect(this.box, r, r, this.rim);
        float pad = Glass.dp(getContext(), 4.0f);
        float knobR = (h / 2.0f) - pad;
        float cx = pad + knobR + (this.position * ((w - (pad * 2.0f)) - (knobR * 2.0f)));
        float cy = h / 2.0f;
        canvas.drawCircle(cx, Glass.dp(getContext(), 1.0f) + cy, knobR, this.knobShadow);
        canvas.drawCircle(cx, cy, knobR, this.knob);
    }
}
