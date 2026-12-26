package com.thegwchr.fuzzy;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;

/* loaded from: classes.dex */
public final class NSDialogStyle {
    private static GradientDrawable background(Context context, int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(context, 8.0f));
        gradientDrawable.setStroke(dp(context, 1.0f), -12499638);
        return gradientDrawable;
    }

    public static AlertDialog.Builder builder(Context context) {
        return new AlertDialog.Builder(context, context.getResources().getIdentifier("Theme.Material.Dialog.Alert", "style", "android"));
    }

    private static void button(AlertDialog alertDialog, int i, int i2) {
        Button button = alertDialog.getButton(i);
        if (button != null) {
            if ("Delete".equalsIgnoreCase(button.getText().toString())) {
                i2 = -1078392;
            }
            button.setTextColor(i2);
            button.setTextSize(13.0f);
            button.setAllCaps(false);
            button.setTypeface(GtaFrontend.font(alertDialog.getContext()));
        }
    }

    private static int dp(Context context, float f) {
        return Math.round(f * context.getResources().getDisplayMetrics().density);
    }

    public static void edit(EditText editText) {
        Context context = editText.getContext();
        editText.setBackground(background(context, -14078928));
        editText.setTextColor(-1);
        editText.setHintTextColor(-6249303);
        editText.setTextSize(15.0f);
        editText.setTypeface(GtaFrontend.font(context));
        int dp = dp(context, 12.0f);
        editText.setPadding(dp, dp, dp, dp);
    }

    public static AlertDialog show(AlertDialog.Builder builder) {
        AlertDialog show = builder.show();
        Context context = show.getContext();
        Window window = show.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(background(context, -15131874));
            window.setLayout(Math.min((int) (context.getResources().getDisplayMetrics().widthPixels * 0.88f), dp(context, 380.0f)), -2);
        }
        styleText(show, "alertTitle", 17.0f, -1);
        styleText(show, "message", 14.0f, -3025705);
        button(show, -1, -9382752);
        button(show, -2, -3025705);
        button(show, -3, -3025705);
        return show;
    }

    private static void styleText(AlertDialog alertDialog, String str, float f, int i) {
        Context context = alertDialog.getContext();
        int identifier = context.getResources().getIdentifier(str, "id", "android");
        if (identifier != 0) {
            View findViewById = alertDialog.findViewById(identifier);
            if (findViewById instanceof TextView) {
                TextView textView = (TextView) findViewById;
                textView.setTextSize(f);
                textView.setTextColor(i);
                textView.setTypeface(GtaFrontend.font(context));
            }
        }
    }
}
