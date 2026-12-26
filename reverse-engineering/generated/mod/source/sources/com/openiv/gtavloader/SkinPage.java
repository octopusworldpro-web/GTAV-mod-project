package com.openiv.gtavloader;

import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.openiv.gtavloader.Bridge;
import com.openiv.gtavloader.ui.Glass;
import com.openiv.gtavloader.ui.NSRedStyle;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Random;

/* loaded from: classes3.dex */
final class SkinPage {
    private static final int ACCENT = -43445;
    private static final String KEY_OUTFIT = "skin_random_outfit";
    private static final String KEY_RECENT = "skin_recent";
    private static final int MAX_RESULTS = 150;
    private static final int MAX_RETRY = 60;
    private static final String PREF = "bhai_trainer";
    private static final long RETRY_MS = 150;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Random RNG = new Random();
    private static String query = "";
    private static int category = -1;
    private static int busyToken = 0;

    final class Apply implements Runnable {
        private final String e;
        private final NSMenuService s;

        Apply(NSMenuService nSMenuService, String str) {
            this.s = nSMenuService;
            this.e = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            SkinPage.lambda$item$10(this.s, this.e, null);
        }
    }

    static String baseName(String str) {
        String title = title(str);
        int lastIndexOf = title.lastIndexOf(" (");
        return (lastIndexOf < 0 || !title.endsWith(")")) ? title : title.substring(0, lastIndexOf);
    }

    private static void chipGrid(NSMenuService nSMenuService, LinearLayout linearLayout, String[] strArr) {
        LinearLayout linearLayout2 = null;
        for (int i = 1; i < strArr.length; i++) {
            String str = strArr[i];
            if ((i - 1) % 2 == 0) {
                linearLayout2 = row(nSMenuService, new View[0]);
                linearLayout.addView(linearLayout2);
            }
            String baseName = baseName(str);
            String note = note(str);
            if (!note.isEmpty()) {
                baseName = baseName + "\n" + note;
            }
            TextView chip = chip(nSMenuService, baseName, -1, new Apply(nSMenuService, str));
            chip.setTextSize(9.0f);
            chip.setSingleLine(false);
            chip.setMaxLines(2);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            int dp = dp(nSMenuService, 3.0f);
            layoutParams.rightMargin = dp;
            layoutParams.bottomMargin = dp;
            linearLayout2.addView(chip, layoutParams);
        }
        if ((strArr.length - 1) % 2 == 0 || linearLayout2 == null) {
            return;
        }
        linearLayout2.addView(new View(nSMenuService), new LinearLayout.LayoutParams(0, 1, 1.0f));
    }

    static String note(String str) {
        String title = title(str);
        int lastIndexOf = title.lastIndexOf(" (");
        return (lastIndexOf < 0 || !title.endsWith(")")) ? "" : title.substring(lastIndexOf + 2, title.length() - 1);
    }

    private static void recentSection(NSMenuService nSMenuService, LinearLayout linearLayout) {
        List<String> recent = recent(nSMenuService);
        if (recent.isEmpty()) {
            return;
        }
        linearLayout.addView(section(nSMenuService, "RECENTLY USED"));
        LinearLayout linearLayout2 = new LinearLayout(nSMenuService);
        linearLayout2.setOrientation(1);
        Iterator<String> it = recent.iterator();
        while (it.hasNext()) {
            linearLayout2.addView(item(nSMenuService, it.next(), null));
        }
        linearLayout.addView(linearLayout2);
    }

    /* JADX WARN: Unreachable blocks removed: 7, instructions: 19 */
    static void render(final NSMenuService nSMenuService, final LinearLayout linearLayout) {
        linearLayout.addView(section(nSMenuService, "MAIN CHARACTERS"));
        linearLayout.addView(row(nSMenuService, chip(nSMenuService, "MICHAEL", -1, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                SkinPage.apply(NSMenuService.this, "player_zero", "Michael De Santa");
            }
        }), chip(nSMenuService, "FRANKLIN", -1, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                SkinPage.apply(NSMenuService.this, "player_one", "Franklin Clinton");
            }
        }), chip(nSMenuService, "TREVOR", -1, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                SkinPage.apply(NSMenuService.this, "player_two", "Trevor Philips");
            }
        })));
        boolean randomOutfit = randomOutfit(nSMenuService);
        linearLayout.addView(section(nSMenuService, "OUTFIT AFTER SWITCH"));
        View[] viewArr = new View[3];
        viewArr[0] = chip(nSMenuService, randomOutfit ? "RANDOM ●" : "RANDOM", randomOutfit ? ACCENT : -1, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                SkinPage.setOutfit(NSMenuService.this, linearLayout, true);
            }
        });
        viewArr[1] = chip(nSMenuService, !randomOutfit ? "DEFAULT ●" : "DEFAULT", randomOutfit ? -1 : ACCENT, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                SkinPage.setOutfit(NSMenuService.this, linearLayout, false);
            }
        });
        viewArr[2] = chip(nSMenuService, "RANDOM SKIN", Glass.ACCENT, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                SkinPage.randomSkin(NSMenuService.this);
            }
        });
        linearLayout.addView(row(nSMenuService, viewArr));
        LinearLayout linearLayout2 = new LinearLayout(nSMenuService);
        linearLayout2.setOrientation(1);
        linearLayout.addView(searchRow(nSMenuService, linearLayout2));
        SkinListPage.renderControls(nSMenuService, linearLayout);
        linearLayout.addView(section(nSMenuService, "CATEGORIES"));
        linearLayout.addView(categoryGrid(nSMenuService, linearLayout));
        linearLayout.addView(linearLayout2);
        renderList(nSMenuService, linearLayout2);
        recentSection(nSMenuService, linearLayout);
    }

    private SkinPage() {
    }

    private static View searchRow(final NSMenuService nSMenuService, final LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(nSMenuService);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        final EditText editText = new EditText(nSMenuService);
        editText.setHint("search name / model (franklin, a_c_chop...)");
        editText.setHintTextColor(Glass.TEXT_3);
        editText.setTextColor(-1);
        editText.setTextSize(10.0f);
        editText.setSingleLine(true);
        editText.setImeOptions(2);
        editText.setPadding(dp(nSMenuService, 6.0f), dp(nSMenuService, 5.0f), dp(nSMenuService, 6.0f), dp(nSMenuService, 5.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(1375731712);
        gradientDrawable.setCornerRadius(dp(nSMenuService, 5.0f));
        gradientDrawable.setStroke(dp(nSMenuService, 1.0f), 872415231);
        NSRedStyle.input(editText);
        if (!query.isEmpty()) {
            editText.setText(query);
            editText.setSelection(query.length());
        }
        editText.setOnTouchListener(new View.OnTouchListener() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda12
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return SkinPage.lambda$searchRow$6(NSMenuService.this, editText, view, motionEvent);
            }
        });
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda13
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return SkinPage.lambda$searchRow$7(NSMenuService.this, editText, textView, i, keyEvent);
            }
        });
        editText.addTextChangedListener(new TextWatcher() { // from class: com.openiv.gtavloader.SkinPage.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                String unused = SkinPage.query = editable.toString().trim().toLowerCase();
                SkinPage.renderList(nSMenuService, linearLayout);
            }
        });
        linearLayout2.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = chip(nSMenuService, "APPLY", ACCENT, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                SkinPage.applyTyped(NSMenuService.this, editText);
            }
        });
        chip.setTextSize(9.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(nSMenuService, 3.0f);
        linearLayout2.addView(chip, layoutParams);
        return linearLayout2;
    }

    static /* synthetic */ boolean lambda$searchRow$6(NSMenuService nSMenuService, EditText editText, View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() != 1) {
            return false;
        }
        invoke(nSMenuService, "enableInputFocus", EditText.class, editText);
        return false;
    }

    static /* synthetic */ boolean lambda$searchRow$7(NSMenuService nSMenuService, EditText editText, TextView textView, int i, KeyEvent keyEvent) {
        applyTyped(nSMenuService, editText);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void applyTyped(NSMenuService nSMenuService, EditText editText) {
        String lowerCase = editText.getText().toString().trim().toLowerCase();
        if (lowerCase.isEmpty()) {
            return;
        }
        invoke(nSMenuService, "disableInputFocus", View.class, editText);
        applyQuery(nSMenuService, lowerCase);
    }

    static void applyQuery(NSMenuService nSMenuService, String str) {
        String findExact = findExact(str);
        if (findExact != null) {
            apply(nSMenuService, model(findExact), title(findExact));
        } else {
            if (str.matches("[a-z0-9_]+|0x[0-9a-f]{1,8}")) {
                apply(nSMenuService, str, str);
                return;
            }
            log(nSMenuService, "skin not found: " + str);
        }
    }

    private static View categoryGrid(final NSMenuService nSMenuService, final LinearLayout linearLayout) {
        final int i = category;
        if (i >= 0 && query.isEmpty()) {
            LinearLayout linearLayout2 = new LinearLayout(nSMenuService);
            linearLayout2.setOrientation(1);
            TextView chip = chip(nSMenuService, "← ALL CATEGORIES", ACCENT, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    SkinPage.lambda$categoryGrid$9(i, linearLayout, nSMenuService);
                }
            });
            chip.setTextSize(9.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = dp(nSMenuService, 3.0f);
            linearLayout2.addView(chip, layoutParams);
            return linearLayout2;
        }
        LinearLayout linearLayout3 = new LinearLayout(nSMenuService);
        linearLayout3.setOrientation(1);
        LinearLayout linearLayout4 = null;
        final int i2 = 0;
        while (i2 < SkinData.CATEGORIES.length) {
            if (i2 % 2 == 0) {
                linearLayout4 = new LinearLayout(nSMenuService);
                linearLayout4.setOrientation(0);
                linearLayout3.addView(linearLayout4);
            }
            String[] strArr = SkinData.CATEGORIES[i2];
            TextView chip2 = chip(nSMenuService, strArr[0] + "  " + (strArr.length - 1), category == i2 && query.isEmpty() ? ACCENT : -1, new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    SkinPage.lambda$categoryGrid$9(i2, linearLayout, nSMenuService);
                }
            });
            chip2.setTextSize(9.0f);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams2.rightMargin = dp(nSMenuService, 3.0f);
            layoutParams2.bottomMargin = dp(nSMenuService, 3.0f);
            linearLayout4.addView(chip2, layoutParams2);
            i2++;
        }
        if (SkinData.CATEGORIES.length % 2 == 1 && linearLayout4 != null) {
            linearLayout4.addView(new View(nSMenuService), new LinearLayout.LayoutParams(0, 1, 1.0f));
        }
        return linearLayout3;
    }

    static /* synthetic */ void lambda$categoryGrid$9(int i, LinearLayout linearLayout, NSMenuService nSMenuService) {
        if (category == i) {
            i = -1;
        }
        category = i;
        query = "";
        linearLayout.removeAllViews();
        render(nSMenuService, linearLayout);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void renderList(NSMenuService nSMenuService, LinearLayout linearLayout) {
        StringBuilder sb;
        String str;
        String sb2;
        linearLayout.removeAllViews();
        if (!query.isEmpty()) {
            int i = 0;
            int i2 = 0;
            for (String[] strArr : SkinData.CATEGORIES) {
                for (int i3 = 1; i3 < strArr.length; i3++) {
                    if (strArr[i3].toLowerCase().contains(query)) {
                        i++;
                        if (i2 < MAX_RESULTS) {
                            linearLayout.addView(item(nSMenuService, strArr[i3], strArr[0]));
                            i2++;
                        }
                    }
                }
            }
            if (i == 0) {
                sb2 = "No results. Tap APPLY to use the model name directly.";
            } else {
                if (i > i2) {
                    sb = new StringBuilder("Showing ");
                    sb.append(i2);
                    sb.append(" of ");
                    sb.append(i);
                    str = " results, refine your search.";
                } else {
                    sb = new StringBuilder();
                    sb.append(i);
                    str = " results";
                }
                sb.append(str);
                sb2 = sb.toString();
            }
            linearLayout.addView(section(nSMenuService, sb2), 0);
            return;
        }
        if (category < 0) {
            linearLayout.addView(section(nSMenuService, "Pick a category above or type a name to search."));
            return;
        }
        String[] strArr2 = SkinData.CATEGORIES[category];
        linearLayout.addView(section(nSMenuService, strArr2[0] + " • " + (strArr2.length - 1) + " SKINS"));
        chipGrid(nSMenuService, linearLayout, strArr2);
    }

    private static View item(final NSMenuService nSMenuService, final String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(nSMenuService);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(nSMenuService, 6.0f), dp(nSMenuService, 5.0f), dp(nSMenuService, 5.0f), dp(nSMenuService, 5.0f));
        Glass.surface(nSMenuService, 6.0f, -1, 0.08f);
        NSRedStyle.input(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(nSMenuService);
        linearLayout2.setOrientation(1);
        TextView textView = new TextView(nSMenuService);
        textView.setText(baseName(str));
        textView.setTextColor(Glass.TEXT);
        textView.setTextSize(10.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setSingleLine(true);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(nSMenuService);
        String note = note(str);
        if (str2 == null) {
            str2 = note;
        } else if (!note.isEmpty()) {
            str2 = note + "  •  " + str2;
        }
        textView2.setText(str2);
        if (str2.isEmpty()) {
            textView2.setVisibility(8);
        }
        textView2.setTextColor(Glass.TEXT_3);
        textView2.setTextSize(8.0f);
        textView2.setSingleLine(true);
        linearLayout2.addView(textView2);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView3 = new TextView(nSMenuService);
        textView3.setText("APPLY");
        textView3.setTextColor(ACCENT);
        textView3.setTextSize(8.0f);
        textView3.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout.addView(textView3);
        linearLayout.setClickable(true);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SkinPage.lambda$item$10(NSMenuService.this, str, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(nSMenuService, 3.0f);
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    static /* synthetic */ void lambda$item$10(NSMenuService nSMenuService, String str, View view) {
        apply(nSMenuService, model(str), title(str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void setOutfit(NSMenuService nSMenuService, LinearLayout linearLayout, boolean z) {
        prefs(nSMenuService).edit().putBoolean(KEY_OUTFIT, z).apply();
        linearLayout.removeAllViews();
        render(nSMenuService, linearLayout);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void randomSkin(NSMenuService nSMenuService) {
        ArrayList arrayList = new ArrayList();
        for (String[] strArr : SkinData.CATEGORIES) {
            if (!"ANIMALS".equals(strArr[0])) {
                for (int i = 1; i < strArr.length; i++) {
                    arrayList.add(strArr[i]);
                }
            }
        }
        String str = (String) arrayList.get(RNG.nextInt(arrayList.size()));
        apply(nSMenuService, model(str), title(str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void apply(NSMenuService nSMenuService, String str, String str2) {
        int i = busyToken + 1;
        busyToken = i;
        StringBuilder sb = new StringBuilder("skin ");
        sb.append(str);
        sb.append(randomOutfit(nSMenuService) ? " rand" : " def");
        String sb2 = sb.toString();
        log(nSMenuService, "→ " + str2 + " (" + str + ")…");
        attempt(nSMenuService, sb2, str, str2, i, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void attempt(final NSMenuService nSMenuService, final String str, final String str2, final String str3, final int i, final int i2) {
        Bridge.send(str, new Bridge.Callback() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda7
            @Override // com.openiv.gtavloader.Bridge.Callback
            public final void onResult(String str4) {
                SkinPage.MAIN.post(new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda9
                    @Override // java.lang.Runnable
                    public final void run() {
                        SkinPage.lambda$attempt$12(r1, str4, r3, r4, r5, r6, r7);
                    }
                });
            }
        });
    }

    static /* synthetic */ void lambda$attempt$12(final int i, String str, final int i2, final NSMenuService nSMenuService, final String str2, final String str3, final String str4) {
        if (i != busyToken) {
            return;
        }
        if (str != null && str.startsWith("pending") && i2 < MAX_RETRY) {
            log(nSMenuService, "loading " + str2 + "… " + ((i2 * 100) / MAX_RETRY) + "%");
            MAIN.postDelayed(new Runnable() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    SkinPage.attempt(NSMenuService.this, str3, str4, str2, i, i2 + 1);
                }
            }, RETRY_MS);
            return;
        }
        if (str != null && str.startsWith("ok")) {
            log(nSMenuService, "skin: " + str2);
            remember(nSMenuService, str2 + ":" + str4);
            return;
        }
        if (str != null && str.startsWith("pending")) {
            log(nSMenuService, "err model took too long to load: " + str4);
        } else {
            if (str == null || str.isEmpty()) {
                str = "err no response";
            }
            log(nSMenuService, str);
        }
    }

    private static void remember(NSMenuService nSMenuService, String str) {
        List<String> recent = recent(nSMenuService);
        recent.remove(str);
        recent.add(0, str);
        while (recent.size() > 5) {
            recent.remove(recent.size() - 1);
        }
        prefs(nSMenuService).edit().putString(KEY_RECENT, String.join("\n", recent)).apply();
    }

    private static List<String> recent(NSMenuService nSMenuService) {
        ArrayList arrayList = new ArrayList();
        for (String str : prefs(nSMenuService).getString(KEY_RECENT, "").split("\n")) {
            if (str.indexOf(58) > 0) {
                arrayList.add(str);
            }
        }
        return arrayList;
    }

    private static boolean randomOutfit(NSMenuService nSMenuService) {
        return prefs(nSMenuService).getBoolean(KEY_OUTFIT, true);
    }

    private static SharedPreferences prefs(NSMenuService nSMenuService) {
        return nSMenuService.getSharedPreferences(PREF, 0);
    }

    private static String findExact(String str) {
        for (String[] strArr : SkinData.CATEGORIES) {
            for (int i = 1; i < strArr.length; i++) {
                if (model(strArr[i]).equals(str) || title(strArr[i]).equalsIgnoreCase(str)) {
                    return strArr[i];
                }
            }
        }
        return null;
    }

    private static int total() {
        int i = 0;
        for (int i2 = 0; i2 < SkinData.CATEGORIES.length; i2++) {
            i += r0[i2].length - 1;
        }
        return i;
    }

    static String title(String str) {
        return str.substring(0, str.lastIndexOf(58));
    }

    static String model(String str) {
        return str.substring(str.lastIndexOf(58) + 1);
    }

    private static void log(NSMenuService nSMenuService, String str) {
        try {
            Field declaredField = NSMenuService.class.getDeclaredField("log");
            declaredField.setAccessible(true);
            TextView textView = (TextView) declaredField.get(nSMenuService);
            if (textView != null) {
                textView.setText(str);
            }
        } catch (Throwable unused) {
        }
    }

    static void invoke(NSMenuService nSMenuService, String str, Class<?> cls, Object obj) {
        try {
            Method declaredMethod = NSMenuService.class.getDeclaredMethod(str, cls);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(nSMenuService, obj);
        } catch (Throwable unused) {
        }
    }

    static int dp(NSMenuService nSMenuService, float f) {
        return Glass.dp(nSMenuService, f);
    }

    static TextView section(NSMenuService nSMenuService, String str) {
        TextView textView = new TextView(nSMenuService);
        textView.setText(str);
        textView.setTextColor(Glass.TEXT_3);
        textView.setTextSize(8.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setPadding(0, dp(nSMenuService, 8.0f), 0, dp(nSMenuService, 2.0f));
        return textView;
    }

    private static LinearLayout row(NSMenuService nSMenuService, View... viewArr) {
        LinearLayout linearLayout = new LinearLayout(nSMenuService);
        linearLayout.setOrientation(0);
        for (View view : viewArr) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.rightMargin = dp(nSMenuService, 3.0f);
            linearLayout.addView(view, layoutParams);
        }
        return linearLayout;
    }

    static TextView chip(NSMenuService nSMenuService, String str, int i, final Runnable runnable) {
        TextView textView = new TextView(nSMenuService);
        textView.setText(str);
        textView.setTextColor(Glass.TEXT);
        textView.setTextSize(10.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setGravity(17);
        textView.setSingleLine(true);
        textView.setPadding(dp(nSMenuService, 5.0f), dp(nSMenuService, 5.0f), dp(nSMenuService, 5.0f), dp(nSMenuService, 5.0f));
        textView.setClickable(true);
        Glass.surface(nSMenuService, 10.0f, i, i == -1 ? 0.11f : 0.3f);
        NSRedStyle.chip(textView, i);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.openiv.gtavloader.SkinPage$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return textView;
    }
}
