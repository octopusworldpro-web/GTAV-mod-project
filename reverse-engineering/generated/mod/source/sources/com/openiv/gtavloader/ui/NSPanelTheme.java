package com.openiv.gtavloader.ui;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.BitmapFactory;
import android.util.Base64;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;

/* loaded from: classes2.dex */
public final class NSPanelTheme implements View.OnClickListener {
    private final ImageView button;
    private final View panel;
    private final SharedPreferences prefs;
    private boolean solid;

    private NSPanelTheme(View view, ImageView imageView, SharedPreferences sharedPreferences) {
        this.panel = view;
        this.button = imageView;
        this.prefs = sharedPreferences;
        this.solid = sharedPreferences.getBoolean("solid", false);
        update();
    }

    public static void attach(Context context, LinearLayout linearLayout, View view) {
        ImageView imageView = new ImageView(context);
        byte[] decode = Base64.decode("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", 0);
        imageView.setImageBitmap(BitmapFactory.decodeByteArray(decode, 0, decode.length));
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        float f = context.getResources().getDisplayMetrics().density;
        int round = Math.round(28.0f * f);
        int round2 = Math.round(24.0f * f);
        int round3 = Math.round(4.0f * f);
        imageView.setPadding(round3, round3, round3, round3);
        ViewGroup.LayoutParams layoutParams = new LinearLayout.LayoutParams(round, round2);
        imageView.setOnClickListener(new NSPanelTheme(view, imageView, context.getSharedPreferences("ns_overlay_theme", 0)));
        linearLayout.addView(imageView, layoutParams);
    }

    private void update() {
        View view = this.panel;
        boolean z = this.solid;
        NSRedStyle.panelMode(view, z);
        this.button.setContentDescription(z ? "Solid theme. Tap for transparent theme." : "Transparent theme. Tap for solid theme.");
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        boolean z = !this.solid;
        this.solid = z;
        update();
        this.prefs.edit().putBoolean("solid", z).apply();
    }
}
