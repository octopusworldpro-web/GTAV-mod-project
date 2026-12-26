package com.openiv.gtavloader;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.openiv.gtavloader.ShellExecutor;
import com.openiv.gtavloader.rpf.GtaCrypto;
import com.openiv.gtavloader.rpf.RpfEditorActivity;
import com.openiv.gtavloader.ui.AuroraView;
import com.openiv.gtavloader.ui.ConstrainedLayout;
import com.openiv.gtavloader.ui.Glass;
import com.openiv.gtavloader.ui.GlassSwitch;
import java.io.File;

/* loaded from: classes2.dex */
public class MainActivity extends Activity {
    private static final String GAME_FILES = "/Android/data/com.thegwchr.fuzzy/files/";
    private static final String GAME_PKG = "com.thegwchr.fuzzy";
    private static final int OVERLAY_REQ = 1002;
    private static final int SHIZUKU_REQ = 1001;
    private static final int STORAGE_REQ = 1003;
    private View accessDot;
    private TextView accessValue;
    private TextView btnEnable;
    private TextView btnFix;
    private TextView console;
    private View gameDot;
    private TextView gameValue;
    private View modsDot;
    private TextView modsValue;
    private GlassSwitch swNS;
    private GlassSwitch swOpenIV;
    private final Handler ui = new Handler(Looper.getMainLooper());

    /* renamed from: lambda$new$2$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m13lambda$new$2$comopenivgtavloaderMainActivity(int i, int i2) {
        if (i == SHIZUKU_REQ) {
            m12lambda$new$1$comopenivgtavloaderMainActivity();
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Glass.enableEdgeToEdge(this);
        setContentView(buildUi());
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m14lambda$onCreate$3$comopenivgtavloaderMainActivity();
            }
        }).start();
        m12lambda$new$1$comopenivgtavloaderMainActivity();
    }

    /* renamed from: lambda$onCreate$3$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m14lambda$onCreate$3$comopenivgtavloaderMainActivity() {
        GtaCrypto.init(this);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        m12lambda$new$1$comopenivgtavloaderMainActivity();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v2, types: [android.view.ViewGroup$LayoutParams, android.widget.LinearLayout$LayoutParams, int] */
    private View buildUi() {
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.addView(new AuroraView(this), new FrameLayout.LayoutParams(-1, -1));
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setFillViewport(true);
        int dp = Glass.dp(this, 20.0f);
        Glass.applySystemBarPadding(scrollView, dp, dp, dp, dp);
        FrameLayout frameLayout2 = new FrameLayout(this);
        ConstrainedLayout constrainedLayout = new ConstrainedLayout(this, 640.0f);
        frameLayout2.addView(constrainedLayout, new FrameLayout.LayoutParams(-1, -2, 1));
        scrollView.addView(frameLayout2, new FrameLayout.LayoutParams(-1, -2));
        frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-1, -1));
        TextView text = Glass.text(this, "OpenIV GTA V Mods", 28.0f, Glass.TEXT, 2);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = Glass.chip(this, "Exit", 4, new ExitClick());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        ((ViewGroup.MarginLayoutParams) layoutParams).leftMargin = Glass.dp(this, 8.0f);
        linearLayout.addView(chip, layoutParams);
        constrainedLayout.addView(linearLayout);
        TextView text2 = Glass.text(this, L10n.tr("Mod & DLC loader without modifying the game APK", "Mod & DLC loader without modifying the game APK"), 14.0f, Glass.TEXT_2, 0);
        text2.setLineSpacing(0.0f, 1.15f);
        constrainedLayout.addView(text2, Glass.stack(this, 6));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(16);
        TextView text3 = Glass.text(this, "YouTube : Ngasal Studio", 13.0f, Glass.TEXT, 2);
        text3.setPadding(0, 0, 24, 0);
        linearLayout2.addView(text3);
        linearLayout2.addView(Glass.chip(this, "Open", 0, new YtClick()));
        constrainedLayout.addView(linearLayout2, Glass.stack(this, 4));
        constrainedLayout.addView(Glass.button(this, "Import Save Data 100%", 0, new ImportClick(this)), Glass.stack(this, 6));
        LinearLayout card = Glass.card(this);
        card.addView(Glass.caption(this, L10n.tr("System status", "System status")));
        this.accessDot = Glass.dot(this, Glass.TEXT_3);
        this.accessValue = Glass.text(this, "…", 14.0f, Glass.TEXT, 1);
        View statusRow = statusRow(L10n.tr("Privileged access", "Privileged access"), this.accessDot, this.accessValue);
        ?? stack = Glass.stack(this, 14);
        card.addView(statusRow, (ViewGroup.LayoutParams) stack);
        this.gameDot = Glass.dot(this, Glass.TEXT_3);
        this.gameValue = Glass.text(this, "…", 14.0f, Glass.TEXT, 1);
        card.addView(statusRow(L10n.tr("GTA V port", "GTA V port"), this.gameDot, this.gameValue), Glass.stack(this, stack));
        this.modsDot = Glass.dot(this, Glass.TEXT_3);
        this.modsValue = Glass.text(this, "…", 14.0f, Glass.TEXT, 1);
        card.addView(statusRow(L10n.tr("Mods", "Mods"), this.modsDot, this.modsValue), Glass.stack(this, stack));
        constrainedLayout.addView(card, Glass.stack(this, 22));
        LinearLayout card2 = Glass.card(this);
        card2.addView(Glass.caption(this, L10n.tr("Options", "Options")));
        GlassSwitch glassSwitch = new GlassSwitch(this);
        this.swOpenIV = glassSwitch;
        glassSwitch.setChecked(true);
        card2.addView(optionRow(L10n.tr("OpenIV support", "OpenIV support"), L10n.tr("Redirect game files to mods/", "Redirect game files to mods/"), this.swOpenIV), Glass.stack(this, 14));
        GlassSwitch glassSwitch2 = new GlassSwitch(this);
        this.swNS = glassSwitch2;
        glassSwitch2.setChecked(true);
        card2.addView(optionRow(L10n.tr("In-game trainer", "In-game trainer"), L10n.tr("Floating menu over the game", "Floating menu over the game"), this.swNS), Glass.stack(this, 14));
        constrainedLayout.addView(card2, Glass.stack(this, 16));
        LinearLayout card3 = Glass.card(this);
        TextView button = Glass.button(this, L10n.tr("Enable mods & launch game", "Enable mods & launch game"), 1, new View.OnClickListener() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m0lambda$buildUi$5$comopenivgtavloaderMainActivity(view);
            }
        });
        this.btnEnable = button;
        button.setTextSize(16.0f);
        this.btnEnable.setMinHeight(Glass.dp(this, 54.0f));
        card3.addView(this.btnEnable, Glass.stack(this, 0));
        View button2 = Glass.button(this, L10n.tr("Disable mods", "Disable mods"), 3, new View.OnClickListener() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m1lambda$buildUi$6$comopenivgtavloaderMainActivity(view);
            }
        });
        TextView button3 = Glass.button(this, L10n.tr("Fix permissions", "Fix permissions"), 0, new View.OnClickListener() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m2lambda$buildUi$7$comopenivgtavloaderMainActivity(view);
            }
        });
        this.btnFix = button3;
        card3.addView(pair(button2, button3), Glass.stack(this, stack));
        card3.addView(pair(Glass.button(this, L10n.tr("RPF editor", "RPF editor"), 0, new View.OnClickListener() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m3lambda$buildUi$8$comopenivgtavloaderMainActivity(view);
            }
        }), Glass.button(this, L10n.tr("Refresh log", "Refresh log"), 0, new View.OnClickListener() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m4lambda$buildUi$9$comopenivgtavloaderMainActivity(view);
            }
        })), Glass.stack(this, stack));
        constrainedLayout.addView(card3, Glass.stack(this, 16));
        LinearLayout card4 = Glass.card(this);
        card4.addView(Glass.caption(this, L10n.tr("Log", "Activity log")));
        TextView text4 = Glass.text(this, L10n.tr("Waiting for actions…", "Waiting for actions…"), 12.0f, -8587836, 0);
        this.console = text4;
        text4.setTypeface(Typeface.MONOSPACE);
        this.console.setMinLines(5);
        this.console.setTextIsSelectable(true);
        this.console.setLineSpacing(0.0f, 1.2f);
        int dp2 = Glass.dp(this, 12.0f);
        this.console.setPadding(dp2, dp2, dp2, dp2);
        this.console.setBackground(Glass.insetBackground(this));
        card4.addView(this.console, Glass.stack(this, stack));
        constrainedLayout.addView(card4, Glass.stack(this, 16));
        LinearLayout card5 = Glass.card(this);
        card5.addView(Glass.caption(this, L10n.tr("How to install mods", "How to install mods")));
        TextView text5 = Glass.text(this, L10n.tr("1. Place the modified RPF files or dlcpacks into the folder:\nAndroid/data/com.thegwchr.fuzzy/files/game/mods/\n\nExamples:\n• mods/update/update.rpf\n• mods/update/android/dlcpacks/mycar/dlc.rpf\n• mods/common.rpf\n\n2. Tap \"Enable mods & launch game\". File reads will be redirected to mods/ without modifying the APK.", "1. Place modified RPF files or custom dlcpacks in:\nAndroid/data/com.thegwchr.fuzzy/files/game/mods/\n\nExamples:\n• mods/update/update.rpf\n• mods/update/android/dlcpacks/mycar/dlc.rpf\n• mods/common.rpf\n\n2. Tap “Enable mods & launch game”. File reads are redirected to mods/ without touching the game APK."), 13.0f, Glass.TEXT_2, 0);
        text5.setLineSpacing(0.0f, 1.25f);
        card5.addView(text5, Glass.stack(this, stack));
        constrainedLayout.addView(card5, Glass.stack(this, 16));
        return frameLayout;
    }

    /* renamed from: lambda$buildUi$5$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m0lambda$buildUi$5$comopenivgtavloaderMainActivity(View view) {
        enableMods();
    }

    /* renamed from: lambda$buildUi$6$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m1lambda$buildUi$6$comopenivgtavloaderMainActivity(View view) {
        disableMods();
    }

    /* renamed from: lambda$buildUi$7$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m2lambda$buildUi$7$comopenivgtavloaderMainActivity(View view) {
        fixPermissions();
    }

    /* renamed from: lambda$buildUi$8$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m3lambda$buildUi$8$comopenivgtavloaderMainActivity(View view) {
        openRpfEditor();
    }

    /* renamed from: lambda$buildUi$9$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m4lambda$buildUi$9$comopenivgtavloaderMainActivity(View view) {
        refreshLog();
    }

    private View statusRow(String str, View view, TextView textView) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        linearLayout.addView(view);
        TextView text = Glass.text(this, str, 13.0f, Glass.TEXT_2, 0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 0.38f);
        layoutParams.leftMargin = Glass.dp(this, 10.0f);
        linearLayout.addView(text, layoutParams);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(0, -2, 0.62f));
        return linearLayout;
    }

    private View optionRow(String str, String str2, GlassSwitch glassSwitch) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(Glass.text(this, str, 15.0f, Glass.TEXT, 1));
        linearLayout2.addView(Glass.text(this, str2, 12.0f, Glass.TEXT_3, 0), Glass.stack(this, 3));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(glassSwitch);
        return linearLayout;
    }

    private View pair(View view, View view2) {
        LinearLayout linearLayout = new LinearLayout(this);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = Glass.dp(this, 10.0f);
        linearLayout.addView(view, layoutParams);
        linearLayout.addView(view2, layoutParams2);
        return linearLayout;
    }

    private void setStatus(View view, TextView textView, int i, String str) {
        Glass.setDotColor(view, i);
        textView.setText(str);
        if (i == -2131429633) {
            i = Glass.TEXT;
        }
        textView.setTextColor(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: refresh, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m12lambda$new$1$comopenivgtavloaderMainActivity() {
        this.ui.post(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.refreshOnUi();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshOnUi() {
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m18lambda$refreshOnUi$11$comopenivgtavloaderMainActivity();
            }
        }).start();
        try {
            String str = getPackageManager().getPackageInfo("com.thegwchr.fuzzy", 0).versionName;
            setStatus(this.gameDot, this.gameValue, Glass.OK, L10n.tr("Installed (v", "Installed (v") + str + ")");
        } catch (Exception unused) {
            setStatus(this.gameDot, this.gameValue, Glass.BAD, L10n.tr("Not found", "Not installed"));
        }
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m20lambda$refreshOnUi$13$comopenivgtavloaderMainActivity();
            }
        }).start();
    }

    /* renamed from: lambda$refreshOnUi$11$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m18lambda$refreshOnUi$11$comopenivgtavloaderMainActivity() {
        final boolean isRootAvailable = ShellExecutor.isRootAvailable();
        this.ui.post(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m17lambda$refreshOnUi$10$comopenivgtavloaderMainActivity(isRootAvailable);
            }
        });
    }

    /* renamed from: lambda$refreshOnUi$10$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m17lambda$refreshOnUi$10$comopenivgtavloaderMainActivity(boolean z) {
        if (z) {
            setStatus(this.accessDot, this.accessValue, Glass.OK, L10n.tr("Root available (su)", "Root available (su)"));
        } else {
            setStatus(this.accessDot, this.accessValue, Glass.BAD, L10n.tr("Root unavailable", "Root unavailable"));
        }
    }

    /* renamed from: lambda$refreshOnUi$13$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m20lambda$refreshOnUi$13$comopenivgtavloaderMainActivity() {
        final boolean z = new File("/sdcard/Android/data/com.thegwchr.fuzzy/files/openiv.disabled").exists() || new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/openiv.disabled").exists();
        final boolean z2 = new File("/sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods").exists() || new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods").exists();
        this.ui.post(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m19lambda$refreshOnUi$12$comopenivgtavloaderMainActivity(z, z2);
            }
        });
    }

    /* renamed from: lambda$refreshOnUi$12$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m19lambda$refreshOnUi$12$comopenivgtavloaderMainActivity(boolean z, boolean z2) {
        if (z || !z2) {
            setStatus(this.modsDot, this.modsValue, Glass.TEXT_3, L10n.tr("Disabled (original game)", "Disabled (clean game)"));
        } else {
            setStatus(this.modsDot, this.modsValue, Glass.OK, L10n.tr("Active (add-ons and DLC connected)", "Active (addons & DLC enabled)"));
        }
    }

    private static String format(ShellExecutor.CommandResult commandResult) {
        String str;
        StringBuilder sb = new StringBuilder();
        sb.append(commandResult.stdout);
        if (commandResult.stderr.isEmpty()) {
            str = "";
        } else {
            str = "\n[stderr]\n" + commandResult.stderr;
        }
        sb.append(str);
        return sb.toString();
    }

    private void enableMods() {
        final boolean isChecked = this.swOpenIV.isChecked();
        final boolean isChecked2 = this.swNS.isChecked();
        this.console.setText(L10n.tr("Setting up and launching...\n", "Configuring and launching...\n"));
        this.btnEnable.setEnabled(false);
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m8lambda$enableMods$15$comopenivgtavloaderMainActivity(isChecked, isChecked2);
            }
        }).start();
    }

    /* renamed from: lambda$enableMods$15$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m8lambda$enableMods$15$comopenivgtavloaderMainActivity(boolean z, boolean z2) {
        final ShellExecutor.CommandResult enableModsAndLaunch = ShellExecutor.enableModsAndLaunch(this, z, z2);
        if (z2) {
            Bridge.startForeground(this, NSMenuService.class);
        } else {
            stopService(new Intent(this, (Class<?>) NSMenuService.class));
        }
        this.ui.post(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m7lambda$enableMods$14$comopenivgtavloaderMainActivity(enableModsAndLaunch);
            }
        });
    }

    /* renamed from: lambda$enableMods$14$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m7lambda$enableMods$14$comopenivgtavloaderMainActivity(ShellExecutor.CommandResult commandResult) {
        this.btnEnable.setEnabled(true);
        this.console.setText(format(commandResult));
        m12lambda$new$1$comopenivgtavloaderMainActivity();
    }

    private void disableMods() {
        this.console.setText(L10n.tr("Disabling mods...\n", "Disabling mods...\n"));
        stopService(new Intent(this, (Class<?>) NSMenuService.class));
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m6lambda$disableMods$17$comopenivgtavloaderMainActivity();
            }
        }).start();
    }

    /* renamed from: lambda$disableMods$17$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m6lambda$disableMods$17$comopenivgtavloaderMainActivity() {
        final ShellExecutor.CommandResult disableMods = ShellExecutor.disableMods();
        this.ui.post(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m5lambda$disableMods$16$comopenivgtavloaderMainActivity(disableMods);
            }
        });
    }

    /* renamed from: lambda$disableMods$16$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m5lambda$disableMods$16$comopenivgtavloaderMainActivity(ShellExecutor.CommandResult commandResult) {
        this.console.setText(commandResult.stdout);
        m12lambda$new$1$comopenivgtavloaderMainActivity();
    }

    private void fixPermissions() {
        this.console.setText(L10n.tr("Applying chmod 777 to the mods/ folder...\n", "Applying chmod 777 to mods/ folder...\n"));
        this.btnFix.setEnabled(false);
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m10lambda$fixPermissions$19$comopenivgtavloaderMainActivity();
            }
        }).start();
    }

    /* renamed from: lambda$fixPermissions$19$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m10lambda$fixPermissions$19$comopenivgtavloaderMainActivity() {
        final ShellExecutor.CommandResult fixModsPermissions = ShellExecutor.fixModsPermissions();
        this.ui.post(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m9lambda$fixPermissions$18$comopenivgtavloaderMainActivity(fixModsPermissions);
            }
        });
    }

    /* renamed from: lambda$fixPermissions$18$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m9lambda$fixPermissions$18$comopenivgtavloaderMainActivity(ShellExecutor.CommandResult commandResult) {
        this.btnFix.setEnabled(true);
        this.console.setText(format(commandResult));
        Toast.makeText(this, L10n.tr("777 permissions on mods/ applied successfully!", "Permissions 777 applied to mods/ successfully!"), 0).show();
    }

    private void openRpfEditor() {
        if (Build.VERSION.SDK_INT >= 30 && !Environment.isExternalStorageManager()) {
            Toast.makeText(this, L10n.tr("All files access is required for the RPF editor", "All files access required for RPF Editor"), 1).show();
            try {
                Intent intent = new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION");
                intent.setData(Uri.parse("package:" + getPackageName()));
                startActivityForResult(intent, STORAGE_REQ);
                return;
            } catch (Throwable unused) {
                startActivityForResult(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"), STORAGE_REQ);
                return;
            }
        }
        startActivity(new Intent(this, (Class<?>) RpfEditorActivity.class));
    }

    private void refreshLog() {
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m16lambda$refreshLog$21$comopenivgtavloaderMainActivity();
            }
        }).start();
    }

    /* renamed from: lambda$refreshLog$21$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m16lambda$refreshLog$21$comopenivgtavloaderMainActivity() {
        final String readModsLog = ShellExecutor.readModsLog();
        this.ui.post(new Runnable() { // from class: com.openiv.gtavloader.MainActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m15lambda$refreshLog$20$comopenivgtavloaderMainActivity(readModsLog);
            }
        });
    }

    /* renamed from: lambda$refreshLog$20$com-openiv-gtavloader-MainActivity, reason: not valid java name */
    /* synthetic */ void m15lambda$refreshLog$20$comopenivgtavloaderMainActivity(String str) {
        this.console.setText(str);
    }
}
