package com.thegwchr.fuzzy;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes16.dex */
public final class NSBanner {
    private static final int AMBER = -1065597;
    private static final int GREEN = -7089759;
    private static final int MUTED = -4671304;
    private static final int RED = -815474;
    private static final int WHITE = -657931;
    private static Toast current;
    private static final Pattern IMPORT = Pattern.compile("(?i)\\bimported\\s*[:=]?\\s*(\\d+)\\s*[,;| ]+\\s*skipped\\s*[:=]?\\s*(\\d+)");
    private static final Pattern FAILURE_COUNT = Pattern.compile("(?i)\\bfailed\\s*[:=]?\\s*([1-9][0-9]*)");

    private static final class Notice {
        String body;
        int color;
        String title;

        Notice(String str) {
            this.title = "Notification";
            this.color = NSBanner.MUTED;
            this.body = str;
            String lowerCase = str.toLowerCase(Locale.ROOT);
            Matcher matcher = NSBanner.IMPORT.matcher(str);
            boolean find = matcher.find();
            int i = NSBanner.AMBER;
            if (find) {
                String group = matcher.group(1);
                String group2 = matcher.group(2);
                boolean matches = group.matches("0+");
                boolean matches2 = true ^ group2.matches("0+");
                this.title = matches ? "Import result" : "Import completed";
                if (!matches && !matches2 && !NSBanner.FAILURE_COUNT.matcher(str).find()) {
                    i = NSBanner.GREEN;
                }
                this.color = i;
                return;
            }
            if (lowerCase.startsWith("dlc list saved successfully")) {
                this.title = "DLC Applied";
                this.color = NSBanner.GREEN;
                return;
            }
            if (lowerCase.startsWith("apply failed:")) {
                this.title = "Apply failed";
                this.color = NSBanner.RED;
                return;
            }
            if (lowerCase.contains("failed") || lowerCase.contains("error") || lowerCase.contains("cannot") || lowerCase.contains("could not") || lowerCase.contains("unable") || lowerCase.contains("gagal") || lowerCase.contains("exception")) {
                this.title = "Action failed";
                this.color = NSBanner.RED;
                return;
            }
            if (lowerCase.contains("skipped") || lowerCase.contains("incompatible") || lowerCase.contains("warning") || lowerCase.contains("not supported")) {
                this.title = "Notice";
                this.color = NSBanner.AMBER;
                return;
            }
            if (lowerCase.contains("saved") || lowerCase.contains("success") || lowerCase.contains("applied") || lowerCase.contains("exported") || lowerCase.contains("imported") || lowerCase.contains("completed") || lowerCase.contains("berhasil") || lowerCase.contains("deleted")) {
                this.title = "Completed";
                this.color = NSBanner.GREEN;
            }
        }
    }

    private static Activity activity(Context context) {
        Context baseContext;
        int i = 0;
        while (i < 8 && context != null) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
            if ((context instanceof ContextWrapper) && (baseContext = ((ContextWrapper) context).getBaseContext()) != context) {
                i++;
                context = baseContext;
            } else {
                return null;
            }
        }
        return null;
    }

    public static void show(final Context context, CharSequence charSequence, final int i) {
        if (context == null) {
            return;
        }
        final String obj = charSequence == null ? "Notification" : charSequence.toString();
        final Activity activity = activity(context);
        if (activity == null) {
            fallback(context, obj, i);
        } else {
            activity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.NSBanner.1
                @Override // java.lang.Runnable
                public void run() {
                    if (!activity.isFinishing() && !activity.isDestroyed()) {
                        try {
                            NSBanner.render(activity, obj, i);
                        } catch (RuntimeException e) {
                            NSBanner.fallback(context, obj, i);
                        }
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void fallback(Context context, String str, int i) {
        try {
            if (current != null) {
                current.cancel();
                current = null;
            }
            Toast.makeText(context, str, i).show();
        } catch (RuntimeException e) {
        }
    }

    private static int dp(Context context, float f) {
        return Math.round(f * context.getResources().getDisplayMetrics().density);
    }

    private static GradientDrawable bg(Context context, int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(context, i3));
        if (i2 != 0) {
            gradientDrawable.setStroke(dp(context, 1.0f), i2);
        }
        return gradientDrawable;
    }

    private static TextView text(Context context, String str, float f, int i, boolean z) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.DEFAULT, 1);
        }
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void render(Activity activity, String str, int i) {
        Context applicationContext = activity.getApplicationContext();
        if (applicationContext == null) {
            applicationContext = activity;
        }
        int min = Math.min(dp(applicationContext, 310.0f), Math.max(dp(applicationContext, 160.0f), activity.getResources().getDisplayMetrics().widthPixels - dp(applicationContext, 24.0f)));
        int dp = dp(applicationContext, 12.0f);
        final int dp2 = min + dp + dp(applicationContext, 12.0f);
        FrameLayout frameLayout = new FrameLayout(applicationContext);
        final LinearLayout linearLayout = new LinearLayout(applicationContext);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(applicationContext, 12.0f), dp(applicationContext, 8.0f), dp(applicationContext, 12.0f), dp(applicationContext, 10.0f));
        linearLayout.setBackground(bg(applicationContext, -14277082, -12237499, 10));
        linearLayout.setFocusable(false);
        linearLayout.setClickable(false);
        Notice notice = new Notice(str);
        LinearLayout linearLayout2 = new LinearLayout(applicationContext);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text(applicationContext, "NS", 10.0f, WHITE, true);
        text.setGravity(17);
        text.setBackground(bg(applicationContext, -12237499, 0, 5));
        linearLayout2.addView(text, new LinearLayout.LayoutParams(dp(applicationContext, 23.0f), dp(applicationContext, 23.0f)));
        TextView text2 = text(applicationContext, "NS Trainer", 11.0f, MUTED, false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = dp(applicationContext, 8.0f);
        linearLayout2.addView(text2, layoutParams);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        View text3 = text(applicationContext, notice.title, 13.0f, notice.color, true);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(applicationContext, 4.0f);
        linearLayout.addView(text3, layoutParams2);
        TextView text4 = text(applicationContext, notice.body, 11.0f, WHITE, false);
        text4.setMaxLines(4);
        text4.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = dp(applicationContext, 4.0f);
        linearLayout.addView(text4, layoutParams3);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(min, -2, 53));
        linearLayout.setTranslationX(dp2);
        linearLayout.setAlpha(0.0f);
        final Runnable runnable = new Runnable() { // from class: com.thegwchr.fuzzy.NSBanner.2
            @Override // java.lang.Runnable
            public void run() {
                if (linearLayout.isAttachedToWindow()) {
                    linearLayout.animate().translationX(dp2).alpha(0.0f).setDuration(200L).setInterpolator(new AccelerateInterpolator()).start();
                }
            }
        };
        frameLayout.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.thegwchr.fuzzy.NSBanner.3
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                linearLayout.animate().cancel();
                linearLayout.setTranslationX(dp2);
                linearLayout.setAlpha(0.0f);
                linearLayout.animate().translationX(0.0f).alpha(1.0f).setDuration(200L).setInterpolator(new DecelerateInterpolator()).start();
                linearLayout.removeCallbacks(runnable);
                linearLayout.postDelayed(runnable, 2900L);
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                linearLayout.removeCallbacks(runnable);
                linearLayout.animate().cancel();
            }
        });
        if (current != null) {
            current.cancel();
            current = null;
        }
        Toast toast = new Toast(applicationContext);
        toast.setView(frameLayout);
        toast.setGravity(53, dp, dp);
        toast.setDuration(1);
        current = toast;
        toast.show();
    }
}
