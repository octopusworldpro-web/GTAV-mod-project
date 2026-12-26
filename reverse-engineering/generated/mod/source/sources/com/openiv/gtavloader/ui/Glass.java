package com.openiv.gtavloader.ui;

import android.app.Activity;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.LinearLayout;
import android.widget.TextView;

/* loaded from: classes2.dex */
public final class Glass {
    public static final int ACCENT = -10558977;
    public static final int ACTIVE = 4;
    public static final int BAD = -298619;
    public static final int BOLD = 2;
    public static final int DANGER = 2;
    public static final int MEDIUM = 1;
    public static final int NEUTRAL = 0;
    public static final int OK = -13315175;
    public static final int PRIMARY = 1;
    public static final int REGULAR = 0;
    public static final int TEXT = -723201;
    public static final int TEXT_2 = -1191905537;
    public static final int TEXT_3 = -2131429633;
    public static final int WARN = -278748;
    public static final int WARNING = 3;

    private Glass() {
    }

    public static int dp(Context c, float v) {
        return Math.round(c.getResources().getDisplayMetrics().density * v);
    }

    public static GlassDrawable surface(Context c, float radiusDp, int tint, float strength) {
        return new GlassDrawable(dp(c, radiusDp), Math.max(1, dp(c, 1.0f)), tint, strength);
    }

    public static GlassDrawable cardBackground(Context c) {
        return surface(c, 24.0f, -1, 0.1f);
    }

    public static GlassDrawable insetBackground(Context c) {
        return surface(c, 14.0f, -16777216, 0.32f);
    }

    private static GlassDrawable forKind(Context c, int kind, float radiusDp) {
        switch (kind) {
            case 1:
                return surface(c, radiusDp, -50373, 0.36f);
            case 2:
                return surface(c, radiusDp, BAD, 0.26f);
            case 3:
                return surface(c, radiusDp, WARN, 0.24f);
            case 4:
                return surface(c, radiusDp, -50373, 0.3f);
            default:
                return surface(c, radiusDp, -1, 0.11f);
        }
    }

    public static TextView text(Context c, CharSequence value, float sp, int color, int weight) {
        TextView t = new TextView(c);
        t.setText(value);
        t.setTextSize(sp);
        t.setTextColor(color);
        t.setIncludeFontPadding(false);
        switch (weight) {
            case 1:
                t.setTypeface(Typeface.create("sans-serif-medium", 0));
                return t;
            case 2:
                t.setTypeface(Typeface.create("sans-serif", 1));
                return t;
            default:
                t.setTypeface(Typeface.create("sans-serif", 0));
                return t;
        }
    }

    public static TextView caption(Context c, CharSequence value) {
        TextView t = text(c, value == null ? "" : value.toString().toUpperCase(), 11.0f, TEXT_3, 1);
        t.setLetterSpacing(0.12f);
        return t;
    }

    public static LinearLayout card(Context c) {
        LinearLayout card = new LinearLayout(c);
        card.setOrientation(1);
        int pad = dp(c, 18.0f);
        card.setPadding(pad, pad, pad, pad);
        card.setBackground(cardBackground(c));
        return card;
    }

    public static LinearLayout.LayoutParams stack(Context c, int topMarginDp) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(c, topMarginDp);
        return lp;
    }

    public static View dot(Context c, int color) {
        View v = new View(c);
        GradientDrawable d = new GradientDrawable();
        d.setShape(1);
        d.setColor(color);
        v.setBackground(d);
        int size = dp(c, 9.0f);
        v.setLayoutParams(new LinearLayout.LayoutParams(size, size));
        return v;
    }

    public static void setDotColor(View dot, int color) {
        if (dot.getBackground() instanceof GradientDrawable) {
            ((GradientDrawable) dot.getBackground()).setColor(color);
        }
    }

    public static TextView button(Context c, CharSequence label, int kind, View.OnClickListener click) {
        TextView b = text(c, label, 15.0f, TEXT, 1);
        b.setGravity(17);
        b.setMinHeight(dp(c, 48.0f));
        int h = dp(c, 16.0f);
        int v = dp(c, 12.0f);
        b.setPadding(h, v, h, v);
        b.setBackground(forKind(c, kind, 18.0f));
        b.setClickable(true);
        b.setFocusable(true);
        b.setOnClickListener(click);
        pressFeedback(b);
        return b;
    }

    public static TextView chip(Context c, CharSequence label, int kind, View.OnClickListener click) {
        TextView b = text(c, label, 12.0f, TEXT, 1);
        b.setGravity(17);
        b.setMinHeight(dp(c, 36.0f));
        int h = dp(c, 8.0f);
        int v = dp(c, 7.0f);
        b.setPadding(h, v, h, v);
        b.setBackground(forKind(c, kind, 12.0f));
        b.setClickable(true);
        b.setFocusable(true);
        b.setSingleLine(true);
        b.setEllipsize(TextUtils.TruncateAt.END);
        b.setOnClickListener(click);
        pressFeedback(b);
        return b;
    }

    public static void setKind(TextView button, int kind, float radiusDp) {
        button.setBackground(forKind(button.getContext(), kind, radiusDp));
    }

    public static void pressFeedback(View v) {
        v.setOnTouchListener(new View.OnTouchListener() { // from class: com.openiv.gtavloader.ui.Glass$$ExternalSyntheticLambda0
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return Glass.lambda$pressFeedback$0(view, motionEvent);
            }
        });
    }

    static /* synthetic */ boolean lambda$pressFeedback$0(View view, MotionEvent e) {
        switch (e.getActionMasked()) {
            case 0:
                view.animate().scaleX(0.97f).scaleY(0.97f).setDuration(90L).start();
                break;
            case 1:
            case 3:
                view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(140L).start();
                break;
        }
        return false;
    }

    public static void enableEdgeToEdge(Activity a) {
        Window w = a.getWindow();
        w.setStatusBarColor(0);
        w.setNavigationBarColor(0);
        if (Build.VERSION.SDK_INT >= 30) {
            w.setDecorFitsSystemWindows(false);
        } else {
            w.getDecorView().setSystemUiVisibility(1792);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            w.setStatusBarContrastEnforced(false);
            w.setNavigationBarContrastEnforced(false);
        }
    }

    public static void applySystemBarPadding(View v, final int left, final int top, final int right, final int bottom) {
        v.setPadding(left, top, right, bottom);
        v.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.openiv.gtavloader.ui.Glass$$ExternalSyntheticLambda1
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return Glass.lambda$applySystemBarPadding$1(left, top, right, bottom, view, windowInsets);
            }
        });
        v.requestApplyInsets();
    }

    static /* synthetic */ WindowInsets lambda$applySystemBarPadding$1(int left, int top, int right, int bottom, View view, WindowInsets insets) {
        view.setPadding(insets.getSystemWindowInsetLeft() + left, insets.getSystemWindowInsetTop() + top, insets.getSystemWindowInsetRight() + right, insets.getSystemWindowInsetBottom() + bottom);
        return insets;
    }
}
