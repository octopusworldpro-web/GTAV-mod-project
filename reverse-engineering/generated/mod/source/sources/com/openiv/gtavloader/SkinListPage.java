package com.openiv.gtavloader;

import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.openiv.gtavloader.SkinListStore;
import com.openiv.gtavloader.ui.Glass;
import com.openiv.gtavloader.ui.NSRedStyle;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes3.dex */
final class SkinListPage {
    private static final int ACCENT = -43445;
    private static final int DELETE = -298619;
    private static final String FILE_NAME = "custom_skins.txt";
    private final LinearLayout entries;
    private List<String> lines;
    private final EditText model;
    private final EditText name;
    private final LinearLayout page;
    private final NSMenuService service;
    private final TextView status;
    private final SkinListStore store;

    static void renderControls(final NSMenuService nSMenuService, final LinearLayout linearLayout) {
        String str;
        ArrayList arrayList = new ArrayList();
        SkinListStore openStore = openStore(nSMenuService);
        if (openStore == null) {
            str = "Game files folder is unavailable.";
        } else {
            try {
                Iterator<String> it = openStore.read().iterator();
                while (it.hasNext()) {
                    SkinListStore.Entry parse = SkinListStore.parse(it.next());
                    if (parse != null) {
                        arrayList.add(parse);
                    }
                }
                str = null;
            } catch (IOException | SecurityException e) {
                str = "Could not read custom_skins.txt.";
            }
        }
        linearLayout.addView(SkinPage.section(nSMenuService, "⭐ SAVED SKINS"));
        String str2 = "➕ MANAGE SKIN LIST";
        if (str == null) {
            str2 = String.valueOf("➕ MANAGE SKIN LIST") + " (" + arrayList.size() + ")";
        }
        TextView chip = SkinPage.chip(nSMenuService, str2, ACCENT, new Runnable() { // from class: com.openiv.gtavloader.SkinListPage$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                SkinListPage.lambda$0(NSMenuService.this, linearLayout);
            }
        });
        chip.setTextSize(10.0f);
        int dp = SkinPage.dp(nSMenuService, 8.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp;
        linearLayout.addView(chip, layoutParams);
        if (str != null) {
            linearLayout.addView(SkinPage.section(nSMenuService, str));
        } else if (arrayList.isEmpty()) {
            linearLayout.addView(SkinPage.section(nSMenuService, "No custom skins saved."));
        }
        for (int i = 0; i < arrayList.size(); i += 2) {
            LinearLayout horizontalRow = horizontalRow(nSMenuService);
            horizontalRow.setPadding(0, 0, 0, dp);
            SkinListStore.Entry entry = (SkinListStore.Entry) arrayList.get(i);
            horizontalRow.addView(applyButton(nSMenuService, linearLayout, entry, "👤 " + entry.name), new LinearLayout.LayoutParams(0, -2, 1.0f));
            int i2 = i + 1;
            if (i2 < arrayList.size()) {
                SkinListStore.Entry entry2 = (SkinListStore.Entry) arrayList.get(i2);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams2.leftMargin = dp;
                horizontalRow.addView(applyButton(nSMenuService, linearLayout, entry2, "👤 " + entry2.name), layoutParams2);
            }
            linearLayout.addView(horizontalRow, new LinearLayout.LayoutParams(-1, -2));
        }
    }

    static /* synthetic */ void lambda$0(NSMenuService nSMenuService, LinearLayout linearLayout) {
        new SkinListPage(nSMenuService, linearLayout);
    }

    private static SkinListStore openStore(NSMenuService nSMenuService) {
        File externalFilesDir = nSMenuService.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            return null;
        }
        return new SkinListStore(new File(externalFilesDir, "game/custom_skins.txt").toPath());
    }

    private SkinListPage(NSMenuService nSMenuService, LinearLayout linearLayout) {
        this.service = nSMenuService;
        this.page = linearLayout;
        this.store = openStore(nSMenuService);
        hideInput(nSMenuService, linearLayout);
        linearLayout.removeAllViews();
        linearLayout.addView(SkinPage.chip(nSMenuService, "← BACK TO MODS", ACCENT, new Runnable() { // from class: com.openiv.gtavloader.SkinListPage$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                SkinListPage.this.goBack();
            }
        }));
        linearLayout.addView(SkinPage.section(nSMenuService, "ADD CUSTOM SKIN"));
        EditText input = input("Name (optional)", 8193);
        this.name = input;
        EditText input2 = input("Model code (e.g. a_c_chop)", 524289);
        this.model = input2;
        input2.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.openiv.gtavloader.SkinListPage$$ExternalSyntheticLambda4
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return SkinListPage.this.m54lambda$2$comopenivgtavloaderSkinListPage(textView, i, keyEvent);
            }
        });
        linearLayout.addView(input, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout horizontalRow = horizontalRow(nSMenuService);
        horizontalRow.addView(input2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        addTrailing(horizontalRow, SkinPage.chip(nSMenuService, "ADD", ACCENT, new Runnable() { // from class: com.openiv.gtavloader.SkinListPage$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                SkinListPage.this.addEntry();
            }
        }));
        linearLayout.addView(horizontalRow);
        TextView textView = new TextView(nSMenuService);
        this.status = textView;
        textView.setTextColor(-298619);
        textView.setTextSize(10.0f);
        textView.setVisibility(8);
        linearLayout.addView(textView);
        LinearLayout linearLayout2 = new LinearLayout(nSMenuService);
        this.entries = linearLayout2;
        linearLayout2.setOrientation(1);
        linearLayout.addView(linearLayout2);
        reload();
        scrollToTop();
    }

    /* renamed from: lambda$2$com-openiv-gtavloader-SkinListPage, reason: not valid java name */
    /* synthetic */ boolean m54lambda$2$comopenivgtavloaderSkinListPage(TextView textView, int i, KeyEvent keyEvent) {
        if (i == 6) {
            addEntry();
            return true;
        }
        return false;
    }

    private EditText input(String str, int i) {
        final EditText editText = new EditText(this.service);
        editText.setInputType(i);
        editText.setSingleLine(true);
        editText.setImeOptions(6);
        editText.setHint(str);
        editText.setHintTextColor(Glass.TEXT_3);
        editText.setTextColor(-1);
        editText.setTextSize(10.0f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(1375731712);
        gradientDrawable.setCornerRadius(SkinPage.dp(this.service, 5.0f));
        gradientDrawable.setStroke(SkinPage.dp(this.service, 1.0f), 872415231);
        NSRedStyle.input(editText);
        int dp = SkinPage.dp(this.service, 6.0f);
        int dp2 = SkinPage.dp(this.service, 5.0f);
        editText.setPadding(dp, dp2, dp, dp2);
        editText.setOnTouchListener(new View.OnTouchListener() { // from class: com.openiv.gtavloader.SkinListPage$$ExternalSyntheticLambda0
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return SkinListPage.this.m55lambda$4$comopenivgtavloaderSkinListPage(editText, view, motionEvent);
            }
        });
        return editText;
    }

    /* renamed from: lambda$4$com-openiv-gtavloader-SkinListPage, reason: not valid java name */
    /* synthetic */ boolean m55lambda$4$comopenivgtavloaderSkinListPage(EditText editText, View view, MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0 && !editText.hasFocus()) {
            SkinPage.invoke(this.service, "enableInputFocus", EditText.class, editText);
            return false;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addEntry() {
        String normalizeModel = SkinListStore.normalizeModel(this.model.getText().toString());
        if (!SkinListStore.isModel(normalizeModel)) {
            showStatus("Enter a valid model code.");
            return;
        }
        String trim = this.name.getText().toString().trim();
        if (trim.startsWith("#") || trim.indexOf(58) >= 0 || trim.indexOf(10) >= 0 || trim.indexOf(13) >= 0 || trim.indexOf(9) >= 0) {
            showStatus("Use a name without # at the start, colons, or line breaks.");
            return;
        }
        if (this.lines == null) {
            return;
        }
        ArrayList arrayList = new ArrayList(this.lines);
        if (trim.isEmpty()) {
            trim = normalizeModel;
        }
        arrayList.add(0, String.valueOf(trim) + ":" + normalizeModel);
        if (save(arrayList)) {
            hideInput(this.service, this.page);
            this.name.setText("");
            this.model.setText("");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: removeEntry, reason: merged with bridge method [inline-methods] */
    public void m56lambda$5$comopenivgtavloaderSkinListPage(int i) {
        ArrayList arrayList = new ArrayList(this.lines);
        arrayList.remove(i);
        if (save(arrayList)) {
            hideInput(this.service, this.page);
        }
    }

    private void reload() {
        this.lines = null;
        SkinListStore skinListStore = this.store;
        if (skinListStore != null) {
            try {
                this.lines = skinListStore.read();
            } catch (IOException | SecurityException e) {
                showStatus("Could not read custom_skins.txt.");
            }
        } else {
            showStatus("Game files folder is unavailable.");
        }
        renderEntries();
    }

    private boolean save(List<String> list) {
        try {
            if (this.store.save(this.lines, list)) {
                this.lines = list;
                showStatus("");
                renderEntries();
                return true;
            }
            reload();
            if (this.lines != null) {
                showStatus("The file changed. Review the list and try again.");
                return false;
            }
            return false;
        } catch (IOException | SecurityException e) {
            showStatus("Could not save custom_skins.txt.");
            return false;
        }
    }

    private void renderEntries() {
        this.entries.removeAllViews();
        if (this.lines == null) {
            return;
        }
        this.entries.addView(SkinPage.section(this.service, "SAVED SKINS"));
        for (int i = 0; i < this.lines.size(); i++) {
            SkinListStore.Entry parse = SkinListStore.parse(this.lines.get(i));
            if (parse != null) {
                addEntryRow(i, parse);
            }
        }
        if (this.entries.getChildCount() == 1) {
            this.entries.addView(SkinPage.section(this.service, "No custom skins saved."));
        }
    }

    private void addEntryRow(final int i, SkinListStore.Entry entry) {
        LinearLayout horizontalRow = horizontalRow(this.service);
        int dp = SkinPage.dp(this.service, 2.0f);
        horizontalRow.setPadding(0, dp, 0, dp);
        String str = entry.name.equals(entry.model) ? entry.model : String.valueOf(entry.name) + " (" + entry.model + ")";
        TextView applyButton = applyButton(this.service, this.page, entry, str);
        applyButton.setGravity(8388627);
        horizontalRow.addView(applyButton, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = SkinPage.chip(this.service, "✕", -298619, new Runnable() { // from class: com.openiv.gtavloader.SkinListPage$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                SkinListPage.this.m56lambda$5$comopenivgtavloaderSkinListPage(i);
            }
        });
        chip.setContentDescription("Remove " + str);
        addTrailing(horizontalRow, chip);
        this.entries.addView(horizontalRow);
    }

    private static TextView applyButton(final NSMenuService nSMenuService, final LinearLayout linearLayout, final SkinListStore.Entry entry, String str) {
        TextView chip = SkinPage.chip(nSMenuService, str, -1, new Runnable() { // from class: com.openiv.gtavloader.SkinListPage$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                SkinListPage.lambda$6(NSMenuService.this, linearLayout, entry);
            }
        });
        chip.setTextSize(9.0f);
        chip.setEllipsize(TextUtils.TruncateAt.END);
        return chip;
    }

    static /* synthetic */ void lambda$6(NSMenuService nSMenuService, LinearLayout linearLayout, SkinListStore.Entry entry) {
        hideInput(nSMenuService, linearLayout);
        SkinPage.applyQuery(nSMenuService, entry.model);
    }

    private static LinearLayout horizontalRow(NSMenuService nSMenuService) {
        LinearLayout linearLayout = new LinearLayout(nSMenuService);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        return linearLayout;
    }

    private void addTrailing(LinearLayout linearLayout, TextView textView) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = SkinPage.dp(this.service, 4.0f);
        linearLayout.addView(textView, layoutParams);
    }

    private void showStatus(String str) {
        this.status.setText(str);
        this.status.setVisibility(str.isEmpty() ? 8 : 0);
    }

    private static void hideInput(NSMenuService nSMenuService, LinearLayout linearLayout) {
        View findFocus = linearLayout.findFocus();
        if (findFocus instanceof EditText) {
            SkinPage.invoke(nSMenuService, "disableInputFocus", View.class, findFocus);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void goBack() {
        hideInput(this.service, this.page);
        this.page.removeAllViews();
        SkinPage.render(this.service, this.page);
        scrollToTop();
    }

    private void scrollToTop() {
        for (ViewParent parent = this.page.getParent(); parent != null; parent = parent.getParent()) {
            if (parent instanceof ScrollView) {
                ((ScrollView) parent).scrollTo(0, 0);
                return;
            }
        }
    }
}
