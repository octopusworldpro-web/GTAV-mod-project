package com.thegwchr.fuzzy;

import android.R;
import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

/* loaded from: classes.dex */
final class GtaFrontend {
    static final int ACCENT = -13799751;
    static final int ALERT = -997296;
    static final int BACKDROP = -436207616;
    static final int BAR_EMPTY = -12961222;
    static final int DIM = -6645094;
    static final String PAD_COLUMN = "pad-column";
    static final int PANEL = -939524096;
    static final String PILL_TAG = "pad:";
    static final int ROW = -1610612736;
    static final int ROW_SELECTED = -1;
    static final int TEXT = -1;
    static final int TEXT_SELECTED = -16777216;
    private static boolean s_PadLook;
    private static int s_StickX;
    private static int s_StickY;
    private static final WeakHashMap<View, String> s_Pills = new WeakHashMap<>();
    private static final WeakHashMap<View, Integer> s_PillGaps = new WeakHashMap<>();
    private static final Map<String, Bitmap> s_PadIcons = new HashMap();
    private static final Set<Integer> s_ConsumedDowns = new HashSet();
    private static WeakReference<View> s_ActiveColumn = new WeakReference<>(null);
    private static WeakReference<Row> s_ReturnRow = new WeakReference<>(null);
    private static final WeakHashMap<View, Runnable> s_ColumnFocus = new WeakHashMap<>();

    static final class Builder {
        private final Activity activity;
        private DialogInterface.OnClickListener itemListener;
        private String[] items;
        private final String[] labels = new String[3];
        private final DialogInterface.OnClickListener[] listeners = new DialogInterface.OnClickListener[3];
        private CharSequence message;
        private final CharSequence title;
        private View view;
        private static final int[] WHICH = {-1, -2, -3};
        private static final String[] GLYPHS = {"A", "B", "X"};

        Builder(Activity activity, CharSequence charSequence) {
            this.activity = activity;
            this.title = charSequence;
        }

        private void styleForm(View view) {
            if (view instanceof EditText) {
                EditText editText = (EditText) view;
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(-16119286);
                gradientDrawable.setStroke(GtaFrontend.dp(this.activity, 1.0f), -2130706433);
                editText.setBackground(gradientDrawable);
                editText.setTextColor(-1);
                editText.setHintTextColor(GtaFrontend.DIM);
                editText.setTypeface(GtaFrontend.font(this.activity));
                editText.setPadding(GtaFrontend.dp(this.activity, 12.0f), GtaFrontend.dp(this.activity, 10.0f), GtaFrontend.dp(this.activity, 12.0f), GtaFrontend.dp(this.activity, 10.0f));
                ViewGroup.LayoutParams layoutParams = editText.getLayoutParams();
                if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                    ((ViewGroup.MarginLayoutParams) layoutParams).bottomMargin = GtaFrontend.dp(this.activity, 8.0f);
                    return;
                }
                return;
            }
            if (view instanceof CompoundButton) {
                TextView textView = (TextView) view;
                textView.setTextColor(-1);
                textView.setTypeface(GtaFrontend.font(this.activity));
                ((CompoundButton) view).setButtonTintList(ColorStateList.valueOf(-1));
                return;
            }
            if (view instanceof TextView) {
                TextView textView2 = (TextView) view;
                textView2.setTextColor(-1);
                textView2.setTypeface(GtaFrontend.font(this.activity));
            } else if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                viewGroup.setPadding(0, 0, 0, 0);
                for (int i = 0; i < viewGroup.getChildCount(); i++) {
                    styleForm(viewGroup.getChildAt(i));
                }
            }
        }

        Builder setItems(String[] strArr, DialogInterface.OnClickListener onClickListener) {
            this.items = strArr;
            this.itemListener = onClickListener;
            return this;
        }

        Builder setMessage(CharSequence charSequence) {
            this.message = charSequence;
            return this;
        }

        Builder setNegativeButton(String str, DialogInterface.OnClickListener onClickListener) {
            this.labels[1] = str;
            this.listeners[1] = onClickListener;
            return this;
        }

        Builder setNeutralButton(String str, DialogInterface.OnClickListener onClickListener) {
            this.labels[2] = str;
            this.listeners[2] = onClickListener;
            return this;
        }

        Builder setPositiveButton(String str, DialogInterface.OnClickListener onClickListener) {
            this.labels[0] = str;
            this.listeners[0] = onClickListener;
            return this;
        }

        Builder setView(View view) {
            this.view = view;
            return this;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r16v0 */
        /* JADX WARN: Type inference failed for: r16v1 */
        /* JADX WARN: Type inference failed for: r16v2 */
        /* JADX WARN: Type inference failed for: r1v0, types: [android.view.View, android.view.ViewGroup, android.widget.LinearLayout] */
        /* JADX WARN: Type inference failed for: r2v2, types: [android.view.View, android.view.ViewGroup, android.widget.FrameLayout] */
        /* JADX WARN: Type inference failed for: r3v2, types: [android.view.View, android.widget.ScrollView] */
        Shown show() {
            ?? r16;
            ?? linearLayout = new LinearLayout(this.activity);
            boolean z = true;
            linearLayout.setOrientation(1);
            linearLayout.setPadding(GtaFrontend.dp(this.activity, 32.0f), GtaFrontend.dp(this.activity, 24.0f), GtaFrontend.dp(this.activity, 32.0f), GtaFrontend.dp(this.activity, 24.0f));
            ?? scrollView = new ScrollView(this.activity);
            LinearLayout linearLayout2 = new LinearLayout(this.activity);
            linearLayout2.setOrientation(1);
            linearLayout2.setGravity(1);
            Activity activity = this.activity;
            CharSequence charSequence = this.title;
            if (charSequence == null) {
                charSequence = "";
            }
            TextView text = GtaFrontend.text(activity, charSequence, 40.0f, GtaFrontend.ALERT, true);
            text.setAllCaps(false);
            text.setGravity(17);
            linearLayout2.addView(text);
            View view = new View(this.activity);
            view.setBackgroundColor(-2130706433);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(GtaFrontend.dp(this.activity, 520.0f), GtaFrontend.dp(this.activity, 1.0f));
            layoutParams.topMargin = GtaFrontend.dp(this.activity, 12.0f);
            layoutParams.bottomMargin = GtaFrontend.dp(this.activity, 14.0f);
            linearLayout2.addView(view, layoutParams);
            CharSequence charSequence2 = this.message;
            if (charSequence2 != null && charSequence2.length() > 0) {
                TextView text2 = GtaFrontend.text(this.activity, this.message, 17.0f, -1, false);
                text2.setGravity(17);
                text2.setLineSpacing(0.0f, 1.2f);
                text2.setMaxWidth(GtaFrontend.dp(this.activity, 620.0f));
                text2.setPadding(0, 0, 0, GtaFrontend.dp(this.activity, 12.0f));
                linearLayout2.addView(text2);
            }
            View view2 = this.view;
            if (view2 != null) {
                if (view2.getParent() instanceof ViewGroup) {
                    ((ViewGroup) this.view.getParent()).removeView(this.view);
                }
                styleForm(this.view);
                linearLayout2.addView(this.view, new LinearLayout.LayoutParams(GtaFrontend.dp(this.activity, 520.0f), -2));
            }
            final Dialog[] dialogArr = new Dialog[1];
            String[] strArr = this.items;
            if (strArr != null) {
                Row[] rowArr = new Row[strArr.length];
                final int i = 0;
                while (i < this.items.length) {
                    boolean z2 = z;
                    Row row = new Row(this.activity, this.items[i]);
                    rowArr[i] = row;
                    row.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.GtaFrontend.Builder.1
                        final /* synthetic */ Builder this$0;

                        {
                            this.this$0 = this;
                        }

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view3) {
                            dialogArr[0].dismiss();
                            if (this.this$0.itemListener != null) {
                                this.this$0.itemListener.onClick(dialogArr[0], i);
                            }
                        }
                    });
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(GtaFrontend.dp(this.activity, 520.0f), -2);
                    layoutParams2.bottomMargin = GtaFrontend.dp(this.activity, 2.0f);
                    linearLayout2.addView(rowArr[i], layoutParams2);
                    i++;
                    z = z2;
                }
                r16 = z;
                GtaFrontend.selectable(rowArr);
            } else {
                r16 = 1;
            }
            scrollView.addView(linearLayout2);
            ?? frameLayout = new FrameLayout(this.activity);
            frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-2, -2, 17));
            linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            LinearLayout pillBar = GtaFrontend.pillBar(this.activity);
            HashMap hashMap = new HashMap();
            for (final int i2 = 0; i2 < 3; i2++) {
                String str = this.labels[i2];
                if (str != null) {
                    View pill = GtaFrontend.pill(this.activity, GLYPHS[i2], str, null);
                    pill.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.GtaFrontend.Builder.2
                        final /* synthetic */ Builder this$0;

                        {
                            this.this$0 = this;
                        }

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view3) {
                            dialogArr[0].dismiss();
                            if (this.this$0.listeners[i2] != null) {
                                this.this$0.listeners[i2].onClick(dialogArr[0], Builder.WHICH[i2]);
                            }
                        }
                    });
                    hashMap.put(Integer.valueOf(WHICH[i2]), pill);
                    GtaFrontend.addPill(pillBar, pill);
                }
            }
            if (this.labels[r16] == null && this.items != null) {
                GtaFrontend.addPill(pillBar, GtaFrontend.pill(this.activity, "B", Tr.t(Tr.BACK), new Runnable(this) { // from class: com.thegwchr.fuzzy.GtaFrontend.Builder.3
                    final /* synthetic */ Builder this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        dialogArr[0].dismiss();
                    }
                }));
            }
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = GtaFrontend.dp(this.activity, 12.0f);
            linearLayout.addView(pillBar, layoutParams3);
            Dialog screen = GtaFrontend.screen(this.activity, linearLayout, GtaFrontend.BACKDROP);
            dialogArr[0] = screen;
            Shown shown = new Shown(screen);
            shown.buttons.putAll(hashMap);
            dialogArr[0].show();
            return shown;
        }
    }

    interface Choice {
        void chosen(int i);
    }

    static final class OptionRow extends Row {
        private int index;
        Listener listener;
        private final String[] options;

        interface Listener {
            void changed(int i);
        }

        OptionRow(Context context, CharSequence charSequence, String[] strArr, int i) {
            super(context, charSequence);
            this.options = strArr;
            this.index = Math.max(0, Math.min(strArr.length - 1, i));
            refresh();
        }

        @Override // com.thegwchr.fuzzy.GtaFrontend.Row
        boolean handle(MotionEvent motionEvent) {
            if (motionEvent.getActionMasked() != 1) {
                return true;
            }
            step(motionEvent.getX() < ((float) getWidth()) * 0.5f ? -1 : 1);
            return true;
        }

        int index() {
            return this.index;
        }

        @Override // com.thegwchr.fuzzy.GtaFrontend.Row
        void refresh() {
            String str;
            super.refresh();
            if (this.options == null) {
                return;
            }
            TextView textView = this.value;
            if (this.selectedRow && isEnabled()) {
                str = "‹  " + this.options[this.index] + "  ›";
            } else {
                str = this.options[this.index];
            }
            textView.setText(str);
        }

        void setIndex(int i) {
            String[] strArr = this.options;
            this.index = ((i % strArr.length) + strArr.length) % strArr.length;
            refresh();
        }

        void step(int i) {
            setIndex(this.index + i);
            UiSounds.move();
            Listener listener = this.listener;
            if (listener != null) {
                listener.changed(this.index);
            }
        }
    }

    private static final class PadFocus implements View.OnFocusChangeListener {
        private final View.OnFocusChangeListener previous;

        PadFocus(View.OnFocusChangeListener onFocusChangeListener) {
            this.previous = onFocusChangeListener;
        }

        @Override // android.view.View.OnFocusChangeListener
        public void onFocusChange(View view, boolean z) {
            if (z) {
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(0);
                gradientDrawable.setStroke(GtaFrontend.dp(view.getContext(), 2.0f), -1);
                view.setForeground(gradientDrawable);
            } else {
                view.setForeground(null);
            }
            if (z && !view.isInTouchMode()) {
                UiSounds.move();
            }
            View.OnFocusChangeListener onFocusChangeListener = this.previous;
            if (onFocusChangeListener != null) {
                onFocusChangeListener.onFocusChange(view, z);
            }
        }
    }

    static class Row extends LinearLayout {
        private ValueAnimator fade;
        final TextView label;
        Runnable onSelect;
        boolean selectedRow;
        private boolean shown;
        private int shownBackground;
        private int shownText;
        final TextView value;

        Row(Context context, CharSequence charSequence) {
            super(context);
            setOrientation(0);
            setGravity(16);
            float uiScale = GtaFrontend.uiScale(context);
            setPadding(Math.round(GtaFrontend.dp(context, 12.0f) * uiScale), 0, Math.round(GtaFrontend.dp(context, 12.0f) * uiScale), 0);
            TextView text = GtaFrontend.text(context, charSequence, 16.0f, -1, false);
            this.label = text;
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView text2 = GtaFrontend.text(context, "", 16.0f, -1, false);
            this.value = text2;
            text2.setSingleLine(true);
            text2.setGravity(8388629);
            addView(text2, new LinearLayout.LayoutParams(-2, -2));
            setMinimumHeight(Math.round(GtaFrontend.dp(context, 44.0f) * uiScale));
            setFocusable(false);
            refresh();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void paint(int i, int i2) {
            this.shownBackground = i;
            this.shownText = i2;
            setBackgroundColor(i);
            this.label.setTextColor(i2);
            this.value.setTextColor(i2);
        }

        boolean handle(MotionEvent motionEvent) {
            if (motionEvent.getActionMasked() == 1) {
                if (hasOnClickListeners()) {
                    UiSounds.accept();
                }
                performClick();
            }
            return true;
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            Runnable runnable;
            if (!isEnabled()) {
                return false;
            }
            if (motionEvent.getActionMasked() == 0) {
                View columnOf = GtaFrontend.columnOf(this);
                if (columnOf != null) {
                    GtaFrontend.setActiveColumn(columnOf);
                }
                animate().scaleX(0.985f).scaleY(0.985f).setDuration(70L).start();
            } else if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
                animate().scaleX(1.0f).scaleY(1.0f).setDuration(120L).start();
            }
            if (motionEvent.getActionMasked() == 0 && (runnable = this.onSelect) != null) {
                runnable.run();
            }
            return handle(motionEvent) || motionEvent.getActionMasked() == 0;
        }

        void refresh() {
            int i = -1;
            final int i2 = this.selectedRow ? -1 : GtaFrontend.ROW;
            if (!isEnabled()) {
                i = GtaFrontend.DIM;
            } else if (this.selectedRow) {
                i = GtaFrontend.TEXT_SELECTED;
            }
            final int i3 = i;
            if (!this.shown || !isAttachedToWindow() || !isShown()) {
                ValueAnimator valueAnimator = this.fade;
                if (valueAnimator != null) {
                    valueAnimator.cancel();
                }
                paint(i2, i3);
                this.shown = true;
                return;
            }
            final int i4 = this.shownBackground;
            if (i2 == i4 && i3 == this.shownText) {
                return;
            }
            final int i5 = this.shownText;
            final ArgbEvaluator argbEvaluator = new ArgbEvaluator();
            ValueAnimator valueAnimator2 = this.fade;
            if (valueAnimator2 != null) {
                valueAnimator2.cancel();
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            this.fade = ofFloat;
            ofFloat.setDuration(110L);
            this.fade.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: com.thegwchr.fuzzy.GtaFrontend.Row.1
                final /* synthetic */ Row this$0;

                {
                    this.this$0 = this;
                }

                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator3) {
                    float floatValue = ((Float) valueAnimator3.getAnimatedValue()).floatValue();
                    this.this$0.paint(((Integer) argbEvaluator.evaluate(floatValue, Integer.valueOf(i4), Integer.valueOf(i2))).intValue(), ((Integer) argbEvaluator.evaluate(floatValue, Integer.valueOf(i5), Integer.valueOf(i3))).intValue());
                }
            });
            this.fade.start();
        }

        @Override // android.view.View
        public void setEnabled(boolean z) {
            super.setEnabled(z);
            refresh();
        }

        @Override // android.view.View
        public void setOnClickListener(View.OnClickListener onClickListener) {
            super.setOnClickListener(onClickListener);
            setFocusable(false);
        }

        void setSelectedRow(boolean z) {
            this.selectedRow = z;
            refresh();
        }
    }

    static final class Shown {
        final Map<Integer, View> buttons = new HashMap();
        final Dialog dialog;

        Shown(Dialog dialog) {
            this.dialog = dialog;
        }

        void dismiss() {
            this.dialog.dismiss();
        }

        View getButton(int i) {
            return this.buttons.get(Integer.valueOf(i));
        }
    }

    static final class SliderRow extends Row {
        private final Bar bar;
        Listener listener;

        private static final class Bar extends View {
            boolean enabled;
            float fraction;
            private final Paint paint;
            private final RectF rect;
            boolean selected;

            Bar(Context context) {
                super(context);
                this.enabled = true;
                this.paint = new Paint();
                this.rect = new RectF();
            }

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                this.paint.setColor(this.selected ? -4342339 : GtaFrontend.BAR_EMPTY);
                this.rect.set(0.0f, 0.0f, width, height);
                canvas.drawRect(this.rect, this.paint);
                this.paint.setColor(!this.enabled ? GtaFrontend.DIM : this.selected ? GtaFrontend.TEXT_SELECTED : -1);
                this.rect.set(0.0f, 0.0f, width * this.fraction, height);
                canvas.drawRect(this.rect, this.paint);
            }
        }

        interface Listener {
            void changed(float f, boolean z);
        }

        SliderRow(Context context, CharSequence charSequence, float f) {
            super(context, charSequence);
            removeView(this.value);
            Bar bar = new Bar(context);
            this.bar = bar;
            bar.fraction = f;
            addView(bar, new LinearLayout.LayoutParams(GtaFrontend.dp(context, 120.0f), GtaFrontend.dp(context, 12.0f)));
            refresh();
        }

        @Override // com.thegwchr.fuzzy.GtaFrontend.Row
        boolean handle(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0 || actionMasked == 2 || actionMasked == 1) {
                getParent().requestDisallowInterceptTouchEvent(true);
                setFraction((motionEvent.getX() - this.bar.getLeft()) / Math.max(1, this.bar.getWidth()));
                Listener listener = this.listener;
                if (listener != null) {
                    listener.changed(this.bar.fraction, actionMasked == 1);
                }
            }
            return true;
        }

        void nudge(int i) {
            setFraction(this.bar.fraction + (i * 0.05f));
            UiSounds.move();
            Listener listener = this.listener;
            if (listener != null) {
                listener.changed(this.bar.fraction, true);
            }
        }

        @Override // com.thegwchr.fuzzy.GtaFrontend.Row
        void refresh() {
            super.refresh();
            Bar bar = this.bar;
            if (bar != null) {
                bar.selected = this.selectedRow;
                bar.enabled = isEnabled();
                this.bar.invalidate();
            }
        }

        void setFraction(float f) {
            this.bar.fraction = Math.max(0.0f, Math.min(1.0f, f));
            this.bar.invalidate();
        }
    }

    private GtaFrontend() {
    }

    static View activeColumn() {
        return s_ActiveColumn.get();
    }

    static void addPill(LinearLayout linearLayout, View view) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        if (linearLayout.getChildCount() > 0) {
            layoutParams.leftMargin = dp(linearLayout.getContext(), 10.0f);
        }
        linearLayout.addView(view, layoutParams);
    }

    static String[] answerGlyphs(int i) {
        String[] strArr = {"A", "B", "X", "Y"};
        String[] strArr2 = new String[i];
        int i2 = 0;
        while (i2 < i) {
            strArr2[i2] = i2 < 4 ? strArr[i2] : String.valueOf(i2 + 1);
            i2++;
        }
        return strArr2;
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0113  */
    /* JADX WARN: Removed duplicated region for block: B:37:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void applyLook(View view, String str) {
        Drawable glyphDisc;
        ViewGroup.LayoutParams layoutParams;
        Context context = view.getContext();
        float uiScale = uiScale(context);
        int round = Math.round(dp(context, 30.0f) * uiScale);
        Bitmap padIcon = s_PadLook ? padIcon(context, str) : null;
        if (padIcon != null) {
            glyphDisc = new BitmapDrawable(context.getResources(), padIcon);
            glyphDisc.setBounds(0, 0, round, round);
        } else {
            glyphDisc = glyphDisc(context, str);
            glyphDisc.setBounds(0, 0, round, round);
        }
        if (s_PadLook) {
            view.setBackground(new ColorDrawable(PANEL));
            view.setPadding(Math.round(dp(context, 10.0f) * uiScale), Math.round(dp(context, 6.0f) * uiScale), Math.round(dp(context, 14.0f) * uiScale), Math.round(dp(context, 6.0f) * uiScale));
        } else {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-803990508);
            gradientDrawable.setStroke(dp(context, 1.0f), 822083583);
            gradientDrawable.setCornerRadius(dp(context, 30.0f));
            view.setBackground(gradientDrawable);
            view.setPadding(Math.round(dp(context, 6.0f) * uiScale), Math.round(dp(context, 5.0f) * uiScale), Math.round(dp(context, 16.0f) * uiScale), Math.round(dp(context, 5.0f) * uiScale));
        }
        if (view instanceof LinearLayout) {
            LinearLayout linearLayout = (LinearLayout) view;
            if (linearLayout.getChildCount() > 0 && (linearLayout.getChildAt(0) instanceof TextView)) {
                TextView textView = (TextView) linearLayout.getChildAt(0);
                if (padIcon != null) {
                    str = "";
                }
                textView.setText(str);
                if (padIcon == null) {
                    glyphDisc = discBackground();
                }
                textView.setBackground(glyphDisc);
                layoutParams = view.getLayoutParams();
                if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                    return;
                }
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                WeakHashMap<View, Integer> weakHashMap = s_PillGaps;
                Integer num = weakHashMap.get(view);
                if (num == null) {
                    num = Integer.valueOf(marginLayoutParams.leftMargin);
                    weakHashMap.put(view, num);
                }
                int intValue = s_PadLook ? 0 : num.intValue();
                if (marginLayoutParams.leftMargin != intValue) {
                    marginLayoutParams.leftMargin = intValue;
                    view.setLayoutParams(marginLayoutParams);
                    return;
                }
                return;
            }
        }
        if (view instanceof TextView) {
            TextView textView2 = (TextView) view;
            textView2.setCompoundDrawables(glyphDisc, null, null, null);
            textView2.setCompoundDrawablePadding(Math.round(dp(context, 10.0f) * uiScale));
        }
        layoutParams = view.getLayoutParams();
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
        }
    }

    private static void collectColumns(View view, List<View> list) {
        if (view.getVisibility() != 0) {
            return;
        }
        if (PAD_COLUMN.equals(view.getTag())) {
            list.add(view);
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                collectColumns(viewGroup.getChildAt(i), list);
            }
        }
    }

    private static void collectRows(View view, List<Row> list) {
        if (view.getVisibility() != 0) {
            return;
        }
        if (view instanceof Row) {
            if (view.isEnabled()) {
                list.add((Row) view);
            }
        } else if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                collectRows(viewGroup.getChildAt(i), list);
            }
        }
    }

    static View columnOf(View view) {
        for (ViewParent parent = view.getParent(); parent instanceof View; parent = parent.getParent()) {
            View view2 = (View) parent;
            if (PAD_COLUMN.equals(view2.getTag())) {
                return view2;
            }
        }
        return null;
    }

    static TextView description(Context context, CharSequence charSequence) {
        TextView text = text(context, charSequence, 14.0f, -1, false);
        text.setBackgroundColor(PANEL);
        float uiScale = uiScale(context);
        text.setPadding(Math.round(dp(context, 12.0f) * uiScale), Math.round(dp(context, 10.0f) * uiScale), Math.round(dp(context, 12.0f) * uiScale), Math.round(dp(context, 10.0f) * uiScale));
        text.setLineSpacing(0.0f, 1.15f);
        return text;
    }

    private static Drawable discBackground() {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-1644826);
        return gradientDrawable;
    }

    static boolean dispatchKey(View view, KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        if (keyEvent.getAction() == 1) {
            return s_ConsumedDowns.remove(Integer.valueOf(keyCode));
        }
        if (keyEvent.getAction() != 0) {
            return false;
        }
        if (keyEvent.getRepeatCount() == 0) {
            padFocus(view);
        }
        int source = keyEvent.getSource();
        if ((source & 1025) == 1025 || (source & 513) == 513 || KeyEvent.isGamepadButton(keyCode)) {
            setPadLook(true);
        }
        boolean handleKey = handleKey(view, keyCode, keyEvent.getRepeatCount());
        if (handleKey) {
            s_ConsumedDowns.add(Integer.valueOf(keyCode));
        }
        return handleKey;
    }

    static boolean dispatchMotion(View view, MotionEvent motionEvent) {
        boolean z;
        if ((motionEvent.getSource() & 16777232) != 16777232 || motionEvent.getActionMasked() != 2) {
            return false;
        }
        int i = 1;
        setPadLook(true);
        float pick = pick(motionEvent.getAxisValue(0), motionEvent.getAxisValue(15));
        float pick2 = pick(motionEvent.getAxisValue(1), motionEvent.getAxisValue(16));
        int i2 = pick < -0.6f ? -1 : pick > 0.6f ? 1 : 0;
        if (pick2 < -0.6f) {
            i = -1;
        } else if (pick2 <= 0.6f) {
            i = 0;
        }
        if (i == s_StickY || i == 0) {
            z = false;
        } else {
            z = handleKey(view, i < 0 ? 19 : 20, 0);
        }
        if (i2 != s_StickX && i2 != 0) {
            z |= handleKey(view, i2 < 0 ? 21 : 22, 0);
        }
        s_StickX = i2;
        s_StickY = i;
        return z;
    }

    static int dp(Context context, float f) {
        return Math.round(f * context.getResources().getDisplayMetrics().density);
    }

    private static boolean enterColumn(View view, Row row) {
        ArrayList arrayList = new ArrayList();
        collectRows(view, arrayList);
        if (arrayList.isEmpty()) {
            return false;
        }
        Row row2 = (Row) arrayList.get(0);
        int size = arrayList.size();
        int i = 0;
        while (true) {
            if (i >= size) {
                break;
            }
            Object obj = arrayList.get(i);
            i++;
            Row row3 = (Row) obj;
            if (row3.selectedRow) {
                row2 = row3;
                break;
            }
        }
        s_ReturnRow = new WeakReference<>(row);
        setActiveColumn(view);
        UiSounds.accept();
        if (row2.selectedRow) {
            row2.requestRectangleOnScreen(new Rect(0, 0, row2.getWidth(), row2.getHeight()), false);
            return true;
        }
        highlight(arrayList, row2);
        return true;
    }

    private static View findShown(View view, Object obj) {
        if (view.getVisibility() != 0) {
            return null;
        }
        if (obj.equals(view.getTag()) && view.isEnabled()) {
            return view;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                View findShown = findShown(viewGroup.getChildAt(childCount), obj);
                if (findShown != null) {
                    return findShown;
                }
            }
        }
        return null;
    }

    static Drawable flat(int i) {
        return new ColorDrawable(i);
    }

    static Typeface font(Context context) {
        return GameUiFont.get(context);
    }

    static Drawable glyphDisc(final Context context, final String str) {
        final int round = Math.round(dp(context, 30.0f) * uiScale(context));
        Drawable drawable = new Drawable() { // from class: com.thegwchr.fuzzy.GtaFrontend.3
            private final Paint paint = new Paint(1);

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                Rect bounds = getBounds();
                this.paint.setStyle(Paint.Style.FILL);
                this.paint.setColor(-1644826);
                canvas.drawCircle(bounds.exactCenterX(), bounds.exactCenterY(), bounds.width() / 2.0f, this.paint);
                this.paint.setColor(-15724528);
                this.paint.setTypeface(Typeface.create(GtaFrontend.font(context), 1));
                this.paint.setTextAlign(Paint.Align.CENTER);
                this.paint.setTextSize(bounds.height() * 0.5f);
                Paint.FontMetrics fontMetrics = this.paint.getFontMetrics();
                canvas.drawText(str, bounds.exactCenterX(), bounds.exactCenterY() - ((fontMetrics.ascent + fontMetrics.descent) / 2.0f), this.paint);
            }

            @Override // android.graphics.drawable.Drawable
            public int getIntrinsicHeight() {
                return round;
            }

            @Override // android.graphics.drawable.Drawable
            public int getIntrinsicWidth() {
                return round;
            }

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i) {
                this.paint.setAlpha(i);
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
                this.paint.setColorFilter(colorFilter);
            }
        };
        drawable.setBounds(0, 0, round, round);
        return drawable;
    }

    private static boolean handleKey(View view, int i, int i2) {
        int i3;
        View findFocus = view.findFocus();
        boolean z = findFocus instanceof EditText;
        ArrayList arrayList = new ArrayList();
        collectColumns(view, arrayList);
        View view2 = s_ActiveColumn.get();
        Row row = null;
        int i4 = 0;
        if (view2 == null || !arrayList.contains(view2)) {
            view2 = arrayList.isEmpty() ? null : (View) arrayList.get(0);
        }
        int indexOf = view2 == null ? -1 : arrayList.indexOf(view2);
        if (i != 4) {
            if (i != 82) {
                if (i != 97) {
                    if (i != 108) {
                        if (i == 99) {
                            return i2 == 0 && press(view, "X");
                        }
                        if (i == 100) {
                            return i2 == 0 && press(view, "Y");
                        }
                        if (i == 102) {
                            return i2 == 0 && press(view, "L1");
                        }
                        if (i == 103) {
                            return i2 == 0 && press(view, "R1");
                        }
                        if (z) {
                            return false;
                        }
                        ArrayList arrayList2 = new ArrayList();
                        if (view2 == null) {
                            view2 = view;
                        }
                        collectRows(view2, arrayList2);
                        View view3 = (indexOf < 0 || (i3 = indexOf + 1) >= arrayList.size()) ? null : (View) arrayList.get(i3);
                        int size = arrayList2.size();
                        int i5 = 0;
                        while (true) {
                            if (i5 >= size) {
                                break;
                            }
                            Object obj = arrayList2.get(i5);
                            i5++;
                            Row row2 = (Row) obj;
                            if (row2.selectedRow) {
                                row = row2;
                                break;
                            }
                        }
                        if (i != 66 && i != 96) {
                            switch (i) {
                                case 19:
                                case 20:
                                    if (!arrayList2.isEmpty()) {
                                        int indexOf2 = row == null ? -1 : arrayList2.indexOf(row);
                                        if (indexOf2 >= 0) {
                                            i4 = Math.max(0, Math.min(arrayList2.size() - 1, (i != 19 ? 1 : -1) + indexOf2));
                                        }
                                        if (i4 != indexOf2) {
                                            highlight(arrayList2, (Row) arrayList2.get(i4));
                                            break;
                                        }
                                    }
                                    break;
                                case 21:
                                case 22:
                                    int i6 = i != 21 ? 1 : -1;
                                    if (!(row instanceof OptionRow)) {
                                        if (!(row instanceof SliderRow)) {
                                            if (i6 > 0 && view3 != null && row != null) {
                                                break;
                                            } else if (i6 < 0 && indexOf > 0) {
                                                break;
                                            } else {
                                                break;
                                            }
                                        } else {
                                            ((SliderRow) row).nudge(i6);
                                            break;
                                        }
                                    } else {
                                        ((OptionRow) row).step(i6);
                                        break;
                                    }
                            }
                            return false;
                        }
                        if (i2 > 0) {
                            return !arrayList2.isEmpty();
                        }
                        if (row != null && row.hasOnClickListeners()) {
                            UiSounds.accept();
                            row.performClick();
                            return true;
                        }
                        if (row instanceof OptionRow) {
                            ((OptionRow) row).step(1);
                            return true;
                        }
                        if ((view3 != null && row != null && enterColumn(view3, row)) || press(view, "A")) {
                            return true;
                        }
                        if (!arrayList2.isEmpty() || i != 96 || findFocus == null || !findFocus.isClickable()) {
                            return !arrayList2.isEmpty();
                        }
                        UiSounds.accept();
                        findFocus.performClick();
                        return true;
                    }
                }
            }
            return i2 == 0 && press(view, "≡");
        }
        if (i2 > 0) {
            return true;
        }
        if (indexOf <= 0 || z) {
            if (press(view, "B")) {
                return true;
            }
            UiSounds.back();
            return false;
        }
        setActiveColumn((View) arrayList.get(indexOf - 1));
        Row row3 = s_ReturnRow.get();
        if (row3 != null && row3.isShown()) {
            row3.requestRectangleOnScreen(new Rect(0, 0, row3.getWidth(), row3.getHeight()), false);
        }
        UiSounds.back();
        return true;
    }

    private static void highlight(List<Row> list, Row row) {
        Runnable runnable = row.onSelect;
        if (runnable != null) {
            runnable.run();
        } else {
            if (!row.selectedRow) {
                UiSounds.move();
            }
            Iterator<Row> it = list.iterator();
            while (it.hasNext()) {
                Row next = it.next();
                next.setSelectedRow(next == row);
            }
        }
        if (!row.selectedRow) {
            row.setSelectedRow(true);
        }
        for (Row row2 : list) {
            if (row2 != row && row2.selectedRow) {
                row2.setSelectedRow(false);
            }
        }
        row.requestRectangleOnScreen(new Rect(0, 0, row.getWidth(), row.getHeight()), false);
    }

    static void onColumnFocus(View view, Runnable runnable) {
        s_ColumnFocus.put(view, runnable);
    }

    static <T extends View> T padColumn(T t) {
        t.setTag(PAD_COLUMN);
        return t;
    }

    static void padFocus(View view) {
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                padFocus(viewGroup.getChildAt(i));
            }
        }
        String str = s_Pills.get(view);
        if (str != null && s_PadLook) {
            applyLook(view, str);
        }
        if ((view.getTag() instanceof String) && ((String) view.getTag()).startsWith(PILL_TAG)) {
            view.setFocusable(false);
            return;
        }
        if ((view instanceof ScrollView) && view.isFocusable()) {
            view.setFocusable(false);
            return;
        }
        if (!view.isFocusable() || (view instanceof Row) || (view instanceof EditText) || (view instanceof Button)) {
            return;
        }
        view.setDefaultFocusHighlightEnabled(false);
        View.OnFocusChangeListener onFocusChangeListener = view.getOnFocusChangeListener();
        if (onFocusChangeListener instanceof PadFocus) {
            return;
        }
        view.setOnFocusChangeListener(new PadFocus(onFocusChangeListener));
    }

    private static Bitmap padIcon(Context context, String str) {
        String str2;
        str.getClass();
        Bitmap bitmap = null;
        switch (str) {
            case "A":
                str2 = "pad_a";
                break;
            case "B":
                str2 = "pad_b";
                break;
            case "X":
                str2 = "pad_x";
                break;
            case "Y":
                str2 = "pad_y";
                break;
            case "L1":
                str2 = "pad_lb";
                break;
            case "R1":
                str2 = "pad_rb";
                break;
            default:
                return null;
        }
        Map<String, Bitmap> map = s_PadIcons;
        if (map.containsKey(str2)) {
            return map.get(str2);
        }
        try {
            InputStream open = context.getAssets().open("touch/" + str2 + ".png");
            try {
                bitmap = BitmapFactory.decodeStream(open);
                if (open != null) {
                    open.close();
                }
            } finally {
            }
        } catch (IOException unused) {
        }
        s_PadIcons.put(str2, bitmap);
        return bitmap;
    }

    private static float pick(float f, float f2) {
        return Math.abs(f2) > Math.abs(f) ? f2 : f;
    }

    static View pill(Context context, final String str, CharSequence charSequence, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(context);
        s_Pills.put(linearLayout, str);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        float uiScale = uiScale(context);
        TextView text = text(context, str, 15.0f, -15724528, false);
        text.setGravity(17);
        text.setTypeface(font(context), 1);
        linearLayout.addView(text, new LinearLayout.LayoutParams(Math.round(dp(context, 30.0f) * uiScale), Math.round(dp(context, 30.0f) * uiScale)));
        TextView text2 = text(context, charSequence, 17.0f, -1, false);
        text2.setSingleLine(true);
        text2.setPadding(Math.round(dp(context, 10.0f) * uiScale), 0, 0, 0);
        linearLayout.addView(text2);
        applyLook(linearLayout, str);
        linearLayout.setClickable(true);
        linearLayout.setTag(PILL_TAG + str);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.GtaFrontend.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if ("B".equals(str)) {
                    UiSounds.back();
                } else {
                    UiSounds.accept();
                }
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    runnable2.run();
                }
            }
        });
        return linearLayout;
    }

    static LinearLayout pillBar(Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(8388629);
        return linearLayout;
    }

    private static boolean press(View view, String str) {
        View findShown = findShown(view, PILL_TAG + str);
        if (findShown == null) {
            return false;
        }
        findShown.performClick();
        return true;
    }

    static Dialog screen(Activity activity, View view, int i) {
        final FrameLayout frameLayout = new FrameLayout(activity);
        Dialog dialog = new Dialog(activity, R.style.Theme.Black.NoTitleBar.Fullscreen) { // from class: com.thegwchr.fuzzy.GtaFrontend.4
            @Override // android.app.Dialog, android.view.Window.Callback
            public boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
                return (getWindow() != null && GtaFrontend.dispatchMotion(getWindow().getDecorView(), motionEvent)) || super.dispatchGenericMotionEvent(motionEvent);
            }

            @Override // android.app.Dialog, android.view.Window.Callback
            public boolean dispatchKeyEvent(KeyEvent keyEvent) {
                return (getWindow() != null && GtaFrontend.dispatchKey(getWindow().getDecorView(), keyEvent)) || super.dispatchKeyEvent(keyEvent);
            }

            @Override // android.app.Dialog, android.view.Window.Callback
            public boolean dispatchTouchEvent(MotionEvent motionEvent) {
                if (motionEvent.getActionMasked() == 0) {
                    GtaFrontend.touched();
                }
                return super.dispatchTouchEvent(motionEvent);
            }

            @Override // android.app.Dialog
            protected void onStart() {
                super.onStart();
                frameLayout.setAlpha(0.0f);
                frameLayout.setTranslationY(GtaFrontend.dp(getContext(), 10.0f));
                frameLayout.animate().alpha(1.0f).translationY(0.0f).setDuration(170L).setInterpolator(new DecelerateInterpolator()).start();
            }
        };
        dialog.requestWindowFeature(1);
        frameLayout.setBackgroundColor(i);
        frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        dialog.setContentView(frameLayout);
        dialog.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.thegwchr.fuzzy.GtaFrontend.5
            @Override // android.content.DialogInterface.OnShowListener
            public void onShow(DialogInterface dialogInterface) {
                GtaFrontend.padFocus(frameLayout);
            }
        });
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(-1, -1);
            window.addFlags(256);
            window.getDecorView().setSystemUiVisibility(5894);
        }
        return dialog;
    }

    static TextView sectionHeader(Context context, CharSequence charSequence) {
        TextView text = text(context, charSequence, 15.0f, -1, false);
        text.setAllCaps(true);
        text.setGravity(17);
        text.setPadding(0, dp(context, 8.0f), 0, dp(context, 6.0f));
        return text;
    }

    static void selectable(final Row... rowArr) {
        for (final Row row : rowArr) {
            final Runnable runnable = row.onSelect;
            row.onSelect = new Runnable() { // from class: com.thegwchr.fuzzy.GtaFrontend.1
                @Override // java.lang.Runnable
                public void run() {
                    if (!Row.this.selectedRow) {
                        UiSounds.move();
                    }
                    Row[] rowArr2 = rowArr;
                    int length = rowArr2.length;
                    for (int i = 0; i < length; i++) {
                        Row row2 = rowArr2[i];
                        row2.setSelectedRow(row2 == Row.this);
                    }
                    Runnable runnable2 = runnable;
                    if (runnable2 != null) {
                        runnable2.run();
                    }
                }
            };
        }
    }

    static void setActiveColumn(View view) {
        if (s_ActiveColumn.get() == view) {
            return;
        }
        s_ActiveColumn = new WeakReference<>(view);
        ArrayList arrayList = new ArrayList(s_ColumnFocus.values());
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            Runnable runnable = (Runnable) obj;
            if (runnable != null) {
                runnable.run();
            }
        }
    }

    private static void setPadLook(boolean z) {
        if (s_PadLook == z) {
            return;
        }
        s_PadLook = z;
        ArrayList arrayList = new ArrayList(s_Pills.entrySet());
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            Map.Entry entry = (Map.Entry) obj;
            if (entry.getKey() != null) {
                applyLook((View) entry.getKey(), (String) entry.getValue());
            }
        }
    }

    static void stylePill(TextView textView, String str) {
        textView.setTag(PILL_TAG + str);
        s_Pills.put(textView, str);
        Context context = textView.getContext();
        textView.setGravity(16);
        textView.setTextColor(-1);
        textView.setTypeface(font(context));
        textView.setSingleLine(true);
        textView.setTextSize(2, uiScale(context) * 17.0f);
        applyLook(textView, str);
        textView.setAllCaps(false);
        textView.setStateListAnimator(null);
        textView.setMinHeight(0);
        textView.setMinimumHeight(0);
        textView.setMinWidth(0);
        textView.setMinimumWidth(0);
    }

    static LinearLayout tabs(Context context, String[] strArr, int i) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        int i2 = 0;
        while (i2 < strArr.length) {
            boolean z = i2 == i;
            LinearLayout linearLayout2 = new LinearLayout(context);
            linearLayout2.setOrientation(1);
            View view = new View(context);
            view.setBackgroundColor(z ? ACCENT : 0);
            linearLayout2.addView(view, new LinearLayout.LayoutParams(-1, dp(context, 4.0f)));
            TextView text = text(context, strArr[i2], 15.0f, z ? TEXT_SELECTED : -1, false);
            text.setGravity(17);
            text.setBackgroundColor(z ? -1 : ROW);
            text.setAllCaps(true);
            linearLayout2.addView(text, new LinearLayout.LayoutParams(-1, dp(context, 36.0f)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i2 > 0) {
                layoutParams.leftMargin = dp(context, 2.0f);
            }
            linearLayout.addView(linearLayout2, layoutParams);
            i2++;
        }
        return linearLayout;
    }

    static TextView text(Context context, CharSequence charSequence, float f, int i, boolean z) {
        TextView textView = new TextView(context);
        textView.setText(charSequence);
        textView.setTypeface(font(context), z ? 1 : 0);
        textView.setTextSize(2, f * uiScale(context));
        textView.setTextColor(i);
        textView.setIncludeFontPadding(false);
        if (z) {
            textView.setTextScaleX(0.82f);
            textView.setAllCaps(true);
        }
        return textView;
    }

    static TextView title(Context context, CharSequence charSequence) {
        TextView text = text(context, charSequence, 34.0f, -1, true);
        text.setShadowLayer(dp(context, 3.0f), 0.0f, dp(context, 1.0f), -1073741824);
        return text;
    }

    static void touched() {
        setPadLook(false);
    }

    static float uiScale(Context context) {
        return Math.max(0.72f, Math.min(1.0f, context.getResources().getConfiguration().smallestScreenWidthDp / 760.0f));
    }

    static Dialog warning(Activity activity, CharSequence charSequence, CharSequence charSequence2, String[] strArr, String[] strArr2, final Choice choice) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        FrameLayout frameLayout = new FrameLayout(activity);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(1);
        TextView text = text(activity, (charSequence == null || charSequence.length() == 0) ? Tr.t(Tr.ALERT) : charSequence, 52.0f, ALERT, true);
        text.setAllCaps(false);
        text.setGravity(17);
        linearLayout2.addView(text);
        View view = new View(activity);
        view.setBackgroundColor(-2130706433);
        float uiScale = uiScale(activity);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(Math.round(dp(activity, 520.0f) * uiScale), dp(activity, 1.0f));
        layoutParams.topMargin = Math.round(dp(activity, 14.0f) * uiScale);
        layoutParams.bottomMargin = Math.round(dp(activity, 18.0f) * uiScale);
        linearLayout2.addView(view, layoutParams);
        TextView text2 = text(activity, charSequence2, 19.0f, -1, false);
        text2.setGravity(17);
        text2.setLineSpacing(0.0f, 1.2f);
        text2.setMaxWidth(Math.round(dp(activity, 620.0f) * uiScale));
        linearLayout2.addView(text2);
        View view2 = new View(activity);
        view2.setBackgroundColor(-2130706433);
        linearLayout2.addView(view2, layoutParams);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.setFillViewport(false);
        scrollView.addView(linearLayout2);
        frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-2, -2, 17));
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        final Dialog[] dialogArr = new Dialog[1];
        LinearLayout pillBar = pillBar(activity);
        final int i = 0;
        while (i < strArr.length) {
            addPill(pillBar, pill(activity, (strArr2 == null || i >= strArr2.length) ? String.valueOf((char) (i + 65)) : strArr2[i], strArr[i], new Runnable() { // from class: com.thegwchr.fuzzy.GtaFrontend.6
                @Override // java.lang.Runnable
                public void run() {
                    Choice choice2 = Choice.this;
                    if (choice2 != null) {
                        choice2.chosen(i);
                    }
                    Dialog dialog = dialogArr[0];
                    if (dialog != null) {
                        dialog.dismiss();
                    }
                }
            }));
            i++;
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.setMargins(dp(activity, 32.0f), 0, dp(activity, 32.0f), dp(activity, 28.0f));
        linearLayout.addView(pillBar, layoutParams2);
        Dialog screen = screen(activity, linearLayout, BACKDROP);
        dialogArr[0] = screen;
        return screen;
    }
}
