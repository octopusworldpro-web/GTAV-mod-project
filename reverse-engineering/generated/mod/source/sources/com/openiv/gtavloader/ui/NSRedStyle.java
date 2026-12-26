package com.openiv.gtavloader.ui;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.TextView;
import java.io.InputStream;

/* loaded from: classes2.dex */
public final class NSRedStyle {
    private NSRedStyle() {
    }

    public static void chip(TextView textView, int i) {
        int i2 = 859585602;
        int i3 = 1720289680;
        if (i != -1) {
            if (i == -43445) {
                i2 = 1430200357;
                i3 = -1142008484;
            } else {
                i2 = 858930229;
                i3 = -2004894831;
            }
            textView.setTextColor(i);
        }
        textView.setBackground(drawable(textView, i2, i3, 14.0f));
    }

    private static GradientDrawable drawable(View view, int i, int i2, float f) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        float f2 = view.getResources().getDisplayMetrics().density;
        gradientDrawable.setCornerRadius(f * f2);
        gradientDrawable.setStroke(Math.max(Math.round(f2), 1), i2);
        return gradientDrawable;
    }

    public static void icon(TextView textView, int i) {
        try {
            InputStream open = textView.getContext().getAssets().open("ns_tabs/" + i + ".png");
            Bitmap decodeStream = BitmapFactory.decodeStream(open);
            open.close();
            Resources resources = textView.getResources();
            BitmapDrawable bitmapDrawable = new BitmapDrawable(resources, decodeStream);
            int round = Math.round(resources.getDisplayMetrics().density * 22.0f);
            bitmapDrawable.setBounds(0, 0, round, round);
            textView.setCompoundDrawables(null, bitmapDrawable, null, null);
            textView.setCompoundDrawablePadding(2);
        } catch (Exception e) {
        }
    }

    public static void input(View view) {
        view.setBackground(drawable(view, 858270256, 1720289680, 8.0f));
    }

    public static void panel(View view) {
        view.setBackground(drawable(view, -988079328, -1429452720, 14.0f));
    }

    public static void panelMode(View view, boolean z) {
        if (z) {
            view.setBackground(drawable(view, -15000800, -1429452720, 14.0f));
        } else {
            panel(view);
        }
    }

    public static void tab(TextView textView, boolean z) {
        int i = Glass.TEXT;
        GradientDrawable gradientDrawable = null;
        if (z) {
            i = -43445;
            gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-43445);
            gradientDrawable.setCornerRadius(2.0f);
            gradientDrawable.setBounds(0, 0, 4, 55);
        }
        textView.setTextColor(i);
        textView.setBackgroundColor(0);
        Drawable drawable = textView.getCompoundDrawables()[1];
        if (drawable != null) {
            drawable.setTint(i);
        }
        textView.setCompoundDrawables(gradientDrawable, drawable, null, null);
    }
}
