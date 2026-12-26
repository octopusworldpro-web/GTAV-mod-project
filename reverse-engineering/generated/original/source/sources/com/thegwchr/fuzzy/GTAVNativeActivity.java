package com.thegwchr.fuzzy;

import android.R;
import android.app.Dialog;
import android.app.NativeActivity;
import android.content.ActivityNotFoundException;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.hardware.display.DisplayManager;
import android.net.Uri;
import android.os.BatteryManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.Process;
import android.provider.MediaStore;
import android.system.ErrnoException;
import android.system.Os;
import android.text.InputFilter;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import com.thegwchr.fuzzy.GtaFrontend;
import com.thegwchr.fuzzy.SocialWatcher;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.lang.Thread;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;
import java.util.TreeSet;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* loaded from: classes.dex */
public final class GTAVNativeActivity extends NativeActivity {
    private static final int TEXT_TYPE_EMAIL = 1;
    private static final int TEXT_TYPE_NUMERIC = 3;
    private static final int TEXT_TYPE_PASSWORD = 2;
    private static final Handler batteryHandler;
    private static boolean crashRelayStarted = false;
    private static volatile GTAVNativeActivity instance = null;
    static volatile boolean running = false;
    private static volatile boolean statusLogs = true;
    private volatile boolean batteryPolling;
    private int deadCharacter;
    private SocialToasts socialToasts;
    private SocialWatcher socialWatcher;
    private Dialog textInputBar;
    private TouchGyro touchGyro;
    private TouchOverlay touchOverlay;
    private final Runnable touchEditorPoll = new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.1
        @Override // java.lang.Runnable
        public void run() {
            if (GTAVNativeActivity.this.touchOverlay != null && !GTAVNativeActivity.this.touchOverlay.isEditorOpen() && GTAVNativeActivity.nativeTouchEditor(0, 0, 0, 0.0f, 0.0f, 0.0f)) {
                GTAVNativeActivity.this.touchOverlay.showEditor();
            }
            if (GTAVNativeActivity.this.hasWindowFocus()) {
                GTAVNativeActivity.this.inputHandler.postDelayed(this, 250L);
            }
        }
    };
    private final DisplayManager.DisplayListener displayListener = new DisplayManager.DisplayListener() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.2
        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayAdded(int i) {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayChanged(int i) {
            GTAVNativeActivity.this.publishDisplayRefreshRate();
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayRemoved(int i) {
        }
    };
    private final Handler inputHandler = new Handler(Looper.getMainLooper());
    private final Runnable updatePointerCapture = new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.3
        @Override // java.lang.Runnable
        public void run() {
            View decorView = GTAVNativeActivity.this.getWindow().getDecorView();
            if (decorView.hasWindowFocus()) {
                boolean nativeWantsPointerCapture = GTAVNativeActivity.nativeWantsPointerCapture();
                if (nativeWantsPointerCapture && !decorView.hasPointerCapture()) {
                    decorView.requestPointerCapture();
                } else if (!nativeWantsPointerCapture && decorView.hasPointerCapture()) {
                    decorView.releasePointerCapture();
                }
                GTAVNativeActivity.this.inputHandler.postDelayed(this, 100L);
            }
        }
    };
    private final Runnable batteryPoll = new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.6
        @Override // java.lang.Runnable
        public void run() {
            if (GTAVNativeActivity.this.batteryPolling) {
                try {
                    BatteryManager batteryManager = (BatteryManager) GTAVNativeActivity.this.getSystemService("batterymanager");
                    Intent registerReceiver = GTAVNativeActivity.this.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
                    if (batteryManager != null && registerReceiver != null) {
                        int intProperty = batteryManager.getIntProperty(GTAVNativeActivity.TEXT_TYPE_PASSWORD);
                        int intExtra = registerReceiver.getIntExtra("voltage", -1);
                        int intExtra2 = registerReceiver.getIntExtra("status", -1);
                        float f = -1.0f;
                        float abs = intProperty == Integer.MIN_VALUE ? -1.0f : Math.abs(intProperty) >= 20000 ? Math.abs(intProperty) / 1000000.0f : Math.abs(intProperty) / 1000.0f;
                        if (abs >= 0.0f && intExtra > 0) {
                            f = (abs * intExtra) / 1000.0f;
                        }
                        GTAVNativeActivity.nativeBatteryStats(f, registerReceiver.getIntExtra("temperature", 0) / 10.0f, intExtra2 == GTAVNativeActivity.TEXT_TYPE_PASSWORD || intExtra2 == 5);
                    }
                } catch (Throwable unused) {
                }
                if (GTAVNativeActivity.this.batteryPolling) {
                    GTAVNativeActivity.batteryHandler.postDelayed(this, 2000L);
                }
            }
        }
    };

    static {
        HandlerThread handlerThread = new HandlerThread("gtav-battery", 10);
        handlerThread.start();
        batteryHandler = new Handler(handlerThread.getLooper());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyRefreshRate(float f) {
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Display.Mode mode = defaultDisplay.getMode();
        Display.Mode[] supportedModes = defaultDisplay.getSupportedModes();
        int length = supportedModes.length;
        Display.Mode mode2 = mode;
        for (int i = 0; i < length; i += TEXT_TYPE_EMAIL) {
            Display.Mode mode3 = supportedModes[i];
            if (mode3.getPhysicalWidth() == mode.getPhysicalWidth() && mode3.getPhysicalHeight() == mode.getPhysicalHeight()) {
                if (f > 0.0f) {
                    if (Math.abs(mode3.getRefreshRate() - f) >= Math.abs(mode2.getRefreshRate() - f)) {
                    }
                    mode2 = mode3;
                } else {
                    if (mode3.getRefreshRate() <= mode2.getRefreshRate()) {
                    }
                    mode2 = mode3;
                }
            }
        }
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        attributes.preferredDisplayModeId = mode2.getModeId();
        attributes.preferredRefreshRate = mode2.getRefreshRate();
        getWindow().setAttributes(attributes);
        logStatus("GTAV", "Requesting display mode: " + mode2.getRefreshRate() + " Hz (mode ID: " + mode2.getModeId() + ")");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeTextInputBar() {
        Dialog dialog = this.textInputBar;
        if (dialog == null) {
            return;
        }
        logStatus("GTAVAndroid", "text input bar close");
        this.textInputBar = null;
        if (dialog.isShowing()) {
            dialog.dismiss();
        }
        nativeSetTextInputVisible(false);
        hideSystemBars();
    }

    private void configureHdrWindow() {
        boolean z;
        int i;
        float f;
        float f2;
        float f3;
        boolean isHdrSdrRatioAvailable;
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Display.HdrCapabilities hdrCapabilities = defaultDisplay.getHdrCapabilities();
        float f4 = -1.0f;
        if (hdrCapabilities != null) {
            int[] supportedHdrTypes = hdrCapabilities.getSupportedHdrTypes();
            int length = supportedHdrTypes.length;
            i = 0;
            for (int i2 = 0; i2 < length; i2 += TEXT_TYPE_EMAIL) {
                int i3 = supportedHdrTypes[i2];
                if (i3 >= 0 && i3 < 31) {
                    i |= TEXT_TYPE_EMAIL << i3;
                }
            }
            f2 = hdrCapabilities.getDesiredMaxLuminance();
            f3 = hdrCapabilities.getDesiredMaxAverageLuminance();
            f = hdrCapabilities.getDesiredMinLuminance();
            z = (supportedHdrTypes.length <= 0 || f2 <= 0.0f || f3 <= 0.0f || f < 0.0f) ? false : TEXT_TYPE_EMAIL;
        } else {
            z = false;
            i = 0;
            f = -1.0f;
            f2 = -1.0f;
            f3 = -1.0f;
        }
        if (Build.VERSION.SDK_INT >= 34) {
            isHdrSdrRatioAvailable = defaultDisplay.isHdrSdrRatioAvailable();
            if (isHdrSdrRatioAvailable) {
                f4 = defaultDisplay.getHdrSdrRatio();
            }
        }
        boolean z2 = z && new File(GameFolders.user(this), "hdr_enable").isFile();
        if (z2) {
            getWindow().setColorMode(TEXT_TYPE_PASSWORD);
        }
        setenv("GTAV_DISPLAY_HDR_SUPPORTED", z ? "1" : "0");
        setenv("GTAV_DISPLAY_HDR_REQUESTED", z2 ? "1" : "0");
        setenv("GTAV_DISPLAY_HDR_TYPES", Integer.toString(i));
        setenv("GTAV_DISPLAY_HDR_MAX_LUMINANCE", Float.toString(f2));
        setenv("GTAV_DISPLAY_HDR_AVG_LUMINANCE", Float.toString(f3));
        setenv("GTAV_DISPLAY_HDR_MIN_LUMINANCE", Float.toString(f));
        setenv("GTAV_DISPLAY_HDR_SDR_RATIO", Float.toString(f4));
    }

    private int dp(float f) {
        return Math.round(f * getResources().getDisplayMetrics().density);
    }

    private void enableHighRefreshRate() {
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Display.Mode mode = defaultDisplay.getMode();
        TreeSet treeSet = new TreeSet();
        Display.Mode[] supportedModes = defaultDisplay.getSupportedModes();
        int length = supportedModes.length;
        int i = 0;
        for (int i2 = 0; i2 < length; i2 += TEXT_TYPE_EMAIL) {
            Display.Mode mode2 = supportedModes[i2];
            if (mode2.getPhysicalWidth() == mode.getPhysicalWidth() && mode2.getPhysicalHeight() == mode.getPhysicalHeight()) {
                treeSet.add(Float.valueOf(Math.round(mode2.getRefreshRate() * 100.0f) / 100.0f));
            }
        }
        float[] fArr = new float[treeSet.size()];
        Iterator it = treeSet.iterator();
        while (it.hasNext()) {
            float floatValue = ((Float) it.next()).floatValue();
            int i3 = i + TEXT_TYPE_EMAIL;
            fArr[i] = floatValue;
            i = i3;
        }
        nativeSetRefreshRates(fArr);
        applyRefreshRate(0.0f);
    }

    public static void exitToLauncher() {
        GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity == null) {
            Process.killProcess(Process.myPid());
        } else {
            gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.9
                @Override // java.lang.Runnable
                public void run() {
                    GTAVNativeActivity.this.startActivity(new Intent(GTAVNativeActivity.this, (Class<?>) LauncherActivity.class).putExtra("fromGame", true).addFlags(268468224));
                    GTAVNativeActivity.this.overridePendingTransition(0, 0);
                    new Thread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.9.1
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                Thread.sleep(700L);
                            } catch (InterruptedException unused) {
                            }
                            Process.killProcess(Process.myPid());
                        }
                    }, "exit-to-launcher").start();
                }
            });
        }
    }

    static void feedNotice(String str) {
        SocialToasts socialToasts;
        GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity == null || (socialToasts = gTAVNativeActivity.socialToasts) == null) {
            return;
        }
        socialToasts.show(4, "Social Club", str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideSystemBars() {
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    public static void hideTextInput() {
        GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity == null) {
            return;
        }
        gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.18
            @Override // java.lang.Runnable
            public void run() {
                GTAVNativeActivity.this.closeTextInputBar();
            }
        });
    }

    static boolean inOnlineSession() {
        try {
            return nativeInOnlineSession();
        } catch (UnsatisfiedLinkError unused) {
            return false;
        }
    }

    static void inviteGamer(long j) {
        try {
            nativeInviteGamer(j);
        } catch (UnsatisfiedLinkError e) {
            Log.e("GTAV", "nativeInviteGamer missing", e);
        }
    }

    static void joinGamer(long j) {
        try {
            nativeJoinGamer(j);
        } catch (UnsatisfiedLinkError e) {
            Log.e("GTAV", "nativeJoinGamer missing", e);
        }
    }

    static void logStatus(String str, String str2) {
        if (statusLogs) {
            Log.i(str, str2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static native void nativeBackKey(boolean z);

    /* JADX INFO: Access modifiers changed from: private */
    public static native void nativeBatteryStats(float f, float f2, boolean z);

    private static native void nativeCrashRelay(int i, int i2);

    private static native boolean nativeInOnlineSession();

    private static native void nativeInviteGamer(long j);

    private static native void nativeJoinGamer(long j);

    private static native void nativeOverlayClosed();

    private static native void nativeSetDisplayRefreshRate(float f);

    private static native void nativeSetRefreshRates(float[] fArr);

    /* JADX INFO: Access modifiers changed from: private */
    public static native void nativeSetTextInputVisible(boolean z);

    /* JADX INFO: Access modifiers changed from: private */
    public static native void nativeSubmitTextInputResult(int i, String str, boolean z);

    static native int nativeTouchDrawList(float[] fArr);

    static native boolean nativeTouchEditor(int i, int i2, int i3, float f, float f2, float f3);

    static native void nativeTouchGlyph(int i, int i2, int i3, int[] iArr);

    static native void nativeTouchGyro(float f, float f2, boolean z);

    static native String nativeTouchHint(int i);

    static native int nativeTouchPreview(int i, float[] fArr);

    /* JADX INFO: Access modifiers changed from: private */
    public static native boolean nativeWantsPointerCapture();

    static void openCrashReport(Context context) {
        context.startActivity(new Intent(context, (Class<?>) LauncherActivity.class).putExtra("fromGame", true).putExtra("crashed", true).addFlags(268468224));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openMessageBox(String str, String str2, String[] strArr, int i, final int[] iArr, final CountDownLatch countDownLatch) {
        int length = strArr.length;
        int i2 = TEXT_TYPE_EMAIL;
        int max = Math.max(0, Math.min(i, length - TEXT_TYPE_EMAIL));
        int length2 = strArr.length;
        String[] strArr2 = new String[length2];
        final int[] iArr2 = new int[strArr.length];
        strArr2[0] = strArr[max];
        iArr2[0] = max;
        for (int i3 = 0; i3 < strArr.length; i3 += TEXT_TYPE_EMAIL) {
            if (i3 != max) {
                strArr2[i2] = strArr[i3];
                iArr2[i2] = i3;
                i2 += TEXT_TYPE_EMAIL;
            }
        }
        Dialog warning = GtaFrontend.warning(this, str, str2, strArr2, GtaFrontend.answerGlyphs(length2), new GtaFrontend.Choice(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.14
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.Choice
            public void chosen(int i4) {
                iArr[0] = iArr2[i4];
                countDownLatch.countDown();
            }
        });
        warning.setCancelable(false);
        warning.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.15
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                countDownLatch.countDown();
            }
        });
        warning.show();
    }

    public static boolean openSocial(final int i, final String str) {
        int i2;
        final GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity == null) {
            return false;
        }
        if (i == TEXT_TYPE_NUMERIC && (str == null || str.isEmpty())) {
            return false;
        }
        if (i != 4) {
            gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.10
                @Override // java.lang.Runnable
                public void run() {
                    if (i != GTAVNativeActivity.TEXT_TYPE_NUMERIC) {
                        new SocialOverlay(gTAVNativeActivity, i, str).show();
                        return;
                    }
                    try {
                        gTAVNativeActivity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
                    } catch (ActivityNotFoundException unused) {
                        Toast.makeText(gTAVNativeActivity, str, GTAVNativeActivity.TEXT_TYPE_EMAIL).show();
                    }
                }
            });
            return true;
        }
        if (str == null) {
            str = "";
        }
        String[] split = str.split("\u001f", TEXT_TYPE_NUMERIC);
        try {
            i2 = Integer.parseInt(split[0]);
        } catch (NumberFormatException unused) {
            i2 = 0;
        }
        SocialToasts socialToasts = gTAVNativeActivity.socialToasts;
        if (socialToasts == null) {
            return false;
        }
        if (i2 != 6) {
            socialToasts.show(i2, split.length > TEXT_TYPE_EMAIL ? split[TEXT_TYPE_EMAIL] : "", split.length > TEXT_TYPE_PASSWORD ? split[TEXT_TYPE_PASSWORD] : "");
            return true;
        }
        String str2 = split.length > TEXT_TYPE_EMAIL ? split[TEXT_TYPE_EMAIL] : "";
        String str3 = SocialOverlay.joiningName;
        socialToasts.show(4, "Social Club", "signin".equals(str2) ? Tr.t(Tr.JOIN_SIGNIN) : "nosession".equals(str2) ? Tr.f(Tr.JOIN_NOSESSION, str3) : "invited".equals(str2) ? Tr.f(Tr.INVITE_SENT, str3) : "noinvite".equals(str2) ? Tr.f(Tr.INVITE_FAILED, str3) : Tr.f(Tr.JOIN_FAILED, str3));
        return true;
    }

    public static boolean openStore() {
        GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity == null) {
            return false;
        }
        gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.11
            @Override // java.lang.Runnable
            public void run() {
                new SocialOverlay(GTAVNativeActivity.this, 5, "").show();
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openTextInputBar(final int i, String str, int i2, int i3) {
        StringBuilder sb = new StringBuilder();
        sb.append("text input bar open session=");
        sb.append(i);
        sb.append(" len=");
        sb.append(str == null ? 0 : str.length());
        sb.append(" maxLen=");
        sb.append(i2);
        sb.append(" type=");
        sb.append(i3);
        logStatus("GTAVAndroid", sb.toString());
        closeTextInputBar();
        if (isFinishing() || isDestroyed()) {
            return;
        }
        final Dialog dialog = new Dialog(this, R.style.Theme.DeviceDefault.Dialog.NoActionBar);
        final boolean[] zArr = {false};
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackgroundColor(-436207616);
        linearLayout.setPadding(dp(24.0f), dp(10.0f), dp(24.0f), dp(10.0f));
        final EditText editText = new EditText(this);
        editText.setSingleLine(true);
        editText.setInputType(textInputType(i3));
        editText.setImeOptions(301989894);
        if (i2 > 0) {
            editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(i2)});
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-16119286);
        gradientDrawable.setStroke(dp(1.0f), -2130706433);
        editText.setBackground(gradientDrawable);
        editText.setPadding(dp(12.0f), dp(10.0f), dp(12.0f), dp(10.0f));
        editText.setTypeface(GtaFrontend.font(this));
        editText.setTextSize(TEXT_TYPE_PASSWORD, 18.0f);
        editText.setTextColor(-1);
        editText.setHintTextColor(-6645094);
        editText.setHighlightColor(1714253497);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(-1);
        gradientDrawable2.setSize(dp(2.0f), 0);
        editText.setTextCursorDrawable(gradientDrawable2);
        editText.setText(str == null ? "" : str);
        editText.setSelection(editText.getText().length());
        linearLayout.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        View pill = GtaFrontend.pill(this, "A", getString(R.string.ok), new Runnable(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.19
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                Runnable runnable = r2[0];
                if (runnable != null) {
                    runnable.run();
                }
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(12.0f);
        linearLayout.addView(pill, layoutParams);
        View pill2 = GtaFrontend.pill(this, "B", getString(R.string.cancel), new Runnable(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.20
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                dialog.cancel();
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.leftMargin = dp(10.0f);
        linearLayout.addView(pill2, layoutParams2);
        final Runnable runnable = new Runnable(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.21
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                boolean[] zArr2 = zArr;
                if (zArr2[0]) {
                    return;
                }
                zArr2[0] = true;
                GTAVNativeActivity.logStatus("GTAVAndroid", "text input bar accept session=" + i + " len=" + editText.getText().length());
                GTAVNativeActivity.nativeSubmitTextInputResult(i, editText.getText().toString(), true);
                this.this$0.closeTextInputBar();
            }
        };
        final Runnable[] runnableArr = {runnable};
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.22
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(TextView textView, int i4, KeyEvent keyEvent) {
                if (keyEvent != null && keyEvent.getAction() != 0) {
                    return true;
                }
                if (i4 != 6 && keyEvent == null) {
                    return false;
                }
                runnable.run();
                return true;
            }
        });
        editText.setOnKeyListener(new View.OnKeyListener(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.23
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i4, KeyEvent keyEvent) {
                if (i4 != 111) {
                    return false;
                }
                if (keyEvent.getAction() == GTAVNativeActivity.TEXT_TYPE_EMAIL) {
                    dialog.cancel();
                }
                return true;
            }
        });
        dialog.setContentView(linearLayout);
        dialog.setCanceledOnTouchOutside(true);
        dialog.setOnCancelListener(new DialogInterface.OnCancelListener(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.24
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnCancelListener
            public void onCancel(DialogInterface dialogInterface) {
                boolean[] zArr2 = zArr;
                if (zArr2[0]) {
                    return;
                }
                zArr2[0] = true;
                GTAVNativeActivity.logStatus("GTAVAndroid", "text input bar cancel session=" + i);
                GTAVNativeActivity.nativeSubmitTextInputResult(i, null, false);
            }
        });
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.25
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                if (this.this$0.textInputBar == dialog) {
                    this.this$0.textInputBar = null;
                }
                GTAVNativeActivity.nativeSetTextInputVisible(this.this$0.textInputBar != null);
                this.this$0.hideSystemBars();
            }
        });
        Window window = dialog.getWindow();
        if (window != null) {
            window.setGravity(87);
            window.setLayout(-1, -2);
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.clearFlags(TEXT_TYPE_PASSWORD);
            window.setSoftInputMode(21);
            window.getAttributes().layoutInDisplayCutoutMode = TEXT_TYPE_EMAIL;
            window.getDecorView().setSystemUiVisibility(4102);
        }
        this.textInputBar = dialog;
        nativeSetTextInputVisible(true);
        dialog.show();
        editText.requestFocus();
    }

    static void overlayClosed() {
        try {
            nativeOverlayClosed();
        } catch (UnsatisfiedLinkError e) {
            Log.e("GTAV", "nativeOverlayClosed missing", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void publishDisplayRefreshRate() {
        nativeSetDisplayRefreshRate(getWindowManager().getDefaultDisplay().getRefreshRate());
    }

    private void publishDisplaySize() {
        try {
            Rect bounds = getWindowManager().getMaximumWindowMetrics().getBounds();
            int max = Math.max(bounds.width(), bounds.height());
            int min = Math.min(bounds.width(), bounds.height());
            Os.setenv("GTAV_DISPLAY_WIDTH", Integer.toString(max), true);
            Os.setenv("GTAV_DISPLAY_HEIGHT", Integer.toString(min), true);
            DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
            float f = (displayMetrics.xdpi + displayMetrics.ydpi) / 2.0f;
            if (f < 100.0f || f > 1000.0f) {
                f = displayMetrics.densityDpi;
            }
            Os.setenv("GTAV_DISPLAY_DPI", Float.toString(f), true);
        } catch (ErrnoException unused) {
        }
    }

    private void registerBackAsEscape() {
        OnBackInvokedDispatcher onBackInvokedDispatcher;
        if (Build.VERSION.SDK_INT < 33) {
            return;
        }
        onBackInvokedDispatcher = getOnBackInvokedDispatcher();
        onBackInvokedDispatcher.registerOnBackInvokedCallback(0, new OnBackInvokedCallback() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.5
            public void onBackInvoked() {
                GTAVNativeActivity.nativeBackKey(true);
                GTAVNativeActivity.this.inputHandler.postDelayed(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.5.1
                    @Override // java.lang.Runnable
                    public void run() {
                        GTAVNativeActivity.nativeBackKey(false);
                    }
                }, 100L);
            }
        });
    }

    public static void requestRefreshRate(final float f) {
        GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity != null) {
            gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.16
                @Override // java.lang.Runnable
                public void run() {
                    GTAVNativeActivity.this.applyRefreshRate(f);
                }
            });
        }
    }

    public static boolean saveToGallery(byte[] bArr) {
        Uri uri;
        GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity != null && bArr != null && bArr.length != 0) {
            ContentResolver contentResolver = gTAVNativeActivity.getContentResolver();
            String str = "GTAV_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".jpg";
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", str);
            contentValues.put("mime_type", "image/jpeg");
            contentValues.put("relative_path", Environment.DIRECTORY_PICTURES + "/GTA V");
            contentValues.put("is_pending", Integer.valueOf(TEXT_TYPE_EMAIL));
            try {
                uri = contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues);
                if (uri == null) {
                    return false;
                }
                try {
                    OutputStream openOutputStream = contentResolver.openOutputStream(uri);
                    try {
                        if (openOutputStream == null) {
                            throw new IOException("no output stream");
                        }
                        openOutputStream.write(bArr);
                        openOutputStream.close();
                        contentValues.clear();
                        contentValues.put("is_pending", (Integer) 0);
                        contentResolver.update(uri, contentValues, null, null);
                        logStatus("GTAV", "photo saved to the gallery: Pictures/GTA V/" + str + " (" + bArr.length + " bytes)");
                        return true;
                    } finally {
                    }
                } catch (Exception e) {
                    e = e;
                    if (uri != null) {
                        contentResolver.delete(uri, null, null);
                    }
                    logStatus("GTAV", "photo not saved to the gallery: " + e);
                    return false;
                }
            } catch (Exception e2) {
                e = e2;
                uri = null;
            }
        }
        return false;
    }

    private void setenv(String str, String str2) {
        try {
            Os.setenv(str, str2, true);
        } catch (ErrnoException e) {
            Log.e("GTAV", "setenv " + str + " failed", e);
        }
    }

    public static synchronized int showMessageBox(final String str, final String str2, final String[] strArr, final int i) {
        synchronized (GTAVNativeActivity.class) {
            final GTAVNativeActivity gTAVNativeActivity = instance;
            if (gTAVNativeActivity != null && strArr.length != 0 && Looper.myLooper() != Looper.getMainLooper()) {
                final AtomicBoolean atomicBoolean = new AtomicBoolean();
                final CountDownLatch countDownLatch = new CountDownLatch(TEXT_TYPE_EMAIL);
                final int[] iArr = {-1};
                gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.12
                    @Override // java.lang.Runnable
                    public void run() {
                        if (atomicBoolean.compareAndSet(false, true)) {
                            if (gTAVNativeActivity.isFinishing() || gTAVNativeActivity.isDestroyed()) {
                                countDownLatch.countDown();
                            } else {
                                gTAVNativeActivity.openMessageBox(str, str2, strArr, i, iArr, countDownLatch);
                            }
                        }
                    }
                });
                try {
                    if (!countDownLatch.await(5L, TimeUnit.SECONDS)) {
                        if (atomicBoolean.compareAndSet(false, true)) {
                            return -1;
                        }
                        countDownLatch.await();
                    }
                    return iArr[0];
                } catch (InterruptedException unused) {
                    Thread.currentThread().interrupt();
                    return -1;
                }
            }
            return -1;
        }
    }

    public static synchronized boolean showMissingPackWarning(final String str) {
        synchronized (GTAVNativeActivity.class) {
            GTAVNativeActivity gTAVNativeActivity = instance;
            if (gTAVNativeActivity != null && str != null && Looper.myLooper() != Looper.getMainLooper()) {
                final CountDownLatch countDownLatch = new CountDownLatch(TEXT_TYPE_EMAIL);
                gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.13
                    @Override // java.lang.Runnable
                    public void run() {
                        GTAVNativeActivity gTAVNativeActivity2 = GTAVNativeActivity.this;
                        String t = Tr.t(Tr.MISSING_PACK_TITLE);
                        String f = Tr.f(Tr.MISSING_PACK_BODY, str);
                        String[] strArr = {Tr.t(Tr.BACK)};
                        String[] answerGlyphs = GtaFrontend.answerGlyphs(GTAVNativeActivity.TEXT_TYPE_EMAIL);
                        final CountDownLatch countDownLatch2 = countDownLatch;
                        Dialog warning = GtaFrontend.warning(gTAVNativeActivity2, t, f, strArr, answerGlyphs, new GtaFrontend.Choice(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.13.1
                            final /* synthetic */ AnonymousClass13 this$0;

                            {
                                this.this$0 = this;
                            }

                            @Override // com.thegwchr.fuzzy.GtaFrontend.Choice
                            public void chosen(int i) {
                                countDownLatch2.countDown();
                            }
                        });
                        warning.setCancelable(false);
                        final CountDownLatch countDownLatch3 = countDownLatch;
                        warning.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.13.2
                            final /* synthetic */ AnonymousClass13 this$0;

                            {
                                this.this$0 = this;
                            }

                            @Override // android.content.DialogInterface.OnDismissListener
                            public void onDismiss(DialogInterface dialogInterface) {
                                countDownLatch3.countDown();
                            }
                        });
                        warning.show();
                    }
                });
                try {
                    countDownLatch.await(60L, TimeUnit.SECONDS);
                } catch (InterruptedException unused) {
                    Thread.currentThread().interrupt();
                }
                return true;
            }
            return false;
        }
    }

    public static boolean showPreciseOcclusionWarning() {
        int showMessageBox = showMessageBox(Tr.t(Tr.OCCLUSION_WARNING_TITLE), Tr.t(Tr.OCCLUSION_WARNING_BODY), new String[]{Tr.t(Tr.PLAY_ANYWAY), Tr.t(Tr.BACK)}, 0);
        if (showMessageBox != TEXT_TYPE_EMAIL) {
            return showMessageBox == 0;
        }
        exitToLauncher();
        return true;
    }

    public static void showTextInput(final int i, final String str, final int i2, final int i3) {
        GTAVNativeActivity gTAVNativeActivity = instance;
        if (gTAVNativeActivity == null) {
            return;
        }
        gTAVNativeActivity.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.17
            @Override // java.lang.Runnable
            public void run() {
                GTAVNativeActivity.this.openTextInputBar(i, str, i2, i3);
            }
        });
    }

    private void startCrashRelay() {
        if (crashRelayStarted) {
            return;
        }
        crashRelayStarted = true;
        final Context applicationContext = getApplicationContext();
        try {
            ParcelFileDescriptor[] createPipe = ParcelFileDescriptor.createPipe();
            ParcelFileDescriptor[] createPipe2 = ParcelFileDescriptor.createPipe();
            final ParcelFileDescriptor.AutoCloseInputStream autoCloseInputStream = new ParcelFileDescriptor.AutoCloseInputStream(createPipe[0]);
            final ParcelFileDescriptor.AutoCloseOutputStream autoCloseOutputStream = new ParcelFileDescriptor.AutoCloseOutputStream(createPipe2[TEXT_TYPE_EMAIL]);
            nativeCrashRelay(createPipe[TEXT_TYPE_EMAIL].detachFd(), createPipe2[0].detachFd());
            Thread thread = new Thread(new Runnable(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.7
                final /* synthetic */ GTAVNativeActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (autoCloseInputStream.read() < 0) {
                            return;
                        }
                        GTAVNativeActivity.openCrashReport(applicationContext);
                        autoCloseOutputStream.write(GTAVNativeActivity.TEXT_TYPE_EMAIL);
                        autoCloseOutputStream.flush();
                    } catch (Throwable unused) {
                    }
                }
            }, "crash-relay");
            thread.setDaemon(true);
            thread.start();
        } catch (Throwable th) {
            Log.w("GTAVCrash", "crash relay: " + th);
        }
        final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler(this) { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.8
            final /* synthetic */ GTAVNativeActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Thread.UncaughtExceptionHandler
            public void uncaughtException(Thread thread2, Throwable th2) {
                try {
                    GTAVNativeActivity.openCrashReport(applicationContext);
                } catch (Throwable unused) {
                }
                Thread.UncaughtExceptionHandler uncaughtExceptionHandler = defaultUncaughtExceptionHandler;
                if (uncaughtExceptionHandler != null) {
                    uncaughtExceptionHandler.uncaughtException(thread2, th2);
                }
            }
        });
    }

    private static int textInputType(int i) {
        if (i == TEXT_TYPE_EMAIL) {
            return 33;
        }
        if (i == TEXT_TYPE_PASSWORD) {
            return 129;
        }
        if (i != TEXT_TYPE_NUMERIC) {
            return 524289;
        }
        return TEXT_TYPE_PASSWORD;
    }

    public int getInputCharacter(int i, int i2, int i3) {
        int i4 = KeyCharacterMap.load(i).get(i2, i3);
        if ((Integer.MIN_VALUE & i4) != 0) {
            this.deadCharacter = i4 & Integer.MAX_VALUE;
            return 0;
        }
        int i5 = this.deadCharacter;
        if (i5 != 0 && i4 != 0) {
            int deadChar = KeyCharacterMap.getDeadChar(i5, i4);
            this.deadCharacter = 0;
            if (deadChar != 0) {
                return deadChar;
            }
        }
        return i4;
    }

    boolean gyroAvailable() {
        TouchGyro touchGyro = this.touchGyro;
        return touchGyro != null && touchGyro.available();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        String stringExtra = getIntent() != null ? getIntent().getStringExtra("args") : null;
        if (stringExtra != null) {
            setenv("GTAV_EXTRA_ARGS", stringExtra);
        }
        String stringExtra2 = getIntent() != null ? getIntent().getStringExtra("gwscLaunchToken") : null;
        String stringExtra3 = getIntent() != null ? getIntent().getStringExtra("gwscLaunchEmail") : null;
        if (stringExtra2 == null) {
            stringExtra2 = "";
        }
        setenv("GTAV_LAUNCH_TOKEN", stringExtra2);
        if (stringExtra3 == null) {
            stringExtra3 = "";
        }
        setenv("GTAV_LAUNCH_EMAIL", stringExtra3);
        if (getIntent() != null) {
            getIntent().removeExtra("gwscLaunchToken");
            getIntent().removeExtra("gwscLaunchEmail");
        }
        String stringExtra4 = getIntent() != null ? getIntent().getStringExtra("vulkanDriver") : null;
        setenv("GTAV_VULKAN_DRIVER", stringExtra4 != null ? stringExtra4 : "");
        setenv("GTAV_GAME_DIR", GameFolders.game(this).getAbsolutePath());
        setenv("GTAV_USER_DIR", GameFolders.user(this).getAbsolutePath());
        configureHdrWindow();
        super.onCreate(bundle);
        startCrashRelay();
        setVolumeControlStream(TEXT_TYPE_NUMERIC);
        running = true;
        statusLogs = "com.thegwchr.fuzzy".equals(getPackageName()) ^ TEXT_TYPE_EMAIL;
        setRequestedOrientation(6);
        getWindow().addFlags(128);
        getWindow().setSoftInputMode(51);
        instance = this;
        this.touchGyro = new TouchGyro(this);
        this.socialToasts = new SocialToasts(this);
        SocialWatcher socialWatcher = new SocialWatcher(this, new SocialWatcher.Sink() { // from class: com.thegwchr.fuzzy.GTAVNativeActivity.4
            @Override // com.thegwchr.fuzzy.SocialWatcher.Sink
            public void toast(int i, String str, String str2) {
                GTAVNativeActivity.this.socialToasts.show(i, str, str2);
            }
        });
        this.socialWatcher = socialWatcher;
        socialWatcher.start();
        enableHighRefreshRate();
        publishDisplayRefreshRate();
        ((DisplayManager) getSystemService("display")).registerDisplayListener(this.displayListener, this.inputHandler);
        getWindow().getAttributes().layoutInDisplayCutoutMode = TEXT_TYPE_EMAIL;
        publishDisplaySize();
        hideSystemBars();
        GameRumble.init(this);
        registerBackAsEscape();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onDestroy() {
        this.batteryPolling = false;
        batteryHandler.removeCallbacks(this.batteryPoll);
        closeTextInputBar();
        TouchGyro touchGyro = this.touchGyro;
        if (touchGyro != null) {
            touchGyro.stop();
        }
        SocialWatcher socialWatcher = this.socialWatcher;
        if (socialWatcher != null) {
            socialWatcher.stop();
        }
        SocialToasts socialToasts = this.socialToasts;
        if (socialToasts != null) {
            socialToasts.detach();
        }
        TouchOverlay touchOverlay = this.touchOverlay;
        if (touchOverlay != null) {
            touchOverlay.detach();
        }
        if (instance == this) {
            instance = null;
        }
        ((DisplayManager) getSystemService("display")).unregisterDisplayListener(this.displayListener);
        this.inputHandler.removeCallbacks(this.updatePointerCapture);
        running = false;
        super.onDestroy();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onPause() {
        this.batteryPolling = false;
        batteryHandler.removeCallbacks(this.batteryPoll);
        this.inputHandler.removeCallbacks(this.touchEditorPoll);
        TouchGyro touchGyro = this.touchGyro;
        if (touchGyro != null) {
            touchGyro.stop();
        }
        super.onPause();
    }

    @Override // android.app.NativeActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.batteryPolling = true;
        Handler handler = batteryHandler;
        handler.removeCallbacks(this.batteryPoll);
        handler.postDelayed(this.batteryPoll, 2000L);
        if (this.touchOverlay != null) {
            this.inputHandler.post(this.touchEditorPoll);
        }
        if (this.touchGyro == null || !hasWindowFocus()) {
            return;
        }
        this.touchGyro.start();
    }

    @Override // android.app.NativeActivity, android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        this.inputHandler.removeCallbacks(this.updatePointerCapture);
        this.inputHandler.removeCallbacks(this.touchEditorPoll);
        this.deadCharacter = 0;
        if (!z) {
            TouchGyro touchGyro = this.touchGyro;
            if (touchGyro != null) {
                touchGyro.stop();
            }
            getWindow().getDecorView().releasePointerCapture();
            return;
        }
        hideSystemBars();
        if (this.touchOverlay == null) {
            this.touchOverlay = new TouchOverlay(this);
        }
        this.inputHandler.post(this.touchEditorPoll);
        TouchGyro touchGyro2 = this.touchGyro;
        if (touchGyro2 != null) {
            touchGyro2.start();
        }
        this.inputHandler.post(this.updatePointerCapture);
    }

    void refreshGyro() {
        TouchGyro touchGyro = this.touchGyro;
        if (touchGyro != null) {
            touchGyro.stop();
            if (hasWindowFocus()) {
                this.touchGyro.start();
            }
        }
    }
}
