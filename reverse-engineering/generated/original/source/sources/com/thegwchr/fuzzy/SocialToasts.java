package com.thegwchr.fuzzy;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.thegwchr.fuzzy.Achievements;
import java.util.ArrayDeque;

/* loaded from: classes.dex */
final class SocialToasts {
    private static final int CARD = -534765536;
    private static final int GOLD = -1523638;
    static final int KIND_ACHIEVEMENT = 3;
    static final int KIND_ACHIEVEMENT_ID = 5;
    static final int KIND_FRIEND_ACCEPTED = 2;
    static final int KIND_FRIEND_ONLINE = 0;
    static final int KIND_FRIEND_REQUEST = 1;
    static final int KIND_MESSAGE = 7;
    static final int KIND_NOTICE = 4;
    private static final int ORANGE = -1007568;
    private static final long SHOW_MS = 5000;
    private static final long SLIDE_MS = 260;
    private static final int SUBTLE = -2565928;
    private final Activity activity;
    private boolean attached;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final ArrayDeque<Toast> queue = new ArrayDeque<>();
    private FrameLayout root;
    private boolean showing;

    private static final class Toast {
        final String body;
        final int kind;
        final String title;

        Toast(int i, String str, String str2) {
            this.kind = i;
            this.title = str;
            this.body = str2;
        }
    }

    SocialToasts(Activity activity) {
        this.activity = activity;
    }

    private boolean attach() {
        if (this.attached) {
            return true;
        }
        if (this.activity.getWindow().getDecorView().getWindowToken() == null) {
            return false;
        }
        this.root = new FrameLayout(this.activity);
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, KIND_FRIEND_ACCEPTED, 280, -3);
        layoutParams.gravity = 8388661;
        layoutParams.x = dp(16);
        layoutParams.y = dp(16);
        layoutParams.setTitle("SocialClubToasts");
        layoutParams.layoutInDisplayCutoutMode = KIND_FRIEND_REQUEST;
        try {
            this.activity.getWindowManager().addView(this.root, layoutParams);
            this.attached = true;
            return true;
        } catch (RuntimeException e) {
            GTAVNativeActivity.logStatus("GTAVSocial", "toast window refused: " + e);
            return false;
        }
    }

    private View card(Toast toast) {
        int i;
        Bitmap icon;
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(KIND_FRIEND_ONLINE);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(12), dp(10), dp(16), dp(10));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(CARD);
        gradientDrawable.setCornerRadius(0.0f);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setElevation(dp(8));
        if (toast.kind == KIND_ACHIEVEMENT_ID) {
            try {
                i = Integer.parseInt(toast.body.trim());
            } catch (NumberFormatException unused) {
                i = -1;
            }
            Achievements.Definition definition = Achievements.get(this.activity, i);
            icon = Achievements.icon(this.activity, definition, false);
            String str = toast.title;
            String str2 = "";
            if (definition != null) {
                StringBuilder sb = new StringBuilder();
                sb.append(definition.title);
                if (!definition.description.isEmpty()) {
                    str2 = "\n" + definition.description;
                }
                sb.append(str2);
                str2 = sb.toString();
            }
            toast = new Toast(KIND_ACHIEVEMENT, str, str2);
        } else {
            icon = null;
        }
        boolean z = toast.kind == KIND_ACHIEVEMENT ? KIND_FRIEND_REQUEST : KIND_FRIEND_ONLINE;
        if (icon != null) {
            ImageView imageView = new ImageView(this.activity);
            imageView.setImageBitmap(icon);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(48), dp(48)));
        } else {
            TextView textView = new TextView(this.activity);
            textView.setText(z ? "★" : "SC");
            textView.setGravity(17);
            textView.setTextColor(z ? -14016512 : -16777216);
            textView.setTypeface(GtaFrontend.font(this.activity), KIND_FRIEND_REQUEST);
            textView.setTextSize(KIND_FRIEND_ACCEPTED, z ? 20.0f : 14.0f);
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setShape(KIND_FRIEND_ONLINE);
            gradientDrawable2.setColor(z ? GOLD : ORANGE);
            textView.setBackground(gradientDrawable2);
            linearLayout.addView(textView, new LinearLayout.LayoutParams(dp(40), dp(40)));
        }
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(KIND_FRIEND_REQUEST);
        linearLayout2.setPadding(dp(12), KIND_FRIEND_ONLINE, KIND_FRIEND_ONLINE, KIND_FRIEND_ONLINE);
        TextView textView2 = new TextView(this.activity);
        textView2.setText(toast.title);
        textView2.setTextColor(-1);
        textView2.setTypeface(GtaFrontend.font(this.activity), KIND_FRIEND_REQUEST);
        textView2.setTextSize(KIND_FRIEND_ACCEPTED, 14.0f);
        linearLayout2.addView(textView2);
        if (!toast.body.isEmpty()) {
            TextView textView3 = new TextView(this.activity);
            textView3.setText(toast.body);
            textView3.setTextColor(SUBTLE);
            textView3.setTypeface(GtaFrontend.font(this.activity));
            textView3.setTextSize(KIND_FRIEND_ACCEPTED, 13.0f);
            textView3.setMaxWidth(dp(300));
            linearLayout2.addView(textView3);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-2, -2));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(int i) {
        return Math.round(i * this.activity.getResources().getDisplayMetrics().density);
    }

    static boolean enabled(Context context) {
        return context.getSharedPreferences("launcher", KIND_FRIEND_ONLINE).getBoolean("socialToasts", true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void next() {
        if (this.showing || this.queue.isEmpty()) {
            return;
        }
        if (this.attached) {
            this.attached = false;
            try {
                this.activity.getWindowManager().removeViewImmediate(this.root);
            } catch (RuntimeException unused) {
            }
        }
        if (!attach()) {
            this.handler.postDelayed(new Runnable() { // from class: com.thegwchr.fuzzy.SocialToasts.2
                @Override // java.lang.Runnable
                public void run() {
                    SocialToasts.this.next();
                }
            }, 1000L);
            return;
        }
        this.showing = true;
        final View card = card(this.queue.pollFirst());
        this.root.removeAllViews();
        this.root.addView(card);
        card.setAlpha(0.0f);
        card.setTranslationX(dp(60));
        card.animate().alpha(1.0f).translationX(0.0f).setDuration(SLIDE_MS).start();
        this.handler.postDelayed(new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialToasts.3
            final /* synthetic */ SocialToasts this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                ViewPropertyAnimator duration = card.animate().alpha(0.0f).translationX(this.this$0.dp(60)).setDuration(SocialToasts.SLIDE_MS);
                final View view = card;
                duration.withEndAction(new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialToasts.3.1
                    final /* synthetic */ AnonymousClass3 this$1;

                    {
                        this.this$1 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        this.this$1.this$0.root.removeView(view);
                        this.this$1.this$0.showing = false;
                        this.this$1.this$0.next();
                    }
                }).start();
            }
        }, SHOW_MS);
    }

    static void notice(Context context, String str) {
        GTAVNativeActivity.feedNotice(str);
    }

    static void setEnabled(Context context, boolean z) {
        context.getSharedPreferences("launcher", KIND_FRIEND_ONLINE).edit().putBoolean("socialToasts", z).apply();
    }

    void detach() {
        this.handler.removeCallbacksAndMessages(null);
        this.queue.clear();
        this.showing = false;
        if (this.attached) {
            this.attached = false;
            try {
                this.activity.getWindowManager().removeViewImmediate(this.root);
            } catch (RuntimeException unused) {
            }
        }
    }

    void show(final int i, final String str, final String str2) {
        if (i == KIND_NOTICE || enabled(this.activity)) {
            this.handler.post(new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialToasts.1
                final /* synthetic */ SocialToasts this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    if (this.this$0.queue.size() >= 8) {
                        this.this$0.queue.pollFirst();
                    }
                    ArrayDeque arrayDeque = this.this$0.queue;
                    int i2 = i;
                    String str3 = str;
                    if (str3 == null) {
                        str3 = "";
                    }
                    String str4 = str2;
                    arrayDeque.add(new Toast(i2, str3, str4 != null ? str4 : ""));
                    this.this$0.next();
                }
            });
        }
    }
}
