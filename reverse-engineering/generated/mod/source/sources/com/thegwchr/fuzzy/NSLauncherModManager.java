package com.thegwchr.fuzzy;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.text.format.Formatter;
import android.view.View;
import android.view.ViewParent;
import android.view.Window;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import me.zhanghai.android.libarchive.Archive;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes6.dex */
public final class NSLauncherModManager {
    private static final int ACCENT = -1;
    private static final int MUTED = -4340536;
    private static final int PANEL = -15658735;
    private static final int ROW = -1610612736;
    private static final int WHITE = -1;
    private final Activity activity;
    private Button all;
    private Button apply;
    private boolean applying;
    private boolean busy;
    private Button cars;
    private boolean closed;
    private LinearLayout entries;
    private String exportText;
    private Button importZip;
    private EditText modelEditor;
    private Set nsApplied;
    private ColorStateList nsApplyNormalTint;
    private Button nsDateSort;
    private Uri nsImportUri;
    private Button nsNameSort;
    private Button nsSizeSort;
    private Map nsSizes;
    private TextView nsStats;
    private Button off;
    private LinearLayout root;
    private Button scan;
    private boolean scanned;
    private Button skins;
    private TextView status;
    private NSDlcStore store;
    private boolean txtPicking;
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final Handler main = new Handler(Looper.getMainLooper());
    private int nsSortMode = 0;
    private NSRecentDlc nsRecent = new NSRecentDlc();

    private void editModels(final boolean z) {
        try {
            Activity activity = this.activity;
            LinearLayout linearLayout = new LinearLayout(activity);
            linearLayout.setOrientation(1);
            linearLayout.setFocusableInTouchMode(true);
            nsPopupPadding(linearLayout, 10);
            nsPopupBackground(linearLayout, -15263459, -12499636, 12);
            LinearLayout linearLayout2 = new LinearLayout(activity);
            linearLayout2.setGravity(16);
            TextView label = label(z ? NSLauncherID.l("Custom Skins") : NSLauncherID.l("Custom Vehicles"), 17, -1);
            label.setSingleLine(true);
            linearLayout2.addView(label, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView label2 = label(NSLauncherID.l("Name:model_code"), 10, -4536621);
            label2.setSingleLine(true);
            linearLayout2.addView(label2);
            linearLayout.addView(linearLayout2);
            EditText editText = new EditText(activity);
            this.modelEditor = editText;
            editText.setInputType(Archive.FORMAT_SHAR_BASE);
            editText.setGravity(51);
            editText.setTypeface(Typeface.MONOSPACE);
            editText.setTextSize(14.0f);
            editText.setTextColor(-1);
            editText.setHintTextColor(-6971992);
            editText.setHint(NSLauncherID.l("Display Name:model_code"));
            nsPopupBackground(editText, -15724010, -12301483, 8);
            nsPopupPadding(editText, 10);
            editText.setVerticalScrollBarEnabled(true);
            editText.setText(NSModelLists.read(activity, z));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, nsPopupEditorHeight());
            layoutParams.topMargin = dp(6);
            linearLayout.addView(editText, layoutParams);
            LinearLayout linearLayout3 = new LinearLayout(activity);
            final Button nsPopupButton = nsPopupButton(linearLayout3, NSLauncherID.l("Auto Detect"), false);
            Button nsPopupButton2 = nsPopupButton(linearLayout3, NSLauncherID.l("Import TXT"), false);
            Button nsPopupButton3 = nsPopupButton(linearLayout3, NSLauncherID.l("Export TXT"), false);
            nsPopupAdd(linearLayout, linearLayout3, 5);
            LinearLayout linearLayout4 = new LinearLayout(activity);
            Button nsPopupButton4 = nsPopupButton(linearLayout4, NSLauncherID.l("Cancel"), false);
            Button nsPopupButton5 = nsPopupButton(linearLayout4, NSLauncherID.l("Save"), true);
            nsPopupAdd(linearLayout, linearLayout4, 5);
            ScrollView scrollView = new ScrollView(activity);
            scrollView.addView(linearLayout);
            final AlertDialog create = NSDialogStyle.builder(activity).setView(scrollView).create();
            create.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda17
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    NSLauncherModManager.this.m72lambda$editModels$5$comthegwchrfuzzyNSLauncherModManager(dialogInterface);
                }
            });
            nsPopupButton.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda18
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    NSLauncherModManager.this.m76lambda$editModels$9$comthegwchrfuzzyNSLauncherModManager(nsPopupButton, z, create, view);
                }
            });
            nsPopupButton2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    NSLauncherModManager.this.m69lambda$editModels$10$comthegwchrfuzzyNSLauncherModManager(view);
                }
            });
            nsPopupButton3.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda20
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    NSLauncherModManager.this.m70lambda$editModels$11$comthegwchrfuzzyNSLauncherModManager(z, view);
                }
            });
            nsPopupButton5.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda21
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    NSLauncherModManager.this.m71lambda$editModels$12$comthegwchrfuzzyNSLauncherModManager(z, create, view);
                }
            });
            nsPopupButton4.setOnClickListener(new NSPopupCancel(create));
            create.show();
            linearLayout.requestFocus();
            nsPopupWindow(create);
        } catch (Exception e) {
            this.status.setText(e.getMessage());
        }
    }

    private void nsBrandHeader(LinearLayout linearLayout, TextView textView) {
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setGravity(16);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView label = label("YT : NGASAL STUDIO", 11, -3355444);
        int dp = dp(6);
        label.setPadding(dp, 0, dp, 0);
        linearLayout2.addView(label, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2);
    }

    private void nsColorApply(int i) {
        Button button = this.apply;
        if (button != null) {
            button.setBackgroundTintList(ColorStateList.valueOf(i));
        }
    }

    private String nsFmtSize(long j) {
        return Formatter.formatShortFileSize(this.activity, j);
    }

    private void nsPopupAdd(LinearLayout linearLayout, View view, int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(i);
        linearLayout.addView(view, layoutParams);
    }

    private void nsPopupBackground(View view, int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(i3));
        gradientDrawable.setStroke(dp(1), i2);
        view.setBackground(gradientDrawable);
    }

    private Button nsPopupButton(LinearLayout linearLayout, String str, boolean z) {
        int i;
        int i2;
        Activity activity = this.activity;
        Button button = new Button(activity);
        button.setText(str);
        button.setAllCaps(false);
        button.setMinHeight(0);
        button.setMinimumHeight(0);
        button.setMinWidth(0);
        button.setMinimumWidth(0);
        button.setSingleLine(true);
        button.setTextSize(12.0f);
        button.setTypeface(GtaFrontend.font(activity));
        button.setTextColor(-1);
        button.setBackgroundTintList(null);
        if (z) {
            i = -14451899;
            i2 = -12868767;
        } else {
            i = -14078410;
            i2 = -12367017;
        }
        nsPopupBackground(button, i, i2, 8);
        int dp = dp(6);
        button.setPadding(dp, 0, dp, 0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(36), 1.0f);
        if (linearLayout.getChildCount() != 0) {
            layoutParams.leftMargin = dp;
        }
        linearLayout.addView(button, layoutParams);
        return button;
    }

    private int nsPopupEditorHeight() {
        return Math.min(Math.max(this.activity.getResources().getDisplayMetrics().heightPixels - dp(166), dp(64)), dp(240));
    }

    private void nsPopupPadding(View view, int i) {
        int dp = dp(i);
        view.setPadding(dp, dp, dp, dp);
    }

    private void nsPopupWindow(AlertDialog alertDialog) {
        Window window = alertDialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setSoftInputMode(18);
            window.setLayout(Math.min((int) (this.activity.getResources().getDisplayMetrics().widthPixels * 0.62f), dp(560)), -2);
        }
    }

    private void nsRefreshApplied() {
        this.nsApplied = this.store.nsAppliedKeys();
    }

    private void nsResetApply() {
        Button button = this.apply;
        if (button != null) {
            button.setBackgroundTintList(this.nsApplyNormalTint);
        }
    }

    private void nsSizeRow(LinearLayout linearLayout, String str) {
        long nsSize = this.store.nsSize(str);
        this.nsSizes.put(str, Long.valueOf(nsSize));
        TextView label = label(nsSize >= 0 ? nsFmtSize(nsSize) : "--", 13, -5592406);
        int dp = dp(6);
        label.setPadding(dp, 0, dp, 0);
        linearLayout.addView(label, new LinearLayout.LayoutParams(-2, -2));
    }

    private void nsSortBar(LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(0);
        Button action = action(linearLayout2, NSLauncherID.l("Name A-Z"), new NSDlcSortClick(this, 0), false);
        this.nsNameSort = action;
        action.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        Button action2 = action(linearLayout2, NSLauncherID.l("Newest"), new NSDlcSortClick(this, 1), false);
        this.nsDateSort = action2;
        action2.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        Button action3 = action(linearLayout2, NSLauncherID.l("Largest"), new NSDlcSortClick(this, 2), false);
        this.nsSizeSort = action3;
        action3.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2);
        nsSortMark();
    }

    private void nsSortMark() {
        Button button = this.nsNameSort;
        Button button2 = this.nsDateSort;
        Button button3 = this.nsSizeSort;
        button.setTextColor(-1);
        button2.setTextColor(-1);
        button3.setTextColor(-1);
        int i = this.nsSortMode;
        if (i == 0) {
            button.setTextColor(-7546484);
        } else if (i == 1) {
            button2.setTextColor(-7546484);
        } else {
            button3.setTextColor(-7546484);
        }
    }

    private Iterator nsSorted(Map map) {
        ArrayList arrayList = new ArrayList(map.entrySet());
        NSDlcStore nSDlcStore = this.store;
        int i = this.nsSortMode;
        Collections.sort(arrayList, new NSDlcComparator(nSDlcStore, i));
        if (i == 0) {
            this.nsRecent.prioritize(arrayList);
        }
        return arrayList.iterator();
    }

    private void nsStatsView(LinearLayout linearLayout) {
        TextView label = label(NSLauncherID.l("Scanning DLC sizes..."), 13, -5592406);
        this.nsStats = label;
        int dp = dp(4);
        label.setPadding(0, dp, 0, dp);
        linearLayout.addView(label);
    }

    private void nsUpdateStats() {
        Map map = this.nsSizes;
        if (map == null || this.nsStats == null) {
            return;
        }
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        long j = 0;
        long j2 = 0;
        long j3 = 0;
        for (Map.Entry entry : map.entrySet()) {
            long longValue = ((Long) entry.getValue()).longValue();
            if (Long.signum(longValue) >= 0) {
                i++;
                j += longValue;
                String str = (String) entry.getKey();
                if (this.store.isEnabled(str)) {
                    i2++;
                    j2 += longValue;
                }
                Set set = this.nsApplied;
                if (set != null && set.contains(str)) {
                    i3++;
                    j3 += longValue;
                }
            }
        }
        this.nsStats.setText(NSLauncherID.l("Mods: ") + i + " / " + nsFmtSize(j) + NSLauncherID.l(" | Active: ") + i3 + " / " + nsFmtSize(j3) + NSLauncherID.l("  |  Selected: ") + i2 + " / " + nsFmtSize(j2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickZip() {
        nsPickZip();
    }

    /* renamed from: lambda$importFile$16$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m78lambda$importFile$16$comthegwchrfuzzyNSLauncherModManager(Exception exc) {
        Uri uri;
        NSHistory.refresh(this.activity);
        if (this.closed || this.activity.isFinishing()) {
            return;
        }
        if (!"NS_DLC_CONFLICT".equals(exc.getMessage()) || (uri = this.nsImportUri) == null) {
            fail(NSLauncherID.l("Import"), exc);
            return;
        }
        this.applying = false;
        lock(false);
        this.status.setText(NSLauncherID.l("DLC already installed"));
        nsConflictDialog(uri);
    }

    public void nsSort(int i) {
        if (this.busy) {
            return;
        }
        this.nsSortMode = i;
        nsSortMark();
        Button button = this.apply;
        ColorStateList backgroundTintList = button.getBackgroundTintList();
        render();
        button.setBackgroundTintList(backgroundTintList);
    }

    private NSLauncherModManager(Activity activity) {
        this.activity = activity;
    }

    public static NSLauncherModManager open(Activity activity, LinearLayout linearLayout, int i) {
        NSLauncherModManager nSLauncherModManager = new NSLauncherModManager(activity);
        nSLauncherModManager.show(linearLayout, i);
        return nSLauncherModManager;
    }

    public boolean canLeave() {
        return (this.applying || this.busy) ? false : true;
    }

    public void close() {
        this.closed = true;
        this.io.shutdown();
        if (this.root.getParent() instanceof LinearLayout) {
            ((LinearLayout) this.root.getParent()).removeView(this.root);
        }
    }

    static NSDlcStore openStore(Context context) throws Exception {
        InputStream open = context.getAssets().open("savedata/ns_dlclist.xml");
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
            while (true) {
                int read = open.read(bArr);
                if (read == -1) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
            NSDlcStore nSDlcStore = new NSDlcStore(GameFolders.game(context).toPath(), GameFolders.user(context).toPath(), byteArrayOutputStream.toByteArray());
            if (open != null) {
                open.close();
            }
            return nSDlcStore;
        } catch (Throwable th) {
            if (open != null) {
                try {
                    open.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private int dp(int i) {
        return Math.round(i * this.activity.getResources().getDisplayMetrics().density);
    }

    private TextView label(String str, int i, int i2) {
        TextView textView = new TextView(this.activity);
        textView.setTypeface(GtaFrontend.font(this.activity));
        textView.setTextColor(i2);
        textView.setTextSize(i * GtaFrontend.uiScale(this.activity));
        textView.setIncludeFontPadding(false);
        textView.setText(str);
        return textView;
    }

    private Button action(LinearLayout linearLayout, String str, final Runnable runnable, boolean z) {
        Button button = new Button(this.activity);
        button.setTypeface(GtaFrontend.font(this.activity));
        button.setTextSize(GtaFrontend.uiScale(this.activity) * 14.0f);
        button.setAllCaps(false);
        button.setIncludeFontPadding(false);
        button.setText(str);
        button.setTextColor(z ? -15526377 : -1);
        button.setGravity(19);
        button.setPadding(dp(12), 0, dp(8), 0);
        button.setMinimumHeight(0);
        button.setMinHeight(0);
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, new ColorDrawable(-8947849));
        stateListDrawable.addState(new int[]{R.attr.state_focused}, new ColorDrawable(-8947849));
        stateListDrawable.addState(new int[0], new ColorDrawable(z ? -1 : ROW));
        button.setBackground(stateListDrawable);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(Math.round(GtaFrontend.uiScale(this.activity) * 36.0f)));
        layoutParams.bottomMargin = dp(2);
        linearLayout.addView(button, layoutParams);
        return button;
    }

    private void show(LinearLayout linearLayout, int i) {
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        this.root = linearLayout2;
        linearLayout2.setOrientation(0);
        this.root.setBackgroundColor(PANEL);
        this.root.setPadding(dp(6), dp(4), dp(6), dp(4));
        ScrollView scrollView = new ScrollView(this.activity);
        LinearLayout linearLayout3 = new LinearLayout(this.activity);
        linearLayout3.setOrientation(1);
        this.importZip = action(linearLayout3, NSLauncherID.l("Import Mod"), new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.pickZip();
            }
        }, false);
        this.scan = action(linearLayout3, NSLauncherID.l("Scan Mods"), new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.scan();
            }
        }, false);
        this.all = action(linearLayout3, NSLauncherID.l("Select All"), new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m87lambda$show$1$comthegwchrfuzzyNSLauncherModManager();
            }
        }, false);
        this.off = action(linearLayout3, NSLauncherID.l("Deselect All"), new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m88lambda$show$2$comthegwchrfuzzyNSLauncherModManager();
            }
        }, false);
        Button action = action(linearLayout3, NSLauncherID.l("Apply"), new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.apply();
            }
        }, true);
        this.apply = action;
        this.nsApplyNormalTint = action.getBackgroundTintList();
        this.cars = action(linearLayout3, NSLauncherID.l("Custom Vehicles"), new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m89lambda$show$3$comthegwchrfuzzyNSLauncherModManager();
            }
        }, false);
        this.skins = action(linearLayout3, NSLauncherID.l("Custom Skins"), new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m90lambda$show$4$comthegwchrfuzzyNSLauncherModManager();
            }
        }, false);
        NSRecovery.attach(this.activity, linearLayout3);
        scrollView.addView(linearLayout3);
        this.root.addView(scrollView, new LinearLayout.LayoutParams(0, -1, 1.0f));
        LinearLayout linearLayout4 = new LinearLayout(this.activity);
        linearLayout4.setPadding(dp(8), 0, 0, 0);
        linearLayout4.setOrientation(1);
        nsBrandHeader(linearLayout4, GtaFrontend.sectionHeader(this.activity, NSLauncherID.l("MOD MANAGER")));
        TextView label = label("", 13, MUTED);
        this.status = label;
        label.setPadding(0, dp(2), 0, dp(6));
        linearLayout4.addView(this.status);
        nsStatsView(linearLayout4);
        nsSortBar(linearLayout4);
        ScrollView scrollView2 = new ScrollView(this.activity);
        LinearLayout linearLayout5 = new LinearLayout(this.activity);
        this.entries = linearLayout5;
        linearLayout5.setOrientation(1);
        scrollView2.addView(this.entries);
        linearLayout4.addView(scrollView2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.root.addView(linearLayout4, new LinearLayout.LayoutParams(0, -1, 4.0f));
        linearLayout.addView(this.root, i, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        scan();
    }

    /* renamed from: lambda$show$1$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m87lambda$show$1$comthegwchrfuzzyNSLauncherModManager() {
        this.store.registerAll();
        render();
    }

    /* renamed from: lambda$show$2$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m88lambda$show$2$comthegwchrfuzzyNSLauncherModManager() {
        this.store.disableAll();
        render();
    }

    /* renamed from: lambda$show$3$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m89lambda$show$3$comthegwchrfuzzyNSLauncherModManager() {
        editModels(false);
    }

    /* renamed from: lambda$show$4$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m90lambda$show$4$comthegwchrfuzzyNSLauncherModManager() {
        editModels(true);
    }

    private void lock(boolean z) {
        this.busy = z;
        this.scan.setEnabled(!z);
        this.importZip.setEnabled(!this.busy);
        this.cars.setEnabled(!this.busy);
        this.skins.setEnabled(!this.busy);
        this.all.setEnabled(!this.busy && this.scanned);
        this.off.setEnabled(!this.busy && this.scanned);
        this.apply.setEnabled(!this.busy && this.scanned);
        for (int i = 0; i < this.entries.getChildCount(); i++) {
            LinearLayout linearLayout = (LinearLayout) this.entries.getChildAt(i);
            CheckBox checkBox = (CheckBox) linearLayout.getChildAt(0);
            linearLayout.getChildAt(1).setEnabled(!this.busy && this.scanned);
            checkBox.setEnabled(!this.busy && this.scanned && (this.store.isInstalled((String) checkBox.getTag()) || checkBox.isChecked()));
        }
        Button[] buttonArr = {this.importZip, this.scan, this.all, this.off, this.apply, this.cars, this.skins};
        for (int i2 = 0; i2 < 7; i2++) {
            Button button = buttonArr[i2];
            button.setAlpha(button.isEnabled() ? 1.0f : 0.45f);
        }
    }

    /* renamed from: lambda$editModels$5$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m72lambda$editModels$5$comthegwchrfuzzyNSLauncherModManager(DialogInterface dialogInterface) {
        this.modelEditor = null;
        this.txtPicking = false;
    }

    /* renamed from: lambda$editModels$9$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m76lambda$editModels$9$comthegwchrfuzzyNSLauncherModManager(final Button button, final boolean z, final AlertDialog alertDialog, View view) {
        button.setEnabled(false);
        this.io.execute(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m75lambda$editModels$8$comthegwchrfuzzyNSLauncherModManager(z, alertDialog, button);
            }
        });
    }

    /* renamed from: lambda$editModels$8$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m75lambda$editModels$8$comthegwchrfuzzyNSLauncherModManager(boolean z, final AlertDialog alertDialog, final Button button) {
        try {
            final String detect = NSModelLists.detect(this.activity, z);
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m73lambda$editModels$6$comthegwchrfuzzyNSLauncherModManager(alertDialog, detect, button);
                }
            });
        } catch (Exception e) {
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m74lambda$editModels$7$comthegwchrfuzzyNSLauncherModManager(button, e);
                }
            });
        }
    }

    /* renamed from: lambda$editModels$6$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m73lambda$editModels$6$comthegwchrfuzzyNSLauncherModManager(AlertDialog alertDialog, String str, Button button) {
        if (this.modelEditor != null && alertDialog.isShowing()) {
            EditText editText = this.modelEditor;
            editText.getText().toString();
            editText.setText(str);
            NSBanner.show(this.activity, str.isEmpty() ? NSLauncherID.l("No models found in applied DLCs. Save to clear list.") : NSLauncherID.l("Applied DLC models detected. Save to confirm."), 0);
        }
        button.setEnabled(true);
    }

    /* renamed from: lambda$editModels$7$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m74lambda$editModels$7$comthegwchrfuzzyNSLauncherModManager(Button button, Exception exc) {
        button.setEnabled(true);
        NSBanner.show(this.activity, exc.getMessage(), 1);
    }

    /* renamed from: lambda$editModels$10$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m69lambda$editModels$10$comthegwchrfuzzyNSLauncherModManager(View view) {
        this.txtPicking = true;
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.setType("*/*");
        intent.addCategory("android.intent.category.OPENABLE");
        try {
            this.activity.startActivityForResult(intent, 28741);
        } catch (Exception e) {
            this.txtPicking = false;
        }
    }

    /* renamed from: lambda$editModels$11$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m70lambda$editModels$11$comthegwchrfuzzyNSLauncherModManager(boolean z, View view) {
        this.exportText = this.modelEditor.getText().toString();
        Intent intent = new Intent("android.intent.action.CREATE_DOCUMENT");
        intent.setType("text/plain");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.putExtra("android.intent.extra.TITLE", z ? "custom_skins.txt" : "custom_vehicles.txt");
        try {
            this.activity.startActivityForResult(intent, 28741);
        } catch (Exception e) {
            this.exportText = null;
            NSBanner.show(this.activity, e.getMessage(), 1);
        }
    }

    /* renamed from: lambda$editModels$12$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m71lambda$editModels$12$comthegwchrfuzzyNSLauncherModManager(boolean z, AlertDialog alertDialog, View view) {
        try {
            NSModelLists.save(this.activity, z, this.modelEditor.getText().toString());
            alertDialog.dismiss();
            this.status.setText(NSLauncherID.l("Custom list saved."));
        } catch (Exception e) {
            NSBanner.show(this.activity, e.getMessage(), 1);
        }
    }

    public void nsPickZip() {
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.setType("*/*");
        intent.addCategory("android.intent.category.OPENABLE");
        try {
            this.activity.startActivityForResult(intent, 28741);
        } catch (Exception e) {
            this.status.setText(e.getMessage());
        }
    }

    public void receiveZip(int i, Intent intent) {
        String str = this.exportText;
        if (str != null) {
            this.exportText = null;
            if (i == -1 && intent != null && intent.getData() != null) {
                try {
                    OutputStream openOutputStream = this.activity.getContentResolver().openOutputStream(intent.getData(), "wt");
                    try {
                        if (openOutputStream == null) {
                            throw new IOException(NSLauncherID.l("Cannot create TXT"));
                        }
                        openOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
                        NSBanner.show(this.activity, NSLauncherID.l("TXT exported"), 0);
                        if (openOutputStream != null) {
                            openOutputStream.close();
                            return;
                        }
                        return;
                    } finally {
                    }
                } catch (Exception e) {
                    NSBanner.show(this.activity, e.getMessage(), 1);
                    return;
                }
            }
            return;
        }
        if (this.txtPicking) {
            this.txtPicking = false;
            if (i == -1 && intent != null && this.modelEditor != null) {
                try {
                    InputStream openInputStream = this.activity.getContentResolver().openInputStream(intent.getData());
                    try {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
                        while (true) {
                            int read = openInputStream.read(bArr);
                            if (read == -1) {
                                EditText editText = this.modelEditor;
                                editText.setText(NSModelLists.merge(editText.getText().toString(), byteArrayOutputStream.toString("UTF-8")));
                                if (openInputStream != null) {
                                    openInputStream.close();
                                    return;
                                }
                                return;
                            }
                            if (byteArrayOutputStream.size() + read > 2097152) {
                                throw new IOException(NSLauncherID.l("TXT too large"));
                            }
                            byteArrayOutputStream.write(bArr, 0, read);
                        }
                    } finally {
                    }
                } catch (Exception e2) {
                    NSBanner.show(this.activity, e2.getMessage(), 1);
                }
            }
        } else {
            if (this.closed || i != -1 || intent == null || intent.getData() == null) {
                return;
            }
            importFile(intent.getData(), 0);
        }
    }

    private void nsConflictDialog(final Uri uri) {
        NSDialogStyle.show(NSDialogStyle.builder(this.activity).setTitle(NSLauncherID.l("DLC already installed")).setMessage(NSLauncherID.l("Replace matching DLC files?")).setPositiveButton(NSLauncherID.l("Replace"), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda22
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                NSLauncherModManager.this.m80lambda$receiveZip$13$comthegwchrfuzzyNSLauncherModManager(uri, dialogInterface, i);
            }
        }).setNegativeButton(NSLauncherID.l("Skip"), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda23
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                NSLauncherModManager.this.m81lambda$receiveZip$14$comthegwchrfuzzyNSLauncherModManager(uri, dialogInterface, i);
            }
        }).setNeutralButton(NSLauncherID.l("Cancel"), (DialogInterface.OnClickListener) null));
    }

    /* renamed from: lambda$receiveZip$13$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m80lambda$receiveZip$13$comthegwchrfuzzyNSLauncherModManager(Uri uri, DialogInterface dialogInterface, int i) {
        importFile(uri, 1);
    }

    /* renamed from: lambda$receiveZip$14$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m81lambda$receiveZip$14$comthegwchrfuzzyNSLauncherModManager(Uri uri, DialogInterface dialogInterface, int i) {
        importFile(uri, 2);
    }

    private void importFile(final Uri uri, final int i) {
        if (this.busy || this.closed) {
            return;
        }
        this.nsImportUri = uri;
        this.applying = true;
        lock(true);
        this.status.setText(NSLauncherID.l("Importing ZIP / RPF…"));
        this.io.execute(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m79lambda$importFile$17$comthegwchrfuzzyNSLauncherModManager(uri, i);
            }
        });
    }

    /* renamed from: lambda$importFile$17$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m79lambda$importFile$17$comthegwchrfuzzyNSLauncherModManager(Uri uri, int i) {
        this.nsRecent.begin();
        NSHistory.begin();
        try {
            InputStream openInputStream = this.activity.getContentResolver().openInputStream(uri);
            try {
                if (openInputStream == null) {
                    throw new IOException(NSLauncherID.l("Cannot open ZIP"));
                }
                final String install = NSArchiveImport.install(openInputStream, GameFolders.game(this.activity).toPath().resolve("mods/update/android/dlcpacks"), i, openStore(this.activity).protectedNames());
                Activity activity = this.activity;
                NSRecentDlc.end();
                NSHistory.finish(activity, install);
                this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda11
                    @Override // java.lang.Runnable
                    public final void run() {
                        NSLauncherModManager.this.m77lambda$importFile$15$comthegwchrfuzzyNSLauncherModManager(install);
                    }
                });
                if (openInputStream != null) {
                    openInputStream.close();
                }
            } finally {
            }
        } catch (Exception e) {
            Activity activity2 = this.activity;
            NSRecentDlc.end();
            NSHistory.failure(activity2, e);
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m78lambda$importFile$16$comthegwchrfuzzyNSLauncherModManager(e);
                }
            });
        }
    }

    /* renamed from: lambda$importFile$15$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m77lambda$importFile$15$comthegwchrfuzzyNSLauncherModManager(String str) {
        LinearLayout linearLayout;
        NSHistory.refresh(this.activity);
        if (this.closed) {
            return;
        }
        this.applying = false;
        lock(false);
        NSBanner.show(this.activity, str, 1);
        if (this.nsSortMode == 0 && (linearLayout = this.entries) != null) {
            ViewParent parent = linearLayout.getParent();
            if (parent instanceof ScrollView) {
                ((ScrollView) parent).scrollTo(0, 0);
            }
        }
        scan();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scan() {
        if (this.busy) {
            return;
        }
        this.scanned = false;
        lock(true);
        this.status.setText(NSLauncherID.l("Scanning the active game data location…"));
        this.io.execute(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m86lambda$scan$20$comthegwchrfuzzyNSLauncherModManager();
            }
        });
    }

    /* renamed from: lambda$scan$20$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m86lambda$scan$20$comthegwchrfuzzyNSLauncherModManager() {
        try {
            final NSDlcStore nSDlcStore = this.store;
            if (nSDlcStore == null) {
                nSDlcStore = openStore(this.activity);
            }
            nSDlcStore.scan();
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m84lambda$scan$18$comthegwchrfuzzyNSLauncherModManager(nSDlcStore);
                }
            });
        } catch (Exception e) {
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m85lambda$scan$19$comthegwchrfuzzyNSLauncherModManager(e);
                }
            });
        }
    }

    /* renamed from: lambda$scan$18$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m84lambda$scan$18$comthegwchrfuzzyNSLauncherModManager(NSDlcStore nSDlcStore) {
        if (this.closed || this.activity.isFinishing()) {
            return;
        }
        this.store = nSDlcStore;
        this.scanned = true;
        this.status.setText(nSDlcStore.choices().isEmpty() ? NSLauncherID.l("No mods installed") : NSLauncherID.l("Select the mods to load in Sandbox, then tap Apply."));
        render();
        lock(false);
    }

    /* renamed from: lambda$scan$19$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m85lambda$scan$19$comthegwchrfuzzyNSLauncherModManager(Exception exc) {
        fail(NSLauncherID.l("Scan"), exc);
    }

    private void render() {
        nsResetApply();
        this.nsSizes = new LinkedHashMap();
        nsRefreshApplied();
        this.entries.removeAllViews();
        Iterator nsSorted = nsSorted(this.store.choices());
        while (nsSorted.hasNext()) {
            final Map.Entry entry = (Map.Entry) nsSorted.next();
            final String str = (String) entry.getKey();
            final CheckBox checkBox = new CheckBox(this.activity);
            checkBox.setTextColor(-1);
            checkBox.setTypeface(GtaFrontend.font(this.activity));
            checkBox.setBackgroundColor(ROW);
            checkBox.setTextSize(GtaFrontend.uiScale(this.activity) * 14.0f);
            checkBox.setIncludeFontPadding(false);
            checkBox.setMinHeight(0);
            checkBox.setMinimumHeight(0);
            boolean z = true;
            checkBox.setSingleLine(true);
            checkBox.setEllipsize(TextUtils.TruncateAt.END);
            checkBox.setTag(str);
            checkBox.setText(NSNewHighlight.color(this.nsRecent.label(str, ((String) entry.getValue()) + (this.store.isInstalled(str) ? "" : NSLauncherID.l(" (file missing)")), this.nsSortMode)));
            checkBox.setChecked(this.store.isEnabled(str));
            if (this.busy || (!this.store.isInstalled(str) && !checkBox.isChecked())) {
                z = false;
            }
            checkBox.setEnabled(z);
            checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda3
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                    NSLauncherModManager.this.m82lambda$render$21$comthegwchrfuzzyNSLauncherModManager(str, checkBox, compoundButton, z2);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = dp(2);
            LinearLayout linearLayout = new LinearLayout(this.activity);
            linearLayout.setGravity(16);
            linearLayout.setBackgroundColor(ROW);
            linearLayout.addView(checkBox, new LinearLayout.LayoutParams(0, dp(Math.round(GtaFrontend.uiScale(this.activity) * 36.0f)), 1.0f));
            nsSizeRow(linearLayout, str);
            Button button = new Button(this.activity);
            button.setText(NSLauncherID.l("Delete"));
            button.setTypeface(GtaFrontend.font(this.activity));
            button.setTextSize(GtaFrontend.uiScale(this.activity) * 14.0f);
            button.setAllCaps(false);
            button.setIncludeFontPadding(false);
            button.setMinimumHeight(0);
            button.setMinHeight(0);
            button.setMinimumWidth(0);
            button.setMinWidth(0);
            button.setPadding(dp(10), 0, dp(10), 0);
            button.setBackgroundColor(0);
            button.setTextColor(-34953);
            button.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    NSLauncherModManager.this.m83lambda$render$22$comthegwchrfuzzyNSLauncherModManager(str, entry, view);
                }
            });
            linearLayout.addView(button, new LinearLayout.LayoutParams(-2, dp(Math.round(GtaFrontend.uiScale(this.activity) * 36.0f))));
            this.entries.addView(linearLayout, layoutParams);
        }
        nsUpdateStats();
    }

    /* renamed from: lambda$render$21$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m82lambda$render$21$comthegwchrfuzzyNSLauncherModManager(String str, CheckBox checkBox, CompoundButton compoundButton, boolean z) {
        nsResetApply();
        this.store.setEnabled(str, z);
        nsUpdateStats();
        if (this.store.isInstalled(str) || z) {
            return;
        }
        checkBox.setEnabled(false);
    }

    /* renamed from: lambda$render$22$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m83lambda$render$22$comthegwchrfuzzyNSLauncherModManager(String str, Map.Entry entry, View view) {
        confirmDelete(str, (String) entry.getValue());
    }

    private void confirmDelete(final String str, final String str2) {
        if (this.busy || !this.scanned) {
            return;
        }
        NSDialogStyle.show(NSDialogStyle.builder(this.activity).setTitle(NSLauncherID.l("Delete ") + str2 + "?").setMessage(NSLauncherID.l("Remove this DLC and its Sandbox registration?")).setNegativeButton(NSLauncherID.l("Cancel"), (DialogInterface.OnClickListener) null).setPositiveButton(NSLauncherID.l("Delete"), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda32
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                NSLauncherModManager.this.m68lambda$confirmDelete$26$comthegwchrfuzzyNSLauncherModManager(str2, str, dialogInterface, i);
            }
        }));
    }

    /* renamed from: lambda$confirmDelete$26$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m68lambda$confirmDelete$26$comthegwchrfuzzyNSLauncherModManager(final String str, final String str2, DialogInterface dialogInterface, int i) {
        this.applying = true;
        lock(true);
        this.status.setText(NSLauncherID.l("Deleting ") + str + "…");
        this.io.execute(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m67lambda$confirmDelete$25$comthegwchrfuzzyNSLauncherModManager(str2, str);
            }
        });
    }

    /* renamed from: lambda$confirmDelete$25$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m67lambda$confirmDelete$25$comthegwchrfuzzyNSLauncherModManager(String str, final String str2) {
        try {
            this.store.delete(str);
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m65lambda$confirmDelete$23$comthegwchrfuzzyNSLauncherModManager(str2);
                }
            });
        } catch (Exception e) {
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m66lambda$confirmDelete$24$comthegwchrfuzzyNSLauncherModManager(e);
                }
            });
        }
    }

    /* renamed from: lambda$confirmDelete$23$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m65lambda$confirmDelete$23$comthegwchrfuzzyNSLauncherModManager(String str) {
        if (this.closed) {
            return;
        }
        this.applying = false;
        render();
        lock(false);
        this.status.setText(NSLauncherID.l("Deleted ") + str);
    }

    /* renamed from: lambda$confirmDelete$24$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m66lambda$confirmDelete$24$comthegwchrfuzzyNSLauncherModManager(Exception exc) {
        fail(NSLauncherID.l("Delete"), exc);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void apply() {
        if (this.busy || !this.scanned) {
            return;
        }
        nsResetApply();
        lock(true);
        this.applying = true;
        this.status.setText(NSLauncherID.l("Applying Sandbox DLC list…"));
        this.io.execute(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                NSLauncherModManager.this.m64lambda$apply$29$comthegwchrfuzzyNSLauncherModManager();
            }
        });
    }

    /* renamed from: lambda$apply$29$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m64lambda$apply$29$comthegwchrfuzzyNSLauncherModManager() {
        try {
            NSDlcStore nSDlcStore = this.store;
            NSRecovery.beforeApply(this.activity);
            nSDlcStore.apply();
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m62lambda$apply$27$comthegwchrfuzzyNSLauncherModManager();
                }
            });
        } catch (Exception e) {
            this.main.post(new Runnable() { // from class: com.thegwchr.fuzzy.NSLauncherModManager$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    NSLauncherModManager.this.m63lambda$apply$28$comthegwchrfuzzyNSLauncherModManager(e);
                }
            });
        }
    }

    /* renamed from: lambda$apply$27$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m62lambda$apply$27$comthegwchrfuzzyNSLauncherModManager() {
        if (this.closed || this.activity.isFinishing()) {
            return;
        }
        this.applying = false;
        TextView textView = this.status;
        String l = NSLauncherID.l("DLC list saved successfully. Select Sandbox to play.");
        textView.setText(l);
        NSBanner.show(this.activity, l, 0);
        lock(false);
        nsColorApply(-14449593);
        nsRefreshApplied();
        nsUpdateStats();
    }

    /* renamed from: lambda$apply$28$com-thegwchr-fuzzy-NSLauncherModManager, reason: not valid java name */
    /* synthetic */ void m63lambda$apply$28$comthegwchrfuzzyNSLauncherModManager(Exception exc) {
        fail(NSLauncherID.l("Apply"), exc);
        nsColorApply(-4377543);
    }

    private void fail(String str, Exception exc) {
        if (this.closed || this.activity.isFinishing()) {
            return;
        }
        this.applying = false;
        TextView textView = this.status;
        String str2 = str + NSLauncherID.l(" failed: ") + exc.getMessage();
        textView.setText(str2);
        lock(false);
        if (str2.startsWith(NSLauncherID.l("Apply failed:"))) {
            NSBanner.show(this.activity, str2, 0);
        }
    }
}
