package com.thegwchr.fuzzy;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.app.ActivityManager;
import android.app.Dialog;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Point;
import android.graphics.RenderEffect;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.Log;
import android.util.Property;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.thegwchr.fuzzy.Achievements;
import com.thegwchr.fuzzy.CrashReport;
import com.thegwchr.fuzzy.GtaFrontend;
import com.thegwchr.fuzzy.GwscClient;
import com.thegwchr.fuzzy.VulkanDrivers;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LauncherActivity extends Activity {
    static final String EXTRA_CRASHED = "crashed";
    static final String EXTRA_FROM_GAME = "fromGame";
    private static final int GREEN = -12660882;
    private static final String ONLINE_DEBUG_ARGS = "-netMpSkipCloudFileRequirements -netGameTransactionsNoToken -netshoptransactionnull -nocatalog -networkAssetIgnoreAll -netSessionIgnoreAssets -netSessionIgnoreDataHash";
    private static final int ORANGE = -13799751;
    private static final int ORANGE_DARK = -13799751;
    private static final int PANEL = -1610612736;
    private static final int PANEL_SOLID = -939524096;
    private static final String PREFS = "launcher";
    private static final int REQUEST_DRIVER = 25714;
    private static final int TEXT_DIM = -4671304;
    private TextView accountAvatar;
    private TextView accountDetail;
    private TextView accountName;
    private int achievementCount;
    private EditText addFriendField;
    private boolean approvalNoticeShown;
    private TextView avatarView;
    private int backgroundIndex;
    private List<Bitmap> backgrounds;
    private File benchmarkRequest;
    private File benchmarks;
    TextView bottomLine;
    private File commandLineFile;
    private boolean compact;
    private ImageView coverView;
    private boolean crashChecking;
    private long crashWaitUntil;
    private TextView detailView;
    private GtaFrontend.Row driverImportRow;
    private GtaFrontend.Row driverRemoveRow;
    private EditText emailField;
    private Button friendsButton;
    private String friendsDetail;
    private LinearLayout friendsList;
    private boolean friendsOpen;
    private View friendsPanel;
    private final Runnable friendsTick;
    private TextView friendsTitle;
    private File gameDir;
    private GwscClient gwsc;
    private int gwscState;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private TextView heroBody;
    private TextView heroHeading;
    private View landingCard;
    private final List<View> landingChrome;
    private ViewGroup landingPage;
    private View landingRoot;
    private boolean launchTicketPending;
    private boolean launching;
    private ImageView[] layers;
    private final Runnable nextBackground;
    private TextView nicknameView;
    private NSLauncherModManager nsManager;
    private View nsManagerBack;
    private boolean nsSandbox;
    private List nsSandboxBackgrounds;
    private Bitmap nsSandboxCover;
    private boolean nsSandboxSelected;
    private TextView nsSandboxTab;
    private boolean online;
    private final List<Bitmap> onlineBackgrounds;
    private Bitmap onlineCover;
    private View onlinePanel;
    private Button onlinePlayButton;
    private TextView onlineStatus;
    private TextView onlineTab;
    private EditText passwordField;
    private TextView playAnywayHint;
    private Button playButton;
    private SharedPreferences prefs;
    private final Map<GtaFrontend.Row, String> settingKeys;
    private final List<GtaFrontend.Row> settingRows;
    private View settingsPanel;
    private TextView settingsTab;
    private Button signInButton;
    private TextView signInHeading;
    private View signedInPanel;
    private View signedOutPanel;
    private TextView socialHint;
    private TextView status;
    private final List<Bitmap> storyBackgrounds;
    private Bitmap storyCover;
    private View storyPanel;
    private TextView storyTab;
    private TextView title;
    private File userDir;
    private static final String[] CACHE_DIRS = {"shader-cache"};
    private static final String[] CUSTOM_GFX = {"shadows", "softShadows", "hiresShadows", "longShadows", "shadowDistance", "reflections", "ssao", "fxaa", "grass", "particles", "water", "postfx", "motionBlur", "fog", "aniso"};
    private static final String[] PC_DISTANCE_GFX = {"extendedDistance", "distanceScaling", "popDensity", "popVariety"};

    /* renamed from: com.thegwchr.fuzzy.LauncherActivity$11, reason: invalid class name */
    class AnonymousClass11 implements Runnable {
        AnonymousClass11() {
        }

        @Override // java.lang.Runnable
        public void run() {
            LauncherActivity.this.select();
        }
    }

    /* renamed from: com.thegwchr.fuzzy.LauncherActivity$3, reason: invalid class name */
    class AnonymousClass3 implements Runnable {
        final /* synthetic */ LauncherActivity this$0;
        final /* synthetic */ File val$user;

        AnonymousClass3(LauncherActivity launcherActivity, File file) {
            this.val$user = file;
            this.this$0 = launcherActivity;
        }

        @Override // java.lang.Runnable
        public void run() {
            final CrashReport.Found found;
            try {
                found = CrashReport.collect(this.this$0, this.val$user);
            } catch (Exception e) {
                Log.w("GTAVCrash", "crash check: " + e);
                found = null;
            }
            this.this$0.runOnUiThread(new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.3.1
                final /* synthetic */ AnonymousClass3 this$1;

                {
                    this.this$1 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$1.this$0.crashChecking = false;
                    if (found != null && !this.this$1.this$0.isFinishing()) {
                        this.this$1.this$0.crashWaitUntil = 0L;
                        this.this$1.this$0.showCrash(found);
                    } else {
                        if (System.currentTimeMillis() >= this.this$1.this$0.crashWaitUntil || this.this$1.this$0.isFinishing()) {
                            return;
                        }
                        this.this$1.this$0.handler.postDelayed(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.3.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                AnonymousClass1.this.this$1.this$0.checkCrash();
                            }
                        }, 1000L);
                    }
                }
            });
        }
    }

    /* renamed from: com.thegwchr.fuzzy.LauncherActivity$36, reason: invalid class name */
    class AnonymousClass36 implements Runnable {
        final /* synthetic */ LauncherActivity this$0;
        final /* synthetic */ TextView val$description;
        final /* synthetic */ GtaFrontend.Row val$row;
        final /* synthetic */ List val$rows;
        final /* synthetic */ Map val$texts;

        AnonymousClass36(LauncherActivity launcherActivity, GtaFrontend.Row row, List list, Map map, TextView textView) {
            this.val$row = row;
            this.val$rows = list;
            this.val$texts = map;
            this.val$description = textView;
            this.this$0 = launcherActivity;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!this.val$row.selectedRow) {
                UiSounds.move();
            }
            for (GtaFrontend.Row row : this.val$rows) {
                row.setSelectedRow(row == this.val$row);
            }
            Map map = this.val$texts;
            String str = map != null ? (String) map.get(this.val$row) : this.this$0.settingDescription(this.val$row);
            TextView textView = this.val$description;
            if (str == null) {
                str = NSLauncherID.t(Tr.SETTINGS_NOTE);
            }
            textView.setText(str);
        }
    }

    public LauncherActivity() {
        ArrayList arrayList = new ArrayList();
        this.storyBackgrounds = arrayList;
        this.onlineBackgrounds = new ArrayList();
        this.backgrounds = arrayList;
        this.gwscState = -1;
        this.landingChrome = new ArrayList();
        this.settingRows = new ArrayList();
        this.settingKeys = new HashMap();
        this.nextBackground = new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.61
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.handler.removeCallbacks(this);
                if (LauncherActivity.this.backgrounds.isEmpty()) {
                    return;
                }
                if (LauncherActivity.this.backgrounds.size() >= 2 || LauncherActivity.this.backgroundIndex != 0) {
                    LauncherActivity launcherActivity = LauncherActivity.this;
                    launcherActivity.backgroundIndex = (launcherActivity.backgroundIndex + 1) % LauncherActivity.this.backgrounds.size();
                    final ImageView imageView = LauncherActivity.this.layers[0];
                    final ImageView imageView2 = LauncherActivity.this.layers[1];
                    imageView2.setImageBitmap((Bitmap) LauncherActivity.this.backgrounds.get(LauncherActivity.this.backgroundIndex));
                    imageView2.setScaleX(1.0f);
                    imageView2.setScaleY(1.0f);
                    AnimatorSet animatorSet = new AnimatorSet();
                    Property property = View.ALPHA;
                    animatorSet.playTogether(ObjectAnimator.ofFloat(imageView2, (Property<ImageView, Float>) property, 0.0f, 1.0f), ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) property, 1.0f, 0.0f));
                    animatorSet.setDuration(1400L);
                    animatorSet.addListener(new AnimatorListenerAdapter(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.61.1
                        final /* synthetic */ AnonymousClass61 this$1;

                        {
                            this.this$1 = this;
                        }

                        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator) {
                            LauncherActivity.this.layers[0] = imageView2;
                            LauncherActivity.this.layers[1] = imageView;
                            LauncherActivity.this.drift(imageView2);
                        }
                    });
                    animatorSet.start();
                    if (LauncherActivity.this.backgrounds.size() > 1) {
                        LauncherActivity.this.handler.postDelayed(this, 9000L);
                    }
                }
            }
        };
        this.friendsTick = new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.81
            @Override // java.lang.Runnable
            public void run() {
                if (LauncherActivity.this.signedIn()) {
                    boolean z = LauncherActivity.this.friendsOpen;
                    LauncherActivity launcherActivity = LauncherActivity.this;
                    if (z) {
                        launcherActivity.refreshFriends();
                    } else {
                        launcherActivity.refreshFriendCount();
                    }
                }
            }
        };
        this.friendsDetail = "";
        this.achievementCount = -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void accountDialog() {
        ArrayList arrayList = new ArrayList();
        final ArrayList arrayList2 = new ArrayList();
        arrayList.add(NSLauncherID.t(Tr.ACHIEVEMENTS));
        arrayList2.add(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.71
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.achievementsPage();
            }
        });
        arrayList.add(NSLauncherID.t(Tr.CHANGE_NICKNAME));
        arrayList2.add(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.72
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.nicknameDialog();
            }
        });
        arrayList.add(NSLauncherID.t(Tr.CHANGE_PASSWORD));
        arrayList2.add(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.73
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.passwordDialog();
            }
        });
        if (!this.gwsc.webUrl.isEmpty() && chosenServer().isEmpty()) {
            arrayList.add(NSLauncherID.t(Tr.OPEN_WEBSITE));
            arrayList2.add(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.74
                @Override // java.lang.Runnable
                public void run() {
                    LauncherActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(LauncherActivity.this.gwsc.webUrl)));
                }
            });
        }
        arrayList.add(NSLauncherID.t(Tr.SERVER_SETTINGS));
        arrayList2.add(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.75
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.serverDialog();
            }
        });
        arrayList.add(NSLauncherID.t(Tr.SIGN_OUT_EVERYWHERE));
        arrayList2.add(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.76
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.confirmSignOutEverywhere();
            }
        });
        dialog(this.prefs.getString("nickname", NSLauncherID.t(Tr.ACCOUNT))).setItems((String[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.77
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ((Runnable) arrayList2.get(i)).run();
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void achievementsPage() {
        Achievements.sync(this, this.gwsc, this.prefs.getInt("rockstarId", 0), new Achievements.Synced() { // from class: com.thegwchr.fuzzy.LauncherActivity.84
            @Override // com.thegwchr.fuzzy.Achievements.Synced
            public void done(SparseArray<Achievements.Unlock> sparseArray, boolean z) {
                LauncherActivity.this.achievementCount = sparseArray.size();
                LauncherActivity.this.paintAccountDetail();
                if (LauncherActivity.this.isFinishing()) {
                    return;
                }
                AchievementsPage.show(LauncherActivity.this, NSLauncherID.t(Tr.ACHIEVEMENTS), sparseArray, new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.84.1
                    @Override // java.lang.Runnable
                    public void run() {
                        LauncherActivity.this.hideSystemBars();
                    }
                });
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addFriend() {
        final String trim = this.addFriendField.getText().toString().trim();
        if (trim.isEmpty()) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("nickname", trim);
            this.gwsc.call("POST", "/friends", jSONObject, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.94
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // com.thegwchr.fuzzy.GwscClient.Callback
                public void done(JSONObject jSONObject2, String str, int i) {
                    if (i == 401) {
                        this.this$0.sessionEnded(str);
                    } else {
                        if (jSONObject2 == null) {
                            NSBanner.show(this.this$0, str, 1);
                            return;
                        }
                        this.this$0.addFriendField.setText("");
                        NSBanner.show(this.this$0, "friends".equals(jSONObject2.optString("status")) ? NSLauncherID.f(Tr.NOW_FRIENDS, trim) : NSLauncherID.f(Tr.REQUEST_SENT, trim), 0);
                        this.this$0.refreshFriends();
                    }
                }
            });
        } catch (JSONException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyServer() {
        this.gwsc.configure(serverHost(), serverSelfSigned());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void approvalNotice(String str) {
        GtaFrontend.Builder negativeButton = dialog(NSLauncherID.t(Tr.APPROVAL_PENDING)).setMessage(str).setNegativeButton(NSLauncherID.t(Tr.BACK), null);
        if (str != null && str.contains("boosty.to/holoiso")) {
            negativeButton.setPositiveButton(NSLauncherID.t(Tr.VIEW_BOOSTY), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.66
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    try {
                        LauncherActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://boosty.to/holoiso")));
                    } catch (ActivityNotFoundException unused) {
                        NSBanner.show(LauncherActivity.this, "https://boosty.to/holoiso", 1);
                    }
                }
            });
        }
        negativeButton.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void browseGameLocation(File file) {
        try {
            final File canonicalFile = file.getCanonicalFile();
            File[] listFiles = canonicalFile.listFiles();
            if (listFiles == null || !canonicalFile.isDirectory() || !canonicalFile.canRead()) {
                NSBanner.show(this, NSLauncherID.t(Tr.STORAGE_UNAVAILABLE), 1);
                return;
            }
            final ArrayList arrayList = new ArrayList();
            if (canonicalFile.getParentFile() != null) {
                arrayList.add(canonicalFile.getParentFile());
            }
            int size = arrayList.size();
            ArrayList arrayList2 = new ArrayList();
            for (File file2 : listFiles) {
                if (file2.isDirectory() && file2.canRead()) {
                    arrayList2.add(file2);
                }
            }
            Collections.sort(arrayList2, new Comparator<File>() { // from class: com.thegwchr.fuzzy.LauncherActivity.19
                @Override // java.util.Comparator
                public int compare(File file3, File file4) {
                    return String.CASE_INSENSITIVE_ORDER.compare(file3.getName(), file4.getName());
                }
            });
            arrayList.addAll(arrayList2);
            int size2 = arrayList.size();
            String[] strArr = new String[size2];
            for (int i = 0; i < size2; i++) {
                strArr[i] = i < size ? ".." : ((File) arrayList.get(i)).getName() + "/";
            }
            dialog(NSLauncherID.t(Tr.SPECIFY_DATA)).setMessage(canonicalFile.getAbsolutePath()).setItems(strArr, new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.21
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    this.this$0.browseGameLocation((File) arrayList.get(i2));
                }
            }).setPositiveButton(NSLauncherID.t(Tr.SELECT_THIS_FOLDER), new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.20
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    if (!this.this$0.hasAllFilesAccess() || !canonicalFile.isDirectory() || !canonicalFile.canRead()) {
                        NSBanner.show(this.this$0, NSLauncherID.t(Tr.DATA_UNAVAILABLE), 1);
                        return;
                    }
                    String gameLocationProblem = this.this$0.gameLocationProblem(canonicalFile);
                    if (gameLocationProblem == null) {
                        GameFolders.use(this.this$0, canonicalFile.getAbsolutePath());
                        this.this$0.locationChanged();
                    } else {
                        GtaFrontend.Builder message = this.this$0.dialog(NSLauncherID.t(Tr.GAME_LOCATION)).setMessage(gameLocationProblem);
                        String t = NSLauncherID.t(Tr.BACK);
                        final File file3 = canonicalFile;
                        message.setPositiveButton(t, new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.20.1
                            final /* synthetic */ AnonymousClass20 this$1;

                            {
                                this.this$1 = this;
                            }

                            @Override // android.content.DialogInterface.OnClickListener
                            public void onClick(DialogInterface dialogInterface2, int i3) {
                                this.this$1.this$0.browseGameLocation(file3);
                            }
                        }).show();
                    }
                }
            }).setNegativeButton(NSLauncherID.t(Tr.BACK), null).show();
        } catch (IOException unused) {
            NSBanner.show(this, NSLauncherID.t(Tr.DATA_UNAVAILABLE), 1);
        }
    }

    private View buildAccountChip() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(8.0f), dp(4.0f), dp(4.0f), dp(4.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(8388613);
        TextView text = GtaFrontend.text(this, "", 14.0f, -1, false);
        this.accountName = text;
        text.setTypeface(GtaFrontend.font(this), 1);
        this.accountDetail = GtaFrontend.text(this, "", 11.0f, TEXT_DIM, false);
        linearLayout2.addView(this.accountName);
        linearLayout2.addView(this.accountDetail);
        linearLayout.addView(linearLayout2);
        this.accountAvatar = makeAvatar(30);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(30.0f), dp(30.0f));
        layoutParams.leftMargin = dp(10.0f);
        linearLayout.addView(this.accountAvatar, layoutParams);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.14
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                boolean signedIn = LauncherActivity.this.signedIn();
                LauncherActivity launcherActivity = LauncherActivity.this;
                if (signedIn) {
                    launcherActivity.accountDialog();
                } else {
                    launcherActivity.signInPage();
                }
            }
        });
        return linearLayout;
    }

    private LinearLayout buildCustomGraphics() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        String t = NSLauncherID.t(Tr.LOW_UPPER);
        String t2 = NSLauncherID.t(Tr.NORMAL_UPPER);
        String t3 = NSLauncherID.t(Tr.HIGH_UPPER);
        String t4 = NSLauncherID.t(Tr.ULTRA_UPPER);
        String t5 = NSLauncherID.t(Tr.ON_UPPER);
        String t6 = NSLauncherID.t(Tr.OFF_UPPER);
        String[] strArr = {t, t2, t3, t4};
        final String[] strArr2 = {"0.5", "", "0.8", "1.0", "1.25", "1.5"};
        GtaFrontend.OptionRow optionRow = settingRow(NSLauncherID.t(Tr.LOD_DISTANCE), "gfx_lod", strArr2, new String[]{"×0.5", "×0.65", "×0.8", "×1.0", "×1.25", "×1.5"});
        linearLayout.addView(optionRow);
        final LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        String[] strArr3 = {"0%", "25%", "50%", "75%", "100%"};
        linearLayout2.addView(settingRow(NSLauncherID.t(Tr.EXTENDED_DISTANCE), "gfx_extendedDistance", new String[]{"", "0.25", "0.5", "0.75", "1"}, strArr3));
        linearLayout2.addView(settingRow(NSLauncherID.t(Tr.DISTANCE_SCALING), "gfx_distanceScaling", new String[]{"0", "0.25", "0.5", "0.75", ""}, strArr3));
        linearLayout2.addView(settingRow(NSLauncherID.t(Tr.POP_DENSITY), "gfx_popDensity", new String[]{"0", "0.25", "0.5", "0.75", ""}, strArr3));
        linearLayout2.addView(settingRow(NSLauncherID.t(Tr.POP_VARIETY), "gfx_popVariety", new String[]{"0", "0.2", "0.4", "0.6", "", "1"}, new String[]{"0%", "20%", "40%", "60%", "80%", "100%"}));
        linearLayout2.setVisibility(pcDistance(this.prefs.getString("gfx_lod", "")) ? 0 : 8);
        final GtaFrontend.OptionRow.Listener listener = optionRow.listener;
        optionRow.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.43
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
            public void changed(int i) {
                listener.changed(i);
                linearLayout2.setVisibility(LauncherActivity.pcDistance(strArr2[i]) ? 0 : 8);
            }
        };
        linearLayout.addView(linearLayout2);
        linearLayout.addView(nsShadowQualityRow(NSLauncherID.t(Tr.SHADOW_QUALITY), "gfx_shadows"));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.SOFT_SHADOWS), "gfx_softShadows", new String[]{"", "1", "2", "3"}, strArr));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.HIRES_SHADOWS), "gfx_hiresShadows", new String[]{"", "1"}, new String[]{t6, t5}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.LONG_SHADOWS), "gfx_longShadows", new String[]{"", "1"}, new String[]{t6, t5}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.SHADOW_DISTANCE), "gfx_shadowDistance", new String[]{"", "1.5", "2", "3"}, new String[]{"×1", "×1.5", "×2", "×3"}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.REFLECTION_QUALITY), "gfx_reflections", new String[]{"0", "1", "", "3"}, strArr));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.AMBIENT_OCCLUSION), "gfx_ssao", new String[]{"0", "1", "", "3"}, strArr));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.FXAA), "gfx_fxaa", new String[]{"0", ""}, new String[]{t6, t5}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.GRASS_QUALITY), "gfx_grass", new String[]{"0", "1", "", "3"}, strArr));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.PARTICLE_QUALITY), "gfx_particles", new String[]{"0", "1", "", "3"}, strArr));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.WATER_QUALITY), "gfx_water", new String[]{"0", ""}, new String[]{t6, t5}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.POST_FX), "gfx_postfx", new String[]{"0", "1", "2", ""}, strArr));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.MOTION_BLUR), "gfx_motionBlur", new String[]{"", "0.25", "0.5", "1"}, new String[]{t6, "25%", "50%", "100%"}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.FOG_VOLUMES), "gfx_fog", new String[]{"0", ""}, new String[]{t6, t5}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.ANISO), "gfx_aniso", new String[]{"", "2", "4", "8", "16"}, new String[]{t6, "2×", "4×", "8×", "16×"}));
        return linearLayout;
    }

    private View buildFriendsPanel() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(18.0f), dp(16.0f), dp(18.0f), dp(12.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(PANEL_SOLID);
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setStroke(dp(1.0f), 822083583);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setElevation(dp(16.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(16);
        TextView makeText = makeText(NSLauncherID.t(Tr.FRIENDS_UPPER), 15.0f, -1, true);
        this.friendsTitle = makeText;
        makeText.setLetterSpacing(0.12f);
        linearLayout2.addView(this.friendsTitle, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView makeText2 = makeText("✕", 18.0f, TEXT_DIM, false);
        makeText2.setPadding(dp(12.0f), dp(4.0f), dp(4.0f), dp(4.0f));
        makeText2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.57
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.setFriendsOpen(false);
            }
        });
        linearLayout2.addView(makeText2);
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setPadding(0, dp(12.0f), 0, dp(8.0f));
        EditText makeField = makeField(NSLauncherID.t(Tr.ADD_BY_NICKNAME), 524289);
        this.addFriendField = makeField;
        linearLayout3.addView(makeField, new LinearLayout.LayoutParams(0, dp(40.0f), 1.0f));
        Button makeButton = makeButton(NSLauncherID.t(Tr.ADD), false);
        makeButton.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.58
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.addFriend();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(64.0f), dp(40.0f));
        layoutParams.leftMargin = dp(8.0f);
        linearLayout3.addView(makeButton, layoutParams);
        linearLayout.addView(linearLayout3);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout4 = new LinearLayout(this);
        this.friendsList = linearLayout4;
        linearLayout4.setOrientation(1);
        scrollView.addView(this.friendsList);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        return linearLayout;
    }

    private LinearLayout buildOnlinePanel() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        this.signedOutPanel = linearLayout2;
        TextView makeText = makeText("", 14.0f, TEXT_DIM, false);
        this.signInHeading = makeText;
        makeText.setPadding(0, dp(2.0f), 0, dp(this.compact ? 8.0f : 12.0f));
        linearLayout2.addView(this.signInHeading);
        this.emailField = makeField(NSLauncherID.t(Tr.EMAIL), 33);
        this.passwordField = makeField(NSLauncherID.t(Tr.PASSWORD), 129);
        this.emailField.setText(this.prefs.getString("email", ""));
        EditText[] editTextArr = {this.emailField, this.passwordField};
        for (int i = 0; i < 2; i++) {
            EditText editText = editTextArr[i];
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(300.0f), dp(this.compact ? 40.0f : 44.0f));
            layoutParams.bottomMargin = dp(8.0f);
            linearLayout2.addView(editText, layoutParams);
        }
        Button makeButton = makeButton(NSLauncherID.t(Tr.SIGN_IN), true);
        this.signInButton = makeButton;
        makeButton.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.50
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.signIn();
            }
        });
        LinearLayout.LayoutParams playParams = playParams();
        playParams.topMargin = dp(4.0f);
        linearLayout2.addView(this.signInButton, playParams);
        Button makeButton2 = makeButton(NSLauncherID.t(Tr.CREATE_ACCOUNT), false);
        makeButton2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.51
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.createAccountDialog();
            }
        });
        Button makeButton3 = makeButton(NSLauncherID.t(Tr.SERVER), false);
        makeButton3.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.52
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.serverDialog();
            }
        });
        linearLayout2.addView(toolRow(makeButton2, makeButton3), new LinearLayout.LayoutParams(dp(300.0f), -2));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        this.signedInPanel = linearLayout3;
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(0, dp(4.0f), 0, dp(this.compact ? 10.0f : 16.0f));
        TextView makeAvatar = makeAvatar(46);
        this.avatarView = makeAvatar;
        linearLayout4.addView(makeAvatar);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(1);
        linearLayout5.setPadding(dp(14.0f), 0, 0, 0);
        this.nicknameView = makeText("", 20.0f, -1, true);
        this.detailView = makeText("", 12.0f, TEXT_DIM, false);
        linearLayout5.addView(this.nicknameView);
        linearLayout5.addView(this.detailView);
        linearLayout4.addView(linearLayout5);
        linearLayout3.addView(linearLayout4);
        Button makeButton4 = makeButton(NSLauncherID.t(Tr.PLAY_ONLINE), true);
        this.onlinePlayButton = makeButton4;
        makeButton4.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.53
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.startOnline();
            }
        });
        linearLayout3.addView(this.onlinePlayButton, playParams());
        Button makeButton5 = makeButton(NSLauncherID.t(Tr.FRIENDS), false);
        this.friendsButton = makeButton5;
        makeButton5.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.54
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.setFriendsOpen(!r0.friendsOpen);
            }
        });
        Button makeButton6 = makeButton(NSLauncherID.t(Tr.ACCOUNT), false);
        makeButton6.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.55
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.accountDialog();
            }
        });
        Button makeButton7 = makeButton(NSLauncherID.t(Tr.SIGN_OUT), false);
        makeButton7.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.56
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.signOut();
            }
        });
        linearLayout3.addView(toolRow(this.friendsButton, makeButton6, makeButton7), new LinearLayout.LayoutParams(dp(300.0f), -2));
        linearLayout.addView(linearLayout3);
        TextView makeStatus = makeStatus();
        this.onlineStatus = makeStatus;
        linearLayout.addView(makeStatus, statusParams());
        return linearLayout;
    }

    private LinearLayout buildSettingsPanel() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        GtaFrontend.Row addRow = NSLanguage.addRow(this, linearLayout);
        List<GtaFrontend.Row> list = this.settingRows;
        list.add(addRow);
        list.add(NSLauncherLanguage.addRow(this, linearLayout));
        GtaFrontend.Row row = new GtaFrontend.Row(this, NSLauncherID.t(Tr.GAME_LOCATION));
        row.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.37
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.chooseGameLocation();
            }
        });
        linearLayout.addView(row, fullWidthRow());
        this.settingRows.add(row);
        linearLayout.addView(GtaFrontend.sectionHeader(this, NSLauncherID.t(Tr.SECTION_DISPLAY)));
        Point point = new Point();
        getWindowManager().getDefaultDisplay().getRealSize(point);
        int max = Math.max(point.x, point.y) & (-2);
        int min = Math.min(point.x, point.y) & (-2);
        int[][] iArr = {new int[]{3, 5}, new int[]{2, 3}, new int[]{3, 4}, new int[]{5, 6}, new int[]{1, 1}};
        String[] strArr = new String[12];
        String[] strArr2 = new String[12];
        int i = 0;
        strArr[0] = "";
        strArr2[0] = NSLauncherID.t(Tr.DEFAULT_UPPER) + "  " + defaultResolution().replace('x', (char) 215);
        int i2 = 0;
        for (int i3 = 5; i2 < i3; i3 = 5) {
            StringBuilder sb = new StringBuilder();
            int[] iArr2 = iArr[i2];
            sb.append(((iArr2[i] * max) / iArr2[1]) & (-2));
            sb.append("x");
            int[] iArr3 = iArr[i2];
            sb.append(((iArr3[i] * min) / iArr3[1]) & (-2));
            String sb2 = sb.toString();
            int i4 = i2 + 1;
            strArr[i4] = sb2;
            int i5 = i;
            StringBuilder sb3 = new StringBuilder();
            sb3.append(sb2.replace('x', (char) 215));
            int[] iArr4 = iArr[i2];
            sb3.append(iArr4[i5] == iArr4[1] ? "  " + NSLauncherID.t(Tr.NATIVE) : "");
            strArr2[i4] = sb3.toString();
            i2 = i4;
            i = i5;
        }
        int i6 = i;
        strArr[6] = "640x360";
        strArr2[6] = "640×360";
        strArr[7] = "854x480";
        strArr2[7] = "854×480";
        String str = "426x240";
        strArr[8] = str;
        strArr2[8] = str;
        strArr[9] = "480x270";
        strArr2[9] = "480×270";
        strArr[10] = "568x320";
        strArr2[10] = "568×320";
        strArr[11] = "custom";
        strArr2[11] = NSLauncherID.l("CUSTOM");
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.RESOLUTION), "resolution", strArr, strArr2));
        nsResolutionRows(linearLayout);
        String[] strArr3 = Tr.ON_UPPER;
        String t = NSLauncherID.t(strArr3);
        String[] strArr4 = Tr.OFF_UPPER;
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.VSYNC), "vsync", new String[]{"", "off"}, new String[]{t, NSLauncherID.t(strArr4)}));
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.TARGET_FPS), "fpsTarget", new String[]{"30", "45", "", "90", "120", "off"}, new String[]{"30", "45", "60", "90", "120", NSLauncherID.t(Tr.UNLIMITED)}));
        View sectionHeader = GtaFrontend.sectionHeader(this, NSLauncherID.t(Tr.SECTION_PERFORMANCE));
        linearLayout.addView(sectionHeader);
        NSSettingsOrder.performance(sectionHeader);
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.THREAD_PINNING), "threadPinning2", new String[]{"", "on"}, new String[]{NSLauncherID.t(strArr4), NSLauncherID.t(strArr3)}));
        nsGameconfigRow(linearLayout);
        nsLowRamRow(linearLayout);
        List<VulkanDrivers.Driver> installed = VulkanDrivers.installed(this);
        String[] strArr5 = new String[installed.size() + 1];
        String[] strArr6 = new String[installed.size() + 1];
        strArr5[i6] = "";
        strArr6[i6] = NSLauncherID.t(Tr.SYSTEM_DRIVER);
        int i7 = i6;
        while (i7 < installed.size()) {
            int i8 = i7 + 1;
            strArr5[i8] = installed.get(i7).folder;
            strArr6[i8] = installed.get(i7).label();
            i7 = i8;
        }
        linearLayout.addView(settingRow(NSLauncherID.t(Tr.VULKAN_DRIVER), "vulkanDriver", strArr5, strArr6));
        GtaFrontend.Row row2 = new GtaFrontend.Row(this, NSLauncherID.t(Tr.IMPORT_DRIVER));
        this.driverImportRow = row2;
        row2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.38
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.pickDriver();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(2.0f);
        linearLayout.addView(row2, layoutParams);
        this.settingRows.add(row2);
        if (!installed.isEmpty()) {
            GtaFrontend.Row row3 = new GtaFrontend.Row(this, NSLauncherID.t(Tr.REMOVE_DRIVER));
            this.driverRemoveRow = row3;
            row3.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.39
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    LauncherActivity.this.removeDriverDialog();
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.bottomMargin = dp(2.0f);
            linearLayout.addView(row3, layoutParams2);
            this.settingRows.add(row3);
        }
        final LinearLayout buildCustomGraphics = buildCustomGraphics();
        NSLauncherID.t(Tr.LOW_UPPER);
        String[] strArr7 = Tr.DEFAULT_UPPER;
        NSLauncherID.t(strArr7);
        NSLauncherID.t(Tr.ULTRA_UPPER);
        GtaFrontend.OptionRow optionRow = settingRow(NSLauncherID.t(Tr.GRAPHICS_PRESET), "quality", new String[]{"low", "", "ultra", "custom", "potato"}, new String[]{NSLauncherID.l("PERFORMANCE"), NSLauncherID.l("BALANCED"), NSLauncherID.l("QUALITY"), NSLauncherID.t(Tr.CUSTOM_UPPER), "POTATO"});
        final GtaFrontend.OptionRow.Listener listener = optionRow.listener;
        optionRow.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.40
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
            public void changed(int i9) {
                listener.changed(i9);
                buildCustomGraphics.setVisibility(i9 == 3 ? 0 : 8);
            }
        };
        buildCustomGraphics.setVisibility("custom".equals(this.prefs.getString("quality", "")) ? i6 : 8);
        View sectionHeader2 = GtaFrontend.sectionHeader(this, NSLauncherID.t(Tr.SECTION_GRAPHICS));
        linearLayout.addView(sectionHeader2);
        NSSettingsOrder.graphics(sectionHeader2);
        linearLayout.addView(optionRow);
        linearLayout.addView(buildCustomGraphics);
        if (0 == 0) {
            NSLauncherID.t(Tr.TEXTURE_QUALITY);
            StringBuilder sb4 = new StringBuilder();
            sb4.append(NSLauncherID.t(strArr7));
            sb4.append("  ");
            String[] strArr8 = Tr.VERY_HIGH_UPPER;
            sb4.append(NSLauncherID.t(strArr8));
            linearLayout.addView(settingRow(NSLauncherID.l("TEXTURE QUALITY"), "textureQuality", new String[]{"", "0", "1", "2"}, new String[]{sb4.toString(), NSLauncherID.t(Tr.NORMAL_UPPER), NSLauncherID.t(Tr.HIGH_UPPER), NSLauncherID.t(strArr8)}));
        }
        NSSettingsOrder.population(this, linearLayout);
        nsPopulationRows(linearLayout);
        if (isBankRelease()) {
            linearLayout.addView(GtaFrontend.sectionHeader(this, NSLauncherID.l("Renderer diagnostics")));
            linearLayout.addView(settingRow(NSLauncherID.l("NO SUN SHADOWS"), "vkDiagNoShadowReveal", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("NO DEPTH BOUNDS"), "vkDiagNoDepthBounds", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("NO PASS MERGE"), "vkDiagNoPassMerge", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("NO RECORD PASS MERGE"), "vkDiagNoRecordMerge", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("NO REPLAY PASS MERGE"), "vkDiagNoReplayMerge", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("ALLOW ADRENO SHADOW MERGE"), "vkDiagAllowShadowMerge", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("NO RENDER PASS"), "vkDiagNoRenderPass", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("EXACT FRAMEBUFFER PASS"), "vkDiagExactFramebufferPass", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("EMULATE CLIP DISTANCE"), "vkDiagEmulateClipDistance", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("FULL BARRIERS"), "vkDiagFullBarriers", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("NO LOCAL LIGHTS"), "vkDiagNoLocalLights", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            linearLayout.addView(settingRow(NSLauncherID.l("NO AMBIENT VOLUMES"), "vkDiagNoAmbientVolumes", new String[]{"", "1"}, new String[]{"OFF", "ON"}));
            View description = GtaFrontend.description(this, NSLauncherID.l("BankRelease only. Changes the image or performance.\nTest one switch at a time; restart the game after each change."));
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(dp(this.compact ? 360.0f : 460.0f), -2);
            layoutParams3.topMargin = dp(6.0f);
            linearLayout.addView(description, layoutParams3);
        }
        NSSettingsOrder.organize(this, linearLayout);
        NSSettingsOrder.reorderRows(linearLayout, this.settingRows);
        nsResetDefaultRow(linearLayout);
        return linearLayout;
    }

    private LinearLayout buildStoryPanel() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        Button makeButton = makeButton(NSLauncherID.t(Tr.PLAY), true);
        this.playButton = makeButton;
        makeButton.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.45
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.startStory();
            }
        });
        linearLayout.addView(makeButton, playParams());
        Button makeButton2 = makeButton(NSLauncherID.t(Tr.GAME_LOCATION), false);
        makeButton2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.46
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.chooseGameLocation();
            }
        });
        linearLayout.addView(makeButton2, new LinearLayout.LayoutParams(dp(300.0f), dp(44.0f)));
        Button makeButton3 = makeButton(NSLauncherID.t(Tr.BENCHMARK), false);
        makeButton3.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.47
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.confirmBenchmark();
            }
        });
        Button makeButton4 = makeButton(NSLauncherID.t(Tr.COMMAND_LINE), false);
        makeButton4.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.48
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.editCommandLine();
            }
        });
        Button makeButton5 = makeButton(NSLauncherID.t(Tr.CLEAR_CACHE), false);
        makeButton5.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.49
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LauncherActivity.this.confirmClearCache();
            }
        });
        linearLayout.addView(toolRow(makeButton3, makeButton4, makeButton5), new LinearLayout.LayoutParams(dp(300.0f), -2));
        TextView makeStatus = makeStatus();
        this.status = makeStatus;
        linearLayout.addView(makeStatus, statusParams());
        return linearLayout;
    }

    private View buildUi() {
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-16777216);
        this.compact = getResources().getConfiguration().screenHeightDp < 600;
        loadBackgrounds(this.storyBackgrounds, "launcher/background");
        loadBackgrounds(this.onlineBackgrounds, "launcher/online/background");
        this.storyCover = loadAsset("launcher/cover.png");
        this.onlineCover = loadAsset("launcher/online/cover.png");
        List<Bitmap> arrayList = new ArrayList<>();
        this.nsSandboxBackgrounds = arrayList;
        loadBackgrounds(arrayList, "launcher/sandbox/background");
        this.nsSandboxCover = loadAsset("launcher/sandbox/cover.png");
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(this.compact ? 28.0f : 44.0f), dp(this.compact ? 10.0f : 16.0f), dp(this.compact ? 28.0f : 44.0f), dp(this.compact ? 8.0f : 14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(16);
        linearLayout2.addView(bumper("L1", new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.5
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.nsMoveTab(false);
            }
        }));
        this.onlineTab = makeTab(NSLauncherID.t(Tr.TAB_ONLINE), true);
        this.storyTab = makeTab(NSLauncherID.t(Tr.TAB_STORY), false);
        new LinearLayout.LayoutParams(-2, dp(30.0f)).leftMargin = dp(10.0f);
        TextView textView = this.onlineTab;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(30.0f));
        layoutParams.leftMargin = dp(6.0f);
        linearLayout2.addView(this.storyTab, layoutParams);
        TextView makeTab = makeTab("SANDBOX", true);
        this.nsSandboxTab = makeTab;
        makeTab.setOnClickListener(new NSSandboxClick(this));
        linearLayout2.addView(makeTab, new LinearLayout.LayoutParams(layoutParams));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.leftMargin = dp(10.0f);
        linearLayout2.addView(bumper("R1", new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.6
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.nsMoveTab(true);
            }
        }), layoutParams2);
        linearLayout2.addView(new View(this), new LinearLayout.LayoutParams(0, 1, 1.0f));
        buildAccountChip();
        this.landingChrome.add(linearLayout2);
        new LinearLayout.LayoutParams(-1, dp(this.compact ? 44.0f : 52.0f));
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.setBackgroundColor(-15658735);
        this.layers = new ImageView[2];
        int i = 0;
        while (true) {
            float f = 0.0f;
            if (i >= 2) {
                break;
            }
            ImageView imageView = new ImageView(this);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            if (i == 0) {
                f = 1.0f;
            }
            imageView.setAlpha(f);
            frameLayout2.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
            this.layers[i] = imageView;
            i++;
        }
        if (!this.storyBackgrounds.isEmpty()) {
            this.layers[0].setImageBitmap(this.storyBackgrounds.get(0));
        }
        View view = new View(this);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.BL_TR, new int[]{-536870912, 1610612736, 0}));
        frameLayout2.addView(view, new FrameLayout.LayoutParams(-1, -1));
        this.landingChrome.add(view);
        if (this.storyCover != null) {
            ImageView imageView2 = new ImageView(this);
            this.coverView = imageView2;
            imageView2.setImageBitmap(this.storyCover);
            this.coverView.setAdjustViewBounds(true);
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(dp(this.compact ? 110.0f : 150.0f), -2, 8388659);
            layoutParams3.setMargins(dp(20.0f), dp(20.0f), 0, 0);
            frameLayout2.addView(this.coverView, layoutParams3);
            this.landingChrome.add(this.coverView);
        }
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        TextView text = GtaFrontend.text(this, "", this.compact ? 22.0f : 28.0f, -1, true);
        this.heroHeading = text;
        text.setShadowLayer(dp(3.0f), 0.0f, dp(1.0f), -1073741824);
        linearLayout3.addView(this.heroHeading);
        TextView text2 = GtaFrontend.text(this, "", this.compact ? 13.0f : 15.0f, -1, false);
        this.heroBody = text2;
        text2.setLineSpacing(0.0f, 1.15f);
        this.heroBody.setMaxWidth(dp(420.0f));
        this.heroBody.setShadowLayer(dp(3.0f), 0.0f, dp(1.0f), -1073741824);
        this.heroBody.setPadding(0, dp(4.0f), 0, 0);
        linearLayout3.addView(this.heroBody);
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-2, -2, 8388691);
        layoutParams4.setMargins(dp(20.0f), 0, dp(20.0f), dp(this.compact ? 12.0f : 18.0f));
        frameLayout2.addView(linearLayout3, layoutParams4);
        this.landingChrome.add(linearLayout3);
        frameLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                LauncherActivity.this.select();
            }
        });
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams5.topMargin = dp(4.0f);
        nsReplaceLanding(frameLayout2);
        linearLayout.addView(frameLayout2, layoutParams5);
        this.landingCard = frameLayout2;
        this.landingPage = linearLayout;
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setGravity(16);
        TextView text3 = GtaFrontend.text(this, "", 13.0f, -1, false);
        this.bottomLine = text3;
        text3.setSingleLine(true);
        this.bottomLine.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout4.addView(this.bottomLine, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout4.addView(hint(NSLauncherID.t(Tr.TAB_SETTINGS), "≡", new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.8
            {
                new Handler(Looper.getMainLooper()).post(new NSExitButtonInstall(LauncherActivity.this));
            }

            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.selectSettings();
            }
        }));
        TextView hint = hint("Social Club", "Y", new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.9
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.social();
            }
        });
        this.socialHint = hint;
        linearLayout4.addView(hint);
        TextView hint2 = hint(NSLauncherID.t(Tr.PLAY_ANYWAY), "X", new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.10
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.playAnyway();
            }
        });
        this.playAnywayHint = hint2;
        hint2.setVisibility(8);
        linearLayout4.addView(this.playAnywayHint);
        linearLayout4.addView(hint(NSLauncherID.l("EXIT GAME"), "B", new NSSplitExit(this)));
        this.landingChrome.add(linearLayout4);
        linearLayout.addView(linearLayout4, new LinearLayout.LayoutParams(-1, dp(this.compact ? 44.0f : 52.0f)));
        this.landingRoot = frameLayout;
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        this.title = new TextView(this);
        this.settingsTab = new TextView(this);
        this.storyPanel = buildStoryPanel();
        this.onlinePanel = buildOnlinePanel();
        this.settingsPanel = buildSettingsPanel();
        mirror(this.status, false);
        mirror(this.onlineStatus, true);
        this.friendsPanel = buildFriendsPanel();
        FrameLayout.LayoutParams layoutParams6 = new FrameLayout.LayoutParams(dp(this.compact ? 320.0f : 360.0f), -1, 8388613);
        layoutParams6.topMargin = dp(this.compact ? 56.0f : 70.0f);
        layoutParams6.bottomMargin = dp(this.compact ? 44.0f : 58.0f);
        layoutParams6.rightMargin = dp(this.compact ? 28.0f : 44.0f);
        frameLayout.addView(this.friendsPanel, layoutParams6);
        this.friendsPanel.setVisibility(8);
        return frameLayout;
    }

    private TextView bumper(String str, final Runnable runnable) {
        TextView text = GtaFrontend.text(this, str, 10.0f, -1, false);
        text.setTypeface(GtaFrontend.font(this), 1);
        text.setGravity(17);
        text.setPadding(dp(6.0f), dp(2.0f), dp(6.0f), dp(2.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-14013910);
        gradientDrawable.setCornerRadius(dp(3.0f));
        text.setBackground(gradientDrawable);
        text.setTag("pad:" + str);
        text.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.12
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                UiSounds.move();
                runnable.run();
            }
        });
        return text;
    }

    private long cacheBytes() {
        long j = 0;
        for (String str : CACHE_DIRS) {
            j += sizeOf(new File(this.userDir, str));
        }
        return j;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkCrash() {
        if (this.crashChecking || isFinishing()) {
            return;
        }
        this.crashChecking = true;
        new Thread(new AnonymousClass3(this, this.userDir), "crash-report").start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void chooseGameLocation() {
        String str;
        File game = GameFolders.game(this);
        String gameLocationProblem = GameFolders.accessible(this) ? gameLocationProblem(game) : NSLauncherID.t(Tr.ALL_FILES_NEEDED);
        GtaFrontend.Builder dialog = dialog(NSLauncherID.t(Tr.GAME_LOCATION));
        if (gameLocationProblem == null) {
            str = game.getAbsolutePath();
        } else {
            str = game.getAbsolutePath() + "\n\n" + gameLocationProblem;
        }
        dialog.setMessage(str).setItems(new String[]{NSLauncherID.t(Tr.APPLICATION_DATA), NSLauncherID.t(Tr.SPECIFY_DATA)}, new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.16
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i == 0) {
                    GameFolders.use(LauncherActivity.this, "");
                    LauncherActivity.this.locationChanged();
                } else if (LauncherActivity.this.hasAllFilesAccess()) {
                    LauncherActivity.this.chooseStorageVolume();
                } else {
                    LauncherActivity.this.requestAllFilesAccess();
                }
            }
        }).setNegativeButton(NSLauncherID.t(Tr.BACK), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void chooseStorageVolume() {
        final ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        StorageManager storageManager = (StorageManager) getSystemService("storage");
        if (storageManager != null) {
            for (StorageVolume storageVolume : storageManager.getStorageVolumes()) {
                String state = storageVolume.getState();
                if ("mounted".equals(state) || "mounted_ro".equals(state)) {
                    File directory = storageVolume.getDirectory();
                    if (directory != null) {
                        arrayList.add(directory);
                        arrayList2.add(storageVolume.getDescription(this));
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            arrayList.add(Environment.getExternalStorageDirectory());
            arrayList2.add(NSLauncherID.t(Tr.INTERNAL_STORAGE));
        }
        dialog(NSLauncherID.t(Tr.CHOOSE_STORAGE)).setItems((String[]) arrayList2.toArray(new String[0]), new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.18
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                this.this$0.browseGameLocation((File) arrayList.get(i));
            }
        }).setNegativeButton(NSLauncherID.t(Tr.BACK), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String chosenServer() {
        String trim = this.prefs.getString("server", "").trim();
        return trim.equalsIgnoreCase(this.gwsc.defaultHost) ? "" : trim;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void confirmBenchmark() {
        dialog(NSLauncherID.t(Tr.RUN_BENCHMARK)).setMessage(NSLauncherID.f(Tr.BENCHMARK_MESSAGE, this.benchmarks)).setPositiveButton(NSLauncherID.t(Tr.RUN), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.100
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.startGame(true);
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void confirmClearCache() {
        dialog(NSLauncherID.t(Tr.CLEAR_TITLE)).setMessage(NSLauncherID.f(Tr.CLEAR_MESSAGE, Double.valueOf(cacheBytes() / 1048576.0d))).setPositiveButton(NSLauncherID.t(Tr.CLEAR), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.102
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                boolean z = true;
                for (String str : LauncherActivity.CACHE_DIRS) {
                    z &= LauncherActivity.deleteTree(new File(LauncherActivity.this.userDir, str));
                }
                NSBanner.show(LauncherActivity.this, z ? NSLauncherID.t(Tr.CACHE_CLEARED) : NSLauncherID.t(Tr.CACHE_PARTIAL), 0);
                LauncherActivity.this.refreshState();
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void confirmSignOutEverywhere() {
        dialog(NSLauncherID.t(Tr.SIGN_OUT_EVERYWHERE)).setMessage(NSLauncherID.t(Tr.SIGN_OUT_ALL_MESSAGE)).setPositiveButton(NSLauncherID.t(Tr.SIGN_OUT), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.80
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.gwsc.call("POST", "/logout-all", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.80.1
                    @Override // com.thegwchr.fuzzy.GwscClient.Callback
                    public void done(JSONObject jSONObject, String str, int i2) {
                    }
                });
                LauncherActivity.this.sessionEnded(null);
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createAccountDialog() {
        LinearLayout dialogForm = dialogForm();
        final EditText dialogField = dialogField(dialogForm, NSLauncherID.t(Tr.EMAIL), 33);
        final EditText dialogField2 = dialogField(dialogForm, NSLauncherID.t(Tr.NICKNAME_HINT), 1);
        final EditText dialogField3 = dialogField(dialogForm, NSLauncherID.t(Tr.PASSWORD_HINT), 129);
        final EditText dialogField4 = dialogField(dialogForm, NSLauncherID.t(Tr.CONFIRM_PASSWORD), 129);
        dialogField.setText(this.emailField.getText());
        final GtaFrontend.Shown show = dialog(NSLauncherID.f(Tr.CREATE_TITLE, serverName())).setView(dialogForm).setPositiveButton(NSLauncherID.t(Tr.CREATE), null).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
        show.getButton(-1).setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.68
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!dialogField3.getText().toString().equals(dialogField4.getText().toString())) {
                    NSBanner.show(this.this$0, NSLauncherID.t(Tr.PASSWORDS_MISMATCH), 0);
                    return;
                }
                final String trim = dialogField.getText().toString().trim();
                String obj = dialogField3.getText().toString();
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("email", trim).put("nickname", dialogField2.getText().toString().trim()).put("password", obj).put("client", LauncherActivity.PREFS).put(b.c(), a.c(this.this$0));
                    GwscClient gwscClient = this.this$0.gwsc;
                    final GtaFrontend.Shown shown = show;
                    gwscClient.callWithApproval("POST", "/register", jSONObject, new GwscClient.ApprovalCallback(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.68.1
                        final /* synthetic */ AnonymousClass68 this$1;

                        {
                            this.this$1 = this;
                        }

                        @Override // com.thegwchr.fuzzy.GwscClient.ApprovalCallback
                        public void done(JSONObject jSONObject2, String str, int i, boolean z) {
                            if (jSONObject2 == null) {
                                if (!z) {
                                    NSBanner.show(this.this$1.this$0, str, 1);
                                    return;
                                } else {
                                    shown.dismiss();
                                    this.this$1.this$0.approvalNotice(str);
                                    return;
                                }
                            }
                            shown.dismiss();
                            this.this$1.this$0.saveSession(jSONObject2, trim);
                            this.this$1.this$0.showAccountState();
                            this.this$1.this$0.refreshOnline();
                            LauncherActivity launcherActivity = this.this$1.this$0;
                            NSBanner.show(launcherActivity, NSLauncherID.f(Tr.WELCOME, launcherActivity.prefs.getString("nickname", "")), 0);
                        }
                    });
                } catch (JSONException unused) {
                }
            }
        });
    }

    /* JADX WARN: Code restructure failed: missing block: B:21:0x0051, code lost:
    
        continue;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean debugScriptsSelected() {
        File file;
        if (getPackageName().endsWith(".bank") && (file = this.commandLineFile) != null) {
            for (String str : readFile(file).split("\\r?\\n")) {
                for (String str2 : str.trim().split("\\s+")) {
                    if (str2.startsWith("#")) {
                        break;
                    }
                    if (str2.equalsIgnoreCase("-androidUseDebugScripts") || str2.equalsIgnoreCase("\"-androidUseDebugScripts\"")) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private String defaultResolution() {
        Point point = new Point();
        getWindowManager().getDefaultDisplay().getRealSize(point);
        int max = Math.max(point.x, point.y);
        int min = Math.min(point.x, point.y);
        if (max <= 0 || min <= 0) {
            return "";
        }
        double d = max / 2.0d;
        double d2 = min / 2.0d;
        if (d2 < 600.0d) {
            d *= 600.0d / d2;
            d2 = 600.0d;
        }
        return (((int) Math.round(d)) & (-2)) + "x" + (((int) Math.round(d2)) & (-2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean deleteTree(File file) {
        boolean z;
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            z = true;
            for (File file2 : listFiles) {
                z &= deleteTree(file2);
            }
        } else {
            z = true;
        }
        return (!file.exists() || file.delete()) && z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public GtaFrontend.Builder dialog(String str) {
        return new GtaFrontend.Builder(this, str);
    }

    private EditText dialogField(LinearLayout linearLayout, String str, int i) {
        EditText editText = new EditText(this);
        editText.setHint(str);
        editText.setInputType(i);
        editText.setSingleLine(true);
        linearLayout.addView(editText);
        return editText;
    }

    private LinearLayout dialogForm() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(20.0f), dp(8.0f), dp(20.0f), 0);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Math.round(TypedValue.applyDimension(1, f, getResources().getDisplayMetrics()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drift(ImageView imageView) {
        imageView.animate().scaleX(1.08f).scaleY(1.08f).setDuration(10000L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void editCommandLine() {
        final EditText editText = new EditText(this);
        editText.setText(readFile(this.commandLineFile));
        editText.setTypeface(Typeface.MONOSPACE);
        editText.setTextSize(14.0f);
        editText.setMinLines(5);
        editText.setGravity(8388659);
        editText.setInputType(655361);
        editText.setHint("-argument -other=value\n# a comment line");
        editText.setPadding(dp(16.0f), dp(12.0f), dp(16.0f), dp(12.0f));
        dialog(NSLauncherID.t(Tr.COMMAND_LINE)).setMessage(NSLauncherID.t(Tr.COMMAND_LINE_MESSAGE)).setView(editText).setPositiveButton(NSLauncherID.t(Tr.SAVE), new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.101
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                String obj = editText.getText().toString();
                boolean writeFile = obj.trim().isEmpty() ? !this.this$0.commandLineFile.exists() || this.this$0.commandLineFile.delete() : LauncherActivity.writeFile(this.this$0.commandLineFile, obj);
                LauncherActivity launcherActivity = this.this$0;
                NSBanner.show(launcherActivity, writeFile ? NSLauncherID.t(Tr.SAVED) : NSLauncherID.f(Tr.SAVE_FAILED, launcherActivity.commandLineFile), 0);
                this.this$0.refreshState();
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    private void explainOnline() {
        if (this.gwscState != 0) {
            signInPage();
        } else {
            dialog("GTA Online").setMessage(ReleaseCheck.online(this) ? NSLauncherID.f(Tr.CANT_REACH, serverName(), serverHost()) : NSLauncherID.t(Tr.NO_INTERNET)).setNegativeButton(NSLauncherID.t(Tr.BACK), null).show();
        }
    }

    private static String firstLine(CharSequence charSequence) {
        String charSequence2 = charSequence == null ? "" : charSequence.toString();
        int indexOf = charSequence2.indexOf(10);
        return indexOf < 0 ? charSequence2 : charSequence2.substring(0, indexOf);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void friendAchievements(int i, final String str) {
        this.gwsc.call("GET", "/users/" + i + "/achievements", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.85
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str2, int i2) {
                if (jSONObject == null) {
                    NSBanner.show(this.this$0, str2, 1);
                    return;
                }
                if (this.this$0.isFinishing()) {
                    return;
                }
                AchievementsPage.show(this.this$0, str + "  •  " + NSLauncherID.t(Tr.ACHIEVEMENTS), Achievements.parse(jSONObject), new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.85.1
                    @Override // java.lang.Runnable
                    public void run() {
                        AnonymousClass85.this.this$0.hideSystemBars();
                    }
                });
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void friendAction(String str, String str2, final String str3) {
        this.gwsc.call(str, str2, null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.93
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str4, int i) {
                if (i == 401) {
                    this.this$0.sessionEnded(str4);
                    return;
                }
                LauncherActivity launcherActivity = this.this$0;
                if (jSONObject != null) {
                    str4 = str3;
                }
                NSBanner.show(launcherActivity, str4, 0);
                this.this$0.refreshFriends();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public View friendRow(JSONObject jSONObject, int i) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, dp(7.0f), 0, dp(7.0f));
        final String optString = jSONObject.optString("nickname");
        final int optInt = jSONObject.optInt("rockstarId");
        TextView makeAvatar = makeAvatar(34);
        paintAvatar(makeAvatar, optString, false);
        linearLayout.addView(makeAvatar);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(12.0f), 0, dp(8.0f), 0);
        linearLayout2.addView(makeText(optString, 15.0f, -1, true));
        boolean optBoolean = jSONObject.optBoolean("online");
        StringBuilder sb = new StringBuilder();
        sb.append(optBoolean ? "● " : "○ ");
        sb.append(seenText(jSONObject));
        linearLayout2.addView(makeText(sb.toString(), 12.0f, optBoolean ? GREEN : TEXT_DIM, false));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (i == 1) {
            linearLayout.addView(smallButton(NSLauncherID.t(Tr.ACCEPT), true, new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.87
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.friendAction("POST", "/friends/" + optInt + "/accept", NSLauncherID.f(Tr.NOW_FRIENDS, optString));
                }
            }));
            linearLayout.addView(smallButton(NSLauncherID.t(Tr.DECLINE), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.88
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.friendAction("DELETE", "/friends/" + optInt, NSLauncherID.t(Tr.DECLINED));
                }
            }));
            return linearLayout;
        }
        if (i == 2) {
            linearLayout.addView(smallButton(NSLauncherID.t(Tr.CANCEL), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.89
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.friendAction("DELETE", "/friends/" + optInt, NSLauncherID.t(Tr.CANCELLED));
                }
            }));
            return linearLayout;
        }
        linearLayout.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.90
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                this.this$0.friendAchievements(optInt, optString);
            }
        });
        linearLayout.setOnLongClickListener(new View.OnLongClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.91
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnLongClickListener
            public boolean onLongClick(View view) {
                GtaFrontend.Builder dialog = this.this$0.dialog(NSLauncherID.f(Tr.REMOVE_TITLE, optString));
                String t = NSLauncherID.t(Tr.REMOVE);
                final int i2 = optInt;
                final String str = optString;
                dialog.setPositiveButton(t, new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.91.1
                    final /* synthetic */ AnonymousClass91 this$1;

                    {
                        this.this$1 = this;
                    }

                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        this.this$1.this$0.friendAction("DELETE", "/friends/" + i2, NSLauncherID.f(Tr.REMOVED, str));
                    }
                }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
                return true;
            }
        });
        return linearLayout;
    }

    private LinearLayout.LayoutParams fullWidthRow() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(2.0f);
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String gameLocationProblem(File file) {
        if (LocalGameData.pathTooLong(file)) {
            return NSLauncherID.t(Tr.DATA_PATH_TOO_LONG);
        }
        List<String> missing = LocalGameData.missing(file);
        if (missing.isEmpty()) {
            return null;
        }
        return NSLauncherID.t(Tr.DATA_MISSING_ITEMS) + "\n\n" + TextUtils.join("\n", missing);
    }

    private boolean gameProcessRunning() {
        ActivityManager activityManager = (ActivityManager) getSystemService("activity");
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = activityManager == null ? null : activityManager.getRunningAppProcesses();
        if (runningAppProcesses == null) {
            return false;
        }
        Iterator<ActivityManager.RunningAppProcessInfo> it = runningAppProcesses.iterator();
        while (it.hasNext()) {
            if ((getPackageName() + ":game").equals(it.next().processName)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean hasAllFilesAccess() {
        return Environment.isExternalStorageManager();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideSystemBars() {
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    private TextView hint(String str, String str2, final Runnable runnable) {
        TextView textView = new TextView(this);
        textView.setText(str);
        GtaFrontend.stylePill(textView, str2);
        textView.setTextSize(GtaFrontend.uiScale(this) * 15.0f);
        final boolean equals = "B".equals(str2);
        textView.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.13
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (equals) {
                    UiSounds.back();
                } else {
                    UiSounds.accept();
                }
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(10.0f);
        textView.setLayoutParams(layoutParams);
        return textView;
    }

    private boolean isBankRelease() {
        return "com.thegwchr.fuzzy.bank".equals(getPackageName());
    }

    private boolean isLowRamOptimized() {
        String string = this.prefs.getString("low_ram_optimizer", "");
        if ("on".equals(string)) {
            return true;
        }
        if ("off".equals(string)) {
            return false;
        }
        return lowRam();
    }

    private String lastBenchmark() {
        File[] listFiles = this.benchmarks.listFiles();
        if (listFiles == null) {
            return null;
        }
        File file = null;
        for (File file2 : listFiles) {
            if (file2.getName().startsWith("Benchmark-") && (file == null || file2.lastModified() > file.lastModified())) {
                file = file2;
            }
        }
        if (file == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        String[] split = readFile(file).split("\n");
        boolean z = false;
        for (String str : split) {
            if (str.startsWith("Frames Per Second")) {
                z = true;
            } else if (!z) {
                continue;
            } else {
                if (!str.startsWith("Pass")) {
                    break;
                }
                String[] split2 = str.split(",");
                if (split2.length >= 4) {
                    try {
                        double parseDouble = Double.parseDouble(split2[3].trim());
                        if (sb.length() > 0) {
                            sb.append(" / ");
                        }
                        sb.append(String.format("%.1f", Double.valueOf(parseDouble)));
                    } catch (NumberFormatException unused) {
                    }
                }
            }
        }
        if (sb.length() == 0) {
            return null;
        }
        return NSLauncherID.f(Tr.LAST_BENCHMARK, sb);
    }

    private Bitmap loadAsset(String str) {
        try {
            InputStream open = getAssets().open(str);
            try {
                Bitmap decodeStream = BitmapFactory.decodeStream(open);
                if (open != null) {
                    open.close();
                }
                return decodeStream;
            } finally {
            }
        } catch (IOException unused) {
            return null;
        }
    }

    private void loadBackgrounds(List<Bitmap> list, String str) {
        for (int i = 1; i <= 8; i++) {
            Bitmap loadAsset = loadAsset(str + i + ".jpg");
            if (loadAsset == null) {
                loadAsset = loadAsset(str + i + ".png");
            }
            if (loadAsset == null) {
                return;
            }
            list.add(loadAsset);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void locationChanged() {
        this.gameDir = GameFolders.game(this);
        refreshState();
        paintLanding();
    }

    private boolean lowRam() {
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ActivityManager activityManager = (ActivityManager) getSystemService("activity");
        if (activityManager == null) {
            return false;
        }
        activityManager.getMemoryInfo(memoryInfo);
        long j = memoryInfo.totalMem;
        return j > 0 && j < 9961472000L;
    }

    private TextView makeAvatar(int i) {
        TextView textView = new TextView(this);
        textView.setGravity(17);
        textView.setTextColor(-16777216);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        float f = i;
        textView.setTextSize(0.42f * f);
        textView.setLayoutParams(new LinearLayout.LayoutParams(dp(f), dp(f)));
        return textView;
    }

    private Button makeButton(String str, boolean z) {
        Button button = new Button(this);
        button.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.60
            @Override // android.view.View.OnFocusChangeListener
            public void onFocusChange(View view, boolean z2) {
                if (!z2 || view.isInTouchMode()) {
                    return;
                }
                UiSounds.move();
            }
        });
        button.setText(str);
        button.setAllCaps(z);
        button.setTextColor(z ? -16777216 : -1);
        button.setTypeface(GtaFrontend.font(this), z ? 1 : 0);
        button.setTextSize(z ? 22.0f : 14.0f);
        if (z) {
            button.setTextScaleX(0.86f);
        }
        button.setStateListAnimator(null);
        button.setPadding(dp(8.0f), 0, dp(8.0f), 0);
        if (!z) {
            button.setMaxLines(1);
            button.setAutoSizeTextTypeUniformWithConfiguration(9, 13, 1, 2);
        }
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, new ColorDrawable(z ? -3092272 : -1));
        stateListDrawable.addState(new int[]{R.attr.state_focused}, new ColorDrawable(z ? TEXT_DIM : -1));
        stateListDrawable.addState(new int[0], new ColorDrawable(z ? -1 : PANEL));
        button.setBackground(stateListDrawable);
        if (!z) {
            button.setTextColor(new ColorStateList(new int[][]{new int[]{R.attr.state_pressed}, new int[]{R.attr.state_focused}, new int[0]}, new int[]{-16777216, -16777216, -1}));
        }
        return button;
    }

    private CheckBox makeCheckBox(String str, boolean z) {
        CheckBox checkBox = new CheckBox(this);
        checkBox.setText(str);
        checkBox.setChecked(z);
        checkBox.setTextColor(-1);
        checkBox.setTextSize(13.0f);
        checkBox.setTypeface(GtaFrontend.font(this));
        checkBox.setButtonTintList(ColorStateList.valueOf(-1));
        return checkBox;
    }

    private EditText makeField(String str, int i) {
        EditText editText = new EditText(this);
        editText.setHint(str);
        editText.setInputType(i);
        editText.setSingleLine(true);
        editText.setTextColor(-1);
        editText.setHintTextColor(-8355712);
        editText.setTextSize(14.0f);
        editText.setTypeface(GtaFrontend.font(this));
        editText.setPadding(dp(12.0f), 0, dp(12.0f), 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-16119286);
        gradientDrawable.setStroke(dp(1.0f), -2130706433);
        editText.setBackground(gradientDrawable);
        return editText;
    }

    private TextView makeStatus() {
        TextView textView = new TextView(this);
        textView.setTextColor(TEXT_DIM);
        textView.setTextSize(12.0f);
        textView.setLineSpacing(0.0f, 1.25f);
        textView.setPadding(0, dp(this.compact ? 14.0f : 22.0f), 0, 0);
        return textView;
    }

    private TextView makeTab(String str, final boolean z) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTypeface(GtaFrontend.font(this));
        textView.setAllCaps(true);
        textView.setTextSize(15.0f);
        textView.setPadding(dp(12.0f), 0, dp(12.0f), 0);
        textView.setGravity(17);
        textView.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.59
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                UiSounds.move();
                this.this$0.selectTab(z);
            }
        });
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView makeText(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(GtaFrontend.font(this), z ? 1 : 0);
        return textView;
    }

    private void mirror(TextView textView, final boolean z) {
        textView.addTextChangedListener(new TextWatcher(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.15
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                if (this.this$0.online == z) {
                    this.this$0.paintLanding();
                }
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void nicknameDialog() {
        LinearLayout dialogForm = dialogForm();
        final EditText dialogField = dialogField(dialogForm, NSLauncherID.t(Tr.NICKNAME_HINT), 1);
        dialogField.setText(this.prefs.getString("nickname", ""));
        dialog(NSLauncherID.t(Tr.CHANGE_NICKNAME)).setMessage(NSLauncherID.t(Tr.NICKNAME_MESSAGE)).setView(dialogForm).setPositiveButton(NSLauncherID.t(Tr.SAVE), new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.78
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("nickname", dialogField.getText().toString().trim());
                    this.this$0.gwsc.call("PATCH", "/me", jSONObject, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.78.1
                        @Override // com.thegwchr.fuzzy.GwscClient.Callback
                        public void done(JSONObject jSONObject2, String str, int i2) {
                            if (i2 == 401) {
                                AnonymousClass78.this.this$0.sessionEnded(str);
                                return;
                            }
                            if (jSONObject2 == null) {
                                NSBanner.show(AnonymousClass78.this.this$0, str, 1);
                                return;
                            }
                            JSONObject jSONObject3 = new JSONObject();
                            try {
                                jSONObject3.put("profile", jSONObject2);
                            } catch (JSONException unused) {
                            }
                            AnonymousClass78.this.this$0.saveSession(jSONObject3, null);
                            AnonymousClass78.this.this$0.showAccountState();
                            NSBanner.show(AnonymousClass78.this.this$0, NSLauncherID.t(Tr.NICKNAME_SAVED), 0);
                        }
                    });
                } catch (JSONException unused) {
                }
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    /* JADX WARN: Code restructure failed: missing block: B:54:0x00a9, code lost:
    
        if (r2.isEmpty() != false) goto L48;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void nsApplyTab(boolean z) {
        List<Bitmap> list;
        Bitmap bitmap;
        boolean z2 = this.online || this.title.getText().length() == 0;
        this.online = false;
        this.prefs.edit().putBoolean("online", false).apply();
        paintTab(this.storyTab, !false);
        paintTab(this.onlineTab, false);
        this.title.setText(0 != 0 ? "Grand Theft Auto Online" : "Grand Theft Auto V");
        this.storyPanel.setVisibility(0 != 0 ? 8 : 0);
        this.onlinePanel.setVisibility(0 != 0 ? 0 : 8);
        if (z2) {
            View view = 0 != 0 ? this.onlinePanel : this.storyPanel;
            view.setAlpha(0.0f);
            view.animate().alpha(1.0f).setDuration(160L).start();
        }
        ImageView imageView = this.coverView;
        if (imageView != null) {
            if ((0 == 0 || (bitmap = this.onlineCover) == null) && (!this.nsSandboxSelected || (bitmap = this.nsSandboxCover) == null)) {
                bitmap = this.storyCover;
            }
            if (bitmap != null) {
                imageView.setImageBitmap(bitmap);
                nsSizeCover(imageView);
            }
        }
        if (0 == 0 || this.onlineBackgrounds.isEmpty()) {
            if (this.nsSandboxSelected) {
                list = this.nsSandboxBackgrounds;
            }
            list = this.storyBackgrounds;
        } else {
            list = this.onlineBackgrounds;
        }
        if (list != this.backgrounds) {
            this.backgrounds = list;
            this.backgroundIndex = 0;
        }
        this.friendsPanel.setVisibility((this.friendsOpen && signedIn()) ? 0 : 8);
        paintLanding();
        if (0 != 0) {
            refreshOnline();
        }
        LauncherMusic.play(this);
    }

    private void nsAutoResetRow(LinearLayout linearLayout) {
        GtaFrontend.Row row = new GtaFrontend.Row(this, NSLauncherID.l("Reset Auto Driver"));
        row.setOnClickListener(new NSAutoResetClick(this));
        linearLayout.addView(row, fullWidthRow());
    }

    private void nsGameconfigRow(LinearLayout linearLayout) {
        linearLayout.addView(settingRow(NSLauncherID.l("GAMECONFIG PROFILE (SANDBOX)"), "ns_gameconfig_profile", new String[]{"default", "balanced", "custom_ns", "balanced_plus", "extreme"}, new String[]{"Default (Update RPF)", NSLauncherID.l("Balanced"), "Custom NS", NSLauncherID.l("Balanced Plus"), NSLauncherID.l("Extreme")}));
    }

    private void nsLowRamRow(LinearLayout linearLayout) {
        linearLayout.addView(settingRow(NSLauncherID.l("RAM OPTIMIZER"), "low_ram_optimizer", new String[]{"", "on", "off"}, new String[]{"AUTO", "ON", "OFF"}));
    }

    private void nsPaintTabs() {
        paintTab(this.nsSandboxTab, this.nsSandboxSelected);
        paintTab(this.storyTab, !(r1 | this.online));
    }

    private void nsPassAspect(Intent intent) {
        intent.putExtra("ns_aspect", this.prefs.getString("ns_aspect", ""));
    }

    private void nsPassPopulation(Intent intent) {
        SharedPreferences sharedPreferences = this.prefs;
        intent.putExtra("ns_ped_density", sharedPreferences.getString("ns_ped_density", ""));
        intent.putExtra("ns_vehicle_density", sharedPreferences.getString("ns_vehicle_density", ""));
    }

    private void nsPopulationRows(LinearLayout linearLayout) {
        String[] strArr = {"", "0", "1", "2", "3"};
        String[] strArr2 = {"DEFAULT", "OFF", NSLauncherID.l("LOW (25%)"), NSLauncherID.l("MEDIUM (50%)"), NSLauncherID.l("HIGH (100%)")};
        linearLayout.addView(settingRow(NSLauncherID.l("PEDESTRIAN DENSITY"), "ns_ped_density", strArr, strArr2));
        linearLayout.addView(settingRow(NSLauncherID.l("VEHICLE DENSITY"), "ns_vehicle_density", strArr, strArr2));
    }

    private void nsReplaceLanding(FrameLayout frameLayout) {
        frameLayout.removeAllViews();
        frameLayout.addView(new NSSplitLanding(this, this.storyBackgrounds, this.nsSandboxBackgrounds), new FrameLayout.LayoutParams(-1, -1));
    }

    private void nsResetDefaultRow(LinearLayout linearLayout) {
        GtaFrontend.Row row = new GtaFrontend.Row(this, NSLauncherID.l("RESET DEFAULT"));
        row.setTag("ns_r4_reset");
        row.setOnClickListener(new NSResetDefaultClick(this));
        linearLayout.addView(row, fullWidthRow());
        this.settingRows.add(row);
    }

    private void nsResolutionRows(LinearLayout linearLayout) {
        linearLayout.addView(settingRow(NSLauncherID.l("RENDER SCALE"), "ns_render_scale", new String[]{"", "40", "50", "60", "75", "85", "100"}, new String[]{NSLauncherID.l("Use resolution"), "40%", "50%", "60%", "75%", "85%", "100%"}));
        linearLayout.addView(settingRow(NSLauncherID.l("ASPECT RATIO"), "ns_aspect", new String[]{"", "16:9", "18:9", "20:9", "4:3"}, new String[]{"Auto", "16:9", "18:9", "20:9", "4:3"}));
        GtaFrontend.Row row = new GtaFrontend.Row(this, NSLauncherID.l("CUSTOM RESOLUTION"));
        row.setOnClickListener(new NSResolutionDialog(this, this.prefs));
        linearLayout.addView(row, fullWidthRow());
    }

    private String nsResolveResolution(String str) {
        int parseInt;
        try {
            SharedPreferences sharedPreferences = this.prefs;
            if (!"custom".equals(str) || (str = NSResolutionSave.normalize(sharedPreferences.getString("ns_custom_res", "1280x720"))) != null) {
                String[] split = str.split("x");
                int parseInt2 = Integer.parseInt(split[0]);
                int parseInt3 = Integer.parseInt(split[1]);
                String string = sharedPreferences.getString("ns_render_scale", "");
                if (!string.isEmpty() && (parseInt = Integer.parseInt(string)) >= 40 && parseInt <= 100) {
                    parseInt2 = (parseInt2 * parseInt) / 100;
                    parseInt3 = (parseInt3 * parseInt) / 100;
                }
                int i = parseInt2 & (-2);
                int i2 = parseInt3 & (-2);
                if (i > 0 && i2 > 0) {
                    return i + "x" + i2;
                }
            }
        } catch (Exception e) {
        }
        return defaultResolution();
    }

    private GtaFrontend.OptionRow nsShadowQualityRow(String str, String str2) {
        return settingRow(str, str2, new String[]{"", "0", "1", "2", "3"}, new String[]{NSLauncherID.t(Tr.DEFAULT_UPPER), NSLauncherID.t(Tr.OFF_UPPER), NSLauncherID.t(Tr.LOW_UPPER), NSLauncherID.t(Tr.NORMAL_UPPER), NSLauncherID.t(Tr.HIGH_UPPER)});
    }

    private void nsSizeCover(ImageView imageView) {
        float f;
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) imageView.getLayoutParams();
        boolean z = this.compact;
        float f2 = 20.0f;
        if (this.nsSandboxSelected) {
            f = 150.0f;
            f2 = 20.0f;
            if (z) {
                f = 110.0f;
                f2 = 20.0f;
            }
        } else {
            f = 150.0f;
            if (z) {
                f = 110.0f;
            }
        }
        int dp = dp(f);
        int dp2 = dp(f2);
        if (((ViewGroup.LayoutParams) layoutParams).width == dp) {
            return;
        }
        ((ViewGroup.LayoutParams) layoutParams).width = dp;
        ((ViewGroup.MarginLayoutParams) layoutParams).leftMargin = dp2;
        imageView.setLayoutParams(layoutParams);
    }

    private boolean officialBuildAllowed() {
        if (a.a(this).a) {
            return true;
        }
        TextView text = GtaFrontend.text(this, "t.me/thegooneralwheelchair", 19.0f, -1, false);
        text.setGravity(17);
        text.setPaintFlags(text.getPaintFlags() | 8);
        text.setPadding(0, dp(12.0f), 0, dp(12.0f));
        text.setFocusable(true);
        text.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.64
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    Intent makeMainSelectorActivity = Intent.makeMainSelectorActivity("android.intent.action.MAIN", "android.intent.category.APP_BROWSER");
                    makeMainSelectorActivity.setData(Uri.parse("https://t.me/thegooneralwheelchair"));
                    LauncherActivity.this.startActivity(makeMainSelectorActivity);
                } catch (ActivityNotFoundException unused) {
                    NSBanner.show(LauncherActivity.this, NSLauncherID.t(Tr.BROWSER_UNAVAILABLE), 1);
                }
            }
        });
        dialog(NSLauncherID.t(Tr.BUILD_WARNING_TITLE)).setMessage(NSLauncherID.t(Tr.BUILD_WARNING_BODY)).setView(text).setPositiveButton(NSLauncherID.t(Tr.DONE), null).show();
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean onlineAvailable() {
        return signedIn() && this.gwscState != 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String onlineWorkarounds() {
        return this.prefs.getBoolean("workarounds", true) ? " -netMpSkipCloudFileRequirements -netGameTransactionsNoToken -netshoptransactionnull -nocatalog -networkAssetIgnoreAll -netSessionIgnoreAssets -netSessionIgnoreDataHash" : "";
    }

    private void paintAccountChip() {
        if (this.accountName == null) {
            return;
        }
        if (signedIn()) {
            String string = this.prefs.getString("nickname", "");
            this.accountName.setText(string);
            paintAvatar(this.accountAvatar, string, false);
            if (this.accountDetail.getText().length() == 0) {
                this.accountDetail.setText(serverName());
                return;
            }
            return;
        }
        this.accountName.setText(NSLauncherID.t(Tr.SIGN_IN));
        this.accountDetail.setText(serverName());
        this.accountAvatar.setText("?");
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-14013910);
        gradientDrawable.setStroke(dp(1.0f), -2130706433);
        this.accountAvatar.setBackground(gradientDrawable);
        this.accountAvatar.setTextColor(-1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintAccountDetail() {
        String str;
        if (this.accountDetail == null || !signedIn()) {
            return;
        }
        String str2 = "";
        if (this.achievementCount < 0) {
            str = "";
        } else {
            str = "★ " + this.achievementCount + "/" + Math.max(Achievements.count(this), 77);
        }
        StringBuilder sb = new StringBuilder();
        sb.append(this.friendsDetail);
        if (!this.friendsDetail.isEmpty() && !str.isEmpty()) {
            str2 = "   ";
        }
        sb.append(str2);
        sb.append(str);
        String sb2 = sb.toString();
        if (sb2.isEmpty()) {
            return;
        }
        this.accountDetail.setText(sb2);
    }

    private void paintAvatar(TextView textView, String str, boolean z) {
        int i = 0;
        for (int i2 = 0; i2 < str.length(); i2++) {
            i = (i * 31) + str.charAt(i2);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(Color.HSVToColor(new float[]{((i % 360) + 360) % 360, 0.55f, 0.95f}));
        if (z) {
            gradientDrawable.setStroke(dp(2.0f), -13799751);
        }
        textView.setBackground(gradientDrawable);
        textView.setText(str.isEmpty() ? "?" : str.substring(0, 1).toUpperCase(Locale.ROOT));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintLanding() {
        CharSequence text;
        if (this.heroHeading == null) {
            return;
        }
        nsPaintTabs();
        paintOnlineTab();
        this.playAnywayHint.setVisibility(8);
        if (!LocalGameData.ready(this)) {
            this.heroHeading.setText(NSLauncherID.t(Tr.GAME_LOCATION));
            this.heroBody.setText(NSLauncherID.t(Tr.DATA_UNAVAILABLE));
            this.bottomLine.setText(NSLauncherID.t(Tr.SELECT));
            paintAccountChip();
            return;
        }
        if (this.online) {
            this.heroHeading.setText(NSLauncherID.t(Tr.PLAY_ONLINE));
            TextView textView = this.heroBody;
            if (signedIn()) {
                text = this.prefs.getString("nickname", "") + "  •  " + serverName();
            } else {
                text = this.signInHeading.getText();
            }
            textView.setText(text);
            this.bottomLine.setText(firstLine(this.onlineStatus.getText()));
            this.socialHint.setVisibility(0);
        } else {
            this.heroHeading.setText(this.nsSandboxSelected ? "SANDBOX" : NSLauncherID.l("STORY MODE"));
            this.heroBody.setText(this.nsSandboxSelected ? NSLauncherID.l("Explore Los Santos freely with a 100% save, full trainer features, and support for custom mods.") : NSLauncherID.l("Play the original campaign, complete missions, and continue your story progress with mods disabled."));
            this.bottomLine.setText(firstLine(this.status.getText()));
            this.socialHint.setVisibility(signedIn() ? 0 : 8);
        }
        paintAccountChip();
    }

    private void paintOnlineTab() {
        TextView textView = this.onlineTab;
        if (textView == null) {
            return;
        }
        textView.setAlpha(onlineAvailable() ? 1.0f : 0.35f);
        if (!this.online || onlineAvailable()) {
            return;
        }
        this.handler.post(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.23
            @Override // java.lang.Runnable
            public void run() {
                if (!LauncherActivity.this.online || LauncherActivity.this.onlineAvailable()) {
                    return;
                }
                LauncherActivity.this.selectTab(false);
            }
        });
    }

    private void paintTab(TextView textView, boolean z) {
        textView.setTextColor(z ? -16777216 : -1);
        textView.setBackgroundColor(z ? -1 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void passwordDialog() {
        LinearLayout dialogForm = dialogForm();
        final EditText dialogField = dialogField(dialogForm, NSLauncherID.t(Tr.CURRENT_PASSWORD), 129);
        final EditText dialogField2 = dialogField(dialogForm, NSLauncherID.t(Tr.NEW_PASSWORD), 129);
        final EditText dialogField3 = dialogField(dialogForm, NSLauncherID.t(Tr.CONFIRM_NEW), 129);
        dialog(NSLauncherID.t(Tr.CHANGE_PASSWORD)).setMessage(NSLauncherID.t(Tr.PASSWORD_MESSAGE)).setView(dialogForm).setPositiveButton(NSLauncherID.t(Tr.CHANGE), new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.79
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                String obj = dialogField2.getText().toString();
                if (!obj.equals(dialogField3.getText().toString())) {
                    NSBanner.show(this.this$0, NSLauncherID.t(Tr.NEW_MISMATCH), 0);
                    return;
                }
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("current", dialogField.getText().toString()).put("next", obj);
                    this.this$0.gwsc.call("POST", "/me/password", jSONObject, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.79.1
                        @Override // com.thegwchr.fuzzy.GwscClient.Callback
                        public void done(JSONObject jSONObject2, String str, int i2) {
                            if (jSONObject2 == null) {
                                NSBanner.show(AnonymousClass79.this.this$0, str, 1);
                            } else {
                                NSBanner.show(AnonymousClass79.this.this$0, NSLauncherID.t(Tr.PASSWORD_CHANGED), 0);
                            }
                        }
                    });
                } catch (JSONException unused) {
                }
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean pcDistance(String str) {
        try {
            if (!str.isEmpty()) {
                if (Float.parseFloat(str) >= 1.0f) {
                    return true;
                }
            }
        } catch (NumberFormatException unused) {
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickDriver() {
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        intent.putExtra("android.intent.extra.MIME_TYPES", new String[]{"application/zip", "application/x-zip-compressed", "application/octet-stream"});
        startActivityForResult(intent, REQUEST_DRIVER);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playAnyway() {
        if (!LocalGameData.ready(this)) {
            chooseGameLocation();
            return;
        }
        if (!this.online) {
            startStory();
        } else if (signedIn()) {
            startOnline();
        } else {
            signInPage();
        }
    }

    private LinearLayout.LayoutParams playParams() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(300.0f), dp(this.compact ? 56.0f : 64.0f));
        layoutParams.bottomMargin = dp(this.compact ? 10.0f : 14.0f);
        return layoutParams;
    }

    private static String readFile(File file) {
        if (!file.isFile()) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        bufferedReader.close();
                        return sb.toString();
                    }
                    sb.append(readLine);
                    sb.append('\n');
                } finally {
                }
            }
        } catch (IOException unused) {
            return "";
        }
    }

    private void refreshAchievements() {
        if (signedIn()) {
            Achievements.sync(this, this.gwsc, this.prefs.getInt("rockstarId", 0), new Achievements.Synced() { // from class: com.thegwchr.fuzzy.LauncherActivity.83
                @Override // com.thegwchr.fuzzy.Achievements.Synced
                public void done(SparseArray<Achievements.Unlock> sparseArray, boolean z) {
                    LauncherActivity.this.achievementCount = sparseArray.size();
                    LauncherActivity.this.paintAccountDetail();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshFriendCount() {
        this.gwsc.call("GET", "/friends", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.82
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                if (i == 401) {
                    LauncherActivity.this.sessionEnded(str);
                    return;
                }
                if (jSONObject != null) {
                    LauncherActivity.this.showFriendCount(jSONObject);
                }
                LauncherActivity.this.handler.removeCallbacks(LauncherActivity.this.friendsTick);
                LauncherActivity.this.handler.postDelayed(LauncherActivity.this.friendsTick, 30000L);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshFriends() {
        this.gwsc.call("GET", "/friends", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.86
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                if (i == 401) {
                    LauncherActivity.this.sessionEnded(str);
                    return;
                }
                LauncherActivity.this.handler.removeCallbacks(LauncherActivity.this.friendsTick);
                LauncherActivity.this.handler.postDelayed(LauncherActivity.this.friendsTick, 30000L);
                LauncherActivity.this.friendsList.removeAllViews();
                if (jSONObject == null) {
                    LauncherActivity.this.friendsList.addView(LauncherActivity.this.makeText(str, 13.0f, LauncherActivity.TEXT_DIM, false));
                    return;
                }
                LauncherActivity.this.showFriendCount(jSONObject);
                JSONArray optJSONArray = jSONObject.optJSONArray("incoming");
                JSONArray optJSONArray2 = jSONObject.optJSONArray("friends");
                JSONArray optJSONArray3 = jSONObject.optJSONArray("outgoing");
                int i2 = 0;
                for (int i3 = 0; optJSONArray2 != null && i3 < optJSONArray2.length(); i3++) {
                    if (optJSONArray2.optJSONObject(i3).optBoolean("online")) {
                        i2++;
                    }
                }
                TextView textView = LauncherActivity.this.friendsTitle;
                StringBuilder sb = new StringBuilder();
                sb.append(NSLauncherID.t(Tr.FRIENDS_UPPER));
                sb.append("  ");
                sb.append(i2);
                sb.append("/");
                sb.append(optJSONArray2 == null ? 0 : optJSONArray2.length());
                textView.setText(sb.toString());
                if (optJSONArray != null && optJSONArray.length() > 0) {
                    LauncherActivity.this.friendsList.addView(LauncherActivity.this.sectionLabel(NSLauncherID.t(Tr.REQUESTS_UPPER)));
                    for (int i4 = 0; i4 < optJSONArray.length(); i4++) {
                        LauncherActivity.this.friendsList.addView(LauncherActivity.this.friendRow(optJSONArray.optJSONObject(i4), 1));
                    }
                }
                if (optJSONArray2 == null || optJSONArray2.length() <= 0) {
                    TextView makeText = LauncherActivity.this.makeText(NSLauncherID.t(Tr.NO_FRIENDS), 13.0f, LauncherActivity.TEXT_DIM, false);
                    makeText.setPadding(0, LauncherActivity.this.dp(12.0f), 0, 0);
                    LauncherActivity.this.friendsList.addView(makeText);
                } else {
                    LauncherActivity.this.friendsList.addView(LauncherActivity.this.sectionLabel(NSLauncherID.t(Tr.FRIENDS_UPPER)));
                    for (int i5 = 0; i5 < optJSONArray2.length(); i5++) {
                        LauncherActivity.this.friendsList.addView(LauncherActivity.this.friendRow(optJSONArray2.optJSONObject(i5), 0));
                    }
                }
                if (optJSONArray3 == null || optJSONArray3.length() <= 0) {
                    return;
                }
                LauncherActivity.this.friendsList.addView(LauncherActivity.this.sectionLabel(NSLauncherID.t(Tr.SENT_UPPER)));
                for (int i6 = 0; i6 < optJSONArray3.length(); i6++) {
                    LauncherActivity.this.friendsList.addView(LauncherActivity.this.friendRow(optJSONArray3.optJSONObject(i6), 2));
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshOnline() {
        refreshServerInfo();
        if (signedIn()) {
            this.gwsc.callWithApproval("GET", "/me", null, new GwscClient.ApprovalCallback() { // from class: com.thegwchr.fuzzy.LauncherActivity.62
                @Override // com.thegwchr.fuzzy.GwscClient.ApprovalCallback
                public void done(JSONObject jSONObject, String str, int i, boolean z) {
                    if (i == 401) {
                        LauncherActivity.this.sessionEnded(str);
                        return;
                    }
                    if (z && !LauncherActivity.this.approvalNoticeShown) {
                        LauncherActivity.this.approvalNoticeShown = true;
                        LauncherActivity.this.approvalNotice(str);
                    } else if (jSONObject != null) {
                        LauncherActivity.this.approvalNoticeShown = false;
                        JSONObject jSONObject2 = new JSONObject();
                        try {
                            jSONObject2.put("profile", jSONObject);
                        } catch (JSONException unused) {
                        }
                        LauncherActivity.this.saveSession(jSONObject2, null);
                        LauncherActivity.this.showAccountState();
                    }
                }
            });
            if (this.friendsOpen) {
                refreshFriends();
            } else {
                refreshFriendCount();
            }
            refreshAchievements();
        }
    }

    private void refreshServerInfo() {
        this.onlineStatus.setText(NSLauncherID.f(Tr.CHECKING, serverName(), serverHost()));
        this.gwsc.call("GET", "/info", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.63
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                String str2;
                if (jSONObject == null) {
                    LauncherActivity.this.onlineStatus.setText(str);
                    return;
                }
                TextView textView = LauncherActivity.this.onlineStatus;
                StringBuilder sb = new StringBuilder();
                sb.append(jSONObject.optString("name", LauncherActivity.this.serverName()));
                sb.append("  •  ");
                sb.append(NSLauncherID.f(Tr.ONLINE_COUNT, Integer.valueOf(jSONObject.optInt("online"))));
                sb.append("  •  ");
                sb.append(NSLauncherID.f(Tr.ACCOUNTS_COUNT, Integer.valueOf(jSONObject.optInt("accounts"))));
                sb.append("\n");
                sb.append(LauncherActivity.this.serverHost());
                if (LauncherActivity.this.gwsc.webUrl.isEmpty() || !LauncherActivity.this.chosenServer().isEmpty()) {
                    str2 = "";
                } else {
                    str2 = "  •  " + LauncherActivity.this.gwsc.webUrl;
                }
                sb.append(str2);
                textView.setText(sb.toString());
                if (jSONObject.optBoolean("registration", true)) {
                    return;
                }
                LauncherActivity.this.signInHeading.setText(NSLauncherID.f(Tr.SIGN_IN_TO_CLOSED, LauncherActivity.this.serverName()));
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshState() {
        this.playButton.setText(NSLauncherID.t(Tr.PLAY));
        this.playButton.setTextSize(22.0f);
        this.onlinePlayButton.setText(NSLauncherID.t(Tr.PLAY_ONLINE));
        this.onlinePlayButton.setTextSize(22.0f);
        StringBuilder sb = new StringBuilder();
        this.gameDir = GameFolders.game(this);
        sb.append(LocalGameData.ready(this) ? debugScriptsSelected() ? NSLauncherID.t(Tr.DEBUG_SCRIPT_MODE) : NSLauncherID.t(Tr.GAME_READY) : NSLauncherID.f(Tr.DATA_NOT_FOUND, this.gameDir));
        sb.append('\n');
        long cacheBytes = cacheBytes();
        sb.append(NSLauncherID.f(Tr.SHADER_CACHE, cacheBytes > 0 ? String.format(Locale.getDefault(), "%.1f MB", Double.valueOf(cacheBytes / 1048576.0d)) : NSLauncherID.t(Tr.EMPTY)));
        sb.append('\n');
        String replaceAll = readFile(this.commandLineFile).trim().replaceAll("\\s+", " ");
        String[] strArr = Tr.COMMAND_LINE_STATUS;
        if (replaceAll.isEmpty()) {
            replaceAll = NSLauncherID.t(Tr.NONE);
        }
        sb.append(NSLauncherID.f(strArr, replaceAll));
        sb.append('\n');
        String lastBenchmark = lastBenchmark();
        if (lastBenchmark != null) {
            sb.append(lastBenchmark);
        }
        this.status.setText(sb.toString().trim());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeDriverDialog() {
        final List<VulkanDrivers.Driver> installed = VulkanDrivers.installed(this);
        if (installed.isEmpty()) {
            return;
        }
        int size = installed.size();
        String[] strArr = new String[size];
        for (int i = 0; i < size; i++) {
            strArr[i] = installed.get(i).label();
        }
        dialog(NSLauncherID.t(Tr.REMOVE_DRIVER)).setItems(strArr, new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.41
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                VulkanDrivers.Driver driver = (VulkanDrivers.Driver) installed.get(i2);
                if (driver.folder.equals(this.this$0.prefs.getString("vulkanDriver", ""))) {
                    this.this$0.prefs.edit().remove("vulkanDriver").commit();
                }
                VulkanDrivers.remove(this.this$0, driver.folder);
                NSBanner.show(this.this$0, NSLauncherID.f(Tr.DRIVER_REMOVED, driver.label()), 0);
                this.this$0.recreate();
            }
        }).setNegativeButton(NSLauncherID.t(Tr.BACK), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void requestAllFilesAccess() {
        dialog(NSLauncherID.t(Tr.GAME_LOCATION)).setMessage(NSLauncherID.t(Tr.ALL_FILES_NEEDED)).setPositiveButton(NSLauncherID.t(Tr.SELECT), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.17
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                try {
                    LauncherActivity.this.startActivity(new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", Uri.parse("package:" + LauncherActivity.this.getPackageName())));
                } catch (ActivityNotFoundException unused) {
                    LauncherActivity.this.startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                }
            }
        }).setNegativeButton(NSLauncherID.t(Tr.BACK), null).show();
    }

    private void requestGameLaunch(final boolean z) {
        if (this.launchTicketPending || this.launching || !officialBuildAllowed()) {
            return;
        }
        if (!signedIn()) {
            if (z) {
                NSBanner.show(this, NSLauncherID.t(Tr.SIGN_IN_FIRST), 1);
                return;
            } else {
                startGame(false);
                return;
            }
        }
        final String serverHost = serverHost();
        if (serverHost.isEmpty()) {
            if (z) {
                NSBanner.show(this, NSLauncherID.t(Tr.NO_SERVER), 1);
                return;
            } else {
                storyOffline(NSLauncherID.t(Tr.NO_SERVER));
                return;
            }
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(b.c(), a.c(this));
            this.launchTicketPending = true;
            this.gwsc.call("POST", "/game-launch", jSONObject, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.98
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // com.thegwchr.fuzzy.GwscClient.Callback
                public void done(JSONObject jSONObject2, String str, int i) {
                    this.this$0.launchTicketPending = false;
                    if (this.this$0.isFinishing()) {
                        return;
                    }
                    String optString = jSONObject2 != null ? jSONObject2.optString("ticket", "") : "";
                    if (!optString.matches("[A-Za-z0-9_-]{43}")) {
                        if (i == 401) {
                            this.this$0.sessionEnded(null);
                        }
                        if (str == null || str.isEmpty()) {
                            str = NSLauncherID.t(Tr.SIGN_IN_FIRST);
                        }
                        if (z) {
                            NSBanner.show(this.this$0, str, 1);
                            return;
                        } else {
                            this.this$0.storyOffline(str);
                            return;
                        }
                    }
                    String str2 = b.a() + a.b(this.this$0) + " -rosHost=" + serverHost;
                    if (this.this$0.serverSelfSigned()) {
                        str2 = str2 + " -rlsslnocert";
                    }
                    if (z) {
                        str2 = str2 + " -StraightIntoFreemode";
                    }
                    this.this$0.startGame(false, str2 + this.this$0.onlineWorkarounds(), optString);
                }
            });
        } catch (JSONException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveSession(JSONObject jSONObject, String str) {
        JSONObject optJSONObject = jSONObject.optJSONObject("profile");
        SharedPreferences.Editor edit = this.prefs.edit();
        if (jSONObject.has("token")) {
            edit.putString("token", jSONObject.optString("token"));
        }
        if (str != null) {
            edit.putString("email", str);
        }
        edit.remove("password");
        if (optJSONObject != null) {
            edit.putString("nickname", optJSONObject.optString("nickname"));
            edit.putInt("rockstarId", optJSONObject.optInt("rockstarId"));
            edit.putString("email", optJSONObject.optString("email", this.prefs.getString("email", "")));
        }
        edit.apply();
        this.gwsc.setToken(this.prefs.getString("token", ""));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView sectionLabel(String str) {
        TextView makeText = makeText(str, 11.0f, TEXT_DIM, true);
        makeText.setLetterSpacing(0.12f);
        makeText.setPadding(0, dp(14.0f), 0, dp(4.0f));
        return makeText;
    }

    private static String seenText(JSONObject jSONObject) {
        if (jSONObject.optBoolean("online")) {
            return NSLauncherID.t(Tr.ONLINE);
        }
        String optString = jSONObject.optString("lastSeen", "");
        if (optString.isEmpty() || "null".equals(optString)) {
            return NSLauncherID.t(Tr.NEVER_PLAYED);
        }
        try {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.ROOT);
            simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
            long currentTimeMillis = (System.currentTimeMillis() - simpleDateFormat.parse(optString).getTime()) / 60000;
            return currentTimeMillis < 60 ? NSLauncherID.f(Tr.SEEN_MIN, Long.valueOf(Math.max(1L, currentTimeMillis))) : currentTimeMillis < 1440 ? NSLauncherID.f(Tr.SEEN_HOURS, Long.valueOf(currentTimeMillis / 60)) : NSLauncherID.f(Tr.SEEN_DAYS, Long.valueOf(currentTimeMillis / 1440));
        } catch (ParseException unused) {
            return NSLauncherID.t(Tr.OFFLINE);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void select() {
        if (LocalGameData.ready(this)) {
            playAnyway();
        } else {
            chooseGameLocation();
        }
    }

    private void selectRows(List<GtaFrontend.Row> list, TextView textView, Map<GtaFrontend.Row, String> map) {
        for (GtaFrontend.Row row : list) {
            row.onSelect = new AnonymousClass36(this, row, list, map, textView);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void selectSettings() {
        settingsPage();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void selectTab(boolean z) {
        if (0 != 0 && !onlineAvailable()) {
            explainOnline();
        } else {
            this.nsSandboxSelected = false;
            nsApplyTab(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void serverDialog() {
        LinearLayout dialogForm = dialogForm();
        final EditText dialogField = dialogField(dialogForm, NSLauncherID.f(Tr.SERVER_HINT, this.gwsc.defaultHost), 17);
        dialogField.setText(chosenServer());
        final CheckBox makeCheckBox = makeCheckBox(NSLauncherID.t(Tr.SELF_SIGNED), serverSelfSigned());
        final CheckBox makeCheckBox2 = makeCheckBox(NSLauncherID.t(Tr.WORKAROUNDS), this.prefs.getBoolean("workarounds", true));
        dialogForm.addView(makeCheckBox);
        dialogForm.addView(makeCheckBox2);
        GtaFrontend.Builder dialog = dialog(NSLauncherID.t(Tr.SERVER));
        String[] strArr = Tr.SERVER_MESSAGE;
        GwscClient gwscClient = this.gwsc;
        dialog.setMessage(NSLauncherID.f(strArr, gwscClient.defaultName, gwscClient.defaultHost)).setView(dialogForm).setPositiveButton(NSLauncherID.t(Tr.SAVE), new DialogInterface.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.70
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                String trim = dialogField.getText().toString().trim();
                if (trim.matches(".*[\\s\"/].*")) {
                    NSBanner.show(this.this$0, NSLauncherID.t(Tr.BAD_HOST), 1);
                    return;
                }
                boolean z = (trim.equalsIgnoreCase(this.this$0.chosenServer()) || trim.equalsIgnoreCase(this.this$0.gwsc.defaultHost)) ? false : true;
                this.this$0.prefs.edit().putString("server", trim).putBoolean("selfSigned", makeCheckBox.isChecked()).putBoolean("workarounds", makeCheckBox2.isChecked()).apply();
                this.this$0.applyServer();
                if (z && this.this$0.signedIn()) {
                    this.this$0.sessionEnded(NSLauncherID.t(Tr.SERVER_CHANGED));
                }
                this.this$0.showAccountState();
                this.this$0.refreshOnline();
            }
        }).setNeutralButton(NSLauncherID.t(Tr.DEFAULT), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.69
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.prefs.edit().remove("server").remove("selfSigned").apply();
                LauncherActivity.this.applyServer();
                LauncherActivity.this.showAccountState();
                LauncherActivity.this.refreshOnline();
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String serverHost() {
        String chosenServer = chosenServer();
        return chosenServer.isEmpty() ? this.gwsc.defaultHost : chosenServer;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String serverName() {
        return chosenServer().isEmpty() ? this.gwsc.defaultName : serverHost();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean serverSelfSigned() {
        return this.prefs.getBoolean("selfSigned", this.gwsc.defaultSelfSigned);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sessionEnded(String str) {
        this.prefs.edit().remove("token").remove("password").apply();
        Achievements.signedOut(this);
        this.achievementCount = -1;
        this.friendsDetail = "";
        this.gwsc.setToken("");
        this.friendsOpen = false;
        showAccountState();
        if (str != null) {
            NSBanner.show(this, str, 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setFriendsOpen(boolean z) {
        this.friendsOpen = z;
        this.friendsPanel.setVisibility((z && signedIn()) ? 0 : 8);
        if (z) {
            refreshFriends();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String settingDescription(GtaFrontend.Row row) {
        if (row == this.driverImportRow) {
            return NSLauncherID.t(Tr.DESC_IMPORT);
        }
        if (row == this.driverRemoveRow) {
            return NSLauncherID.t(Tr.DESC_REMOVE_DRIVER);
        }
        String str = this.settingKeys.get(row);
        if (str == null) {
            return NSLauncherID.t(Tr.SETTINGS_NOTE);
        }
        switch (str) {
            case "resolution":
                return NSLauncherID.t(Tr.DESC_RESOLUTION);
            case "textureQuality":
                return NSLauncherID.t(Tr.DESC_TEXTURES);
            case "threadPinning2":
                return NSLauncherID.t(Tr.DESC_PINNING);
            case "fpsTarget":
                return NSLauncherID.t(Tr.DESC_FPS);
            case "vsync":
                return NSLauncherID.t(Tr.DESC_VSYNC);
            case "quality":
                return NSLauncherID.t(Tr.DESC_PRESET);
            case "vulkanDriver":
                return NSLauncherID.t(Tr.DESC_DRIVER);
            default:
                return NSLauncherID.t(Tr.SETTINGS_NOTE);
        }
    }

    private GtaFrontend.OptionRow settingRow(String str, final String str2, final String[] strArr, String[] strArr2) {
        String string = this.prefs.getString(str2, "");
        int i = 0;
        for (int i2 = 0; i2 < strArr.length; i2++) {
            if (strArr[i2].equals(string)) {
                i = i2;
            }
        }
        GtaFrontend.OptionRow optionRow = new GtaFrontend.OptionRow(this, str, strArr2, i);
        optionRow.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.44
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
            public void changed(int i3) {
                this.this$0.prefs.edit().putString(str2, strArr[i3]).apply();
            }
        };
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(2.0f);
        optionRow.setLayoutParams(layoutParams);
        this.settingRows.add(optionRow);
        this.settingKeys.put(optionRow, str2);
        return optionRow;
    }

    private String settingsArgs(String str) {
        StringBuilder sb = new StringBuilder();
        SharedPreferences sharedPreferences = this.prefs;
        boolean equals = "potato".equals(sharedPreferences.getString("quality", ""));
        NSGraphicsRestore.prepare(this.userDir, equals);
        String string = sharedPreferences.getString("resolution", "");
        if (string.isEmpty()) {
            string = defaultResolution();
        }
        String nsResolveResolution = nsResolveResolution(string);
        if (!nsResolveResolution.isEmpty() && !str.contains("-width")) {
            String[] split = nsResolveResolution.split("x");
            sb.append("-width=");
            sb.append(split[0]);
            sb.append(" -height=");
            sb.append(split[1]);
        }
        if ("off".equals(this.prefs.getString("vsync", ""))) {
            sb.append(" -androidNoVSync");
        }
        String string2 = this.prefs.getString("fpsTarget", "");
        if (!"off".equals(string2)) {
            sb.append(" -androidFpsTarget=");
            if (string2.isEmpty()) {
                string2 = "60";
            }
            sb.append(string2);
        }
        String string3 = this.prefs.getString("quality", "");
        boolean equals2 = "custom".equals(string3);
        if (equals) {
            sb.append(" -androidQuality=low -androidGfx=shadows:0;softShadows:0;hiresShadows:0;longShadows:0;reflections:0;ssao:0;fxaa:0;grass:0;particles:0;water:0;postfx:0;motionBlur:0;fog:0;aniso:0;extendedDistance:0;distanceScaling:0;popDensity:0;popVariety:0");
            if (!str.contains("-globalLOD")) {
                sb.append(" -globalLOD=0.5");
            }
        } else if (equals2) {
            StringBuilder sb2 = new StringBuilder();
            String string4 = this.prefs.getString("gfx_lod", "");
            ArrayList arrayList = new ArrayList(Arrays.asList(CUSTOM_GFX));
            if (pcDistance(string4)) {
                arrayList.addAll(Arrays.asList(PC_DISTANCE_GFX));
            }
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                Object obj = arrayList.get(i);
                i++;
                String str2 = (String) obj;
                String string5 = this.prefs.getString("gfx_" + str2, "");
                if (!string5.isEmpty()) {
                    sb2.append(sb2.length() > 0 ? ";" : "");
                    sb2.append(str2);
                    sb2.append(':');
                    sb2.append(string5);
                }
            }
            if (sb2.length() > 0) {
                sb.append(" -androidGfx=");
                sb.append((CharSequence) sb2);
            }
            if (!string4.isEmpty() && !str.contains("-globalLOD")) {
                sb.append(" -globalLOD=");
                sb.append(string4);
            }
        } else if (!string3.isEmpty()) {
            sb.append(" -androidQuality=");
            sb.append(string3);
            if ("ultra".equals(string3) && !str.contains("-globalLOD")) {
                sb.append(" -globalLOD=1.0");
            }
        }
        String string6 = (equals || isLowRamOptimized()) ? "0" : this.prefs.getString("textureQuality", "");
        if (!string6.isEmpty() && !str.contains("-textureQuality")) {
            sb.append(" -textureQuality=");
            sb.append(string6);
        }
        if (!"on".equals(this.prefs.getString("threadPinning2", ""))) {
            sb.append(" -androidNoAffinity");
        }
        if (isBankRelease()) {
            String[] strArr = {"vkDiagNoShadowReveal", "vkDiagNoDepthBounds", "vkDiagNoPassMerge", "vkDiagNoRecordMerge", "vkDiagNoReplayMerge", "vkDiagAllowShadowMerge", "vkDiagNoRenderPass", "vkDiagExactFramebufferPass", "vkDiagEmulateClipDistance", "vkDiagFullBarriers", "vkDiagNoLocalLights", "vkDiagNoAmbientVolumes"};
            for (int i2 = 0; i2 < 12; i2++) {
                String str3 = strArr[i2];
                if ("1".equals(this.prefs.getString(str3, ""))) {
                    sb.append(" -");
                    sb.append(str3);
                }
            }
        }
        return sb.toString().trim();
    }

    private void settingsPage() {
        ScrollView scrollView;
        FrameLayout frameLayout;
        int i;
        String str;
        int i2;
        RenderEffect createBlurEffect;
        LauncherActivity launcherActivity = this;
        final Dialog[] dialogArr = new Dialog[1];
        FrameLayout frameLayout2 = new FrameLayout(launcherActivity);
        List<Bitmap> list = launcherActivity.backgrounds;
        int i3 = -1;
        if (list != null && (i2 = launcherActivity.backgroundIndex) >= 0 && i2 < list.size()) {
            ImageView imageView = new ImageView(launcherActivity);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            imageView.setImageBitmap(launcherActivity.backgrounds.get(launcherActivity.backgroundIndex));
            if (Build.VERSION.SDK_INT >= 31) {
                createBlurEffect = RenderEffect.createBlurEffect(launcherActivity.dp(14.0f), launcherActivity.dp(14.0f), Shader.TileMode.CLAMP);
                imageView.setRenderEffect(createBlurEffect);
            }
            frameLayout2.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        }
        View view = new View(launcherActivity);
        view.setBackgroundColor(PANEL);
        frameLayout2.addView(view, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(launcherActivity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(launcherActivity.dp(launcherActivity.compact ? 24.0f : 72.0f), launcherActivity.dp(launcherActivity.compact ? 12.0f : 28.0f), launcherActivity.dp(launcherActivity.compact ? 24.0f : 72.0f), launcherActivity.dp(launcherActivity.compact ? 10.0f : 18.0f));
        frameLayout2.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(GtaFrontend.title(launcherActivity, launcherActivity.online ? "Grand Theft Auto Online" : "Grand Theft Auto V"));
        LinearLayout linearLayout2 = new LinearLayout(launcherActivity);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = launcherActivity.dp(launcherActivity.compact ? 6.0f : 12.0f);
        layoutParams.bottomMargin = launcherActivity.dp(6.0f);
        TextView text = GtaFrontend.text(launcherActivity, NSLauncherID.t(Tr.TAB_SETTINGS), 15.0f, -16777216, false);
        text.setAllCaps(true);
        text.setGravity(17);
        text.setPadding(launcherActivity.dp(18.0f), launcherActivity.dp(7.0f), launcherActivity.dp(18.0f), launcherActivity.dp(6.0f));
        LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{new ColorDrawable(-1), new ColorDrawable(-13861169)});
        layerDrawable.setLayerHeight(1, launcherActivity.dp(3.0f));
        layerDrawable.setLayerGravity(1, 48);
        text.setBackground(layerDrawable);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(new View(launcherActivity), new LinearLayout.LayoutParams(0, 1, launcherActivity.compact ? 2.0f : 4.0f));
        linearLayout.addView(linearLayout2, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(launcherActivity);
        linearLayout3.setOrientation(0);
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout4 = (LinearLayout) GtaFrontend.padColumn(new LinearLayout(launcherActivity));
        linearLayout4.setOrientation(1);
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, -1, 0.34f));
        LinearLayout linearLayout5 = new LinearLayout(launcherActivity);
        linearLayout5.setOrientation(1);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 0.66f);
        layoutParams2.leftMargin = launcherActivity.dp(4.0f);
        linearLayout3.addView(linearLayout5, layoutParams2);
        long cacheBytes = launcherActivity.cacheBytes();
        StringBuilder sb = new StringBuilder();
        sb.append(Build.MANUFACTURER);
        sb.append(" ");
        sb.append(Build.MODEL);
        sb.append("  ·  Android ");
        sb.append(Build.VERSION.RELEASE);
        sb.append("\n");
        sb.append(NSLauncherID.f(Tr.SHADER_CACHE, cacheBytes > 0 ? String.format(Locale.getDefault(), "%.1f MB", Double.valueOf(cacheBytes / 1048576.0d)) : NSLauncherID.t(Tr.EMPTY)));
        linearLayout5.addView(GtaFrontend.description(launcherActivity, sb.toString()), new LinearLayout.LayoutParams(-1, -2));
        ScrollView scrollView2 = new ScrollView(launcherActivity);
        scrollView2.setBackgroundColor(-1728053248);
        final LinearLayout linearLayout6 = (LinearLayout) GtaFrontend.padColumn(new LinearLayout(launcherActivity));
        linearLayout6.setOrientation(1);
        scrollView2.addView(linearLayout6);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams3.topMargin = launcherActivity.dp(4.0f);
        linearLayout5.addView(scrollView2, layoutParams3);
        final TextView description = GtaFrontend.description(launcherActivity, NSLauncherID.t(Tr.SETTINGS_NOTE));
        description.setMinLines(launcherActivity.compact ? 2 : 3);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = launcherActivity.dp(4.0f);
        linearLayout5.addView(description, layoutParams4);
        LinearLayout linearLayout7 = new LinearLayout(launcherActivity);
        linearLayout7.setOrientation(1);
        if (launcherActivity.settingsPanel.getParent() instanceof ViewGroup) {
            ((ViewGroup) launcherActivity.settingsPanel.getParent()).removeView(launcherActivity.settingsPanel);
        }
        launcherActivity.settingsPanel.setVisibility(0);
        linearLayout7.addView(launcherActivity.settingsPanel);
        linearLayout7.addView(GtaFrontend.sectionHeader(launcherActivity, NSLauncherID.t(Tr.SECTION_TOOLS)));
        String[] strArr = {NSLauncherID.t(Tr.COMMAND_LINE), NSLauncherID.l("Clear Shader Cache"), NSLauncherID.t(Tr.SERVER)};
        int i4 = 3;
        final Runnable[] runnableArr = {new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.26
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.editCommandLine();
            }
        }, new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.27
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.confirmClearCache();
            }
        }, new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.28
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.serverDialog();
            }
        }};
        ArrayList arrayList = new ArrayList(launcherActivity.settingRows);
        final int i5 = 0;
        while (i5 < i4) {
            GtaFrontend.Row row = new GtaFrontend.Row(launcherActivity, strArr[i5]);
            row.setOnClickListener(new View.OnClickListener(launcherActivity) { // from class: com.thegwchr.fuzzy.LauncherActivity.29
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = launcherActivity;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    runnableArr[i5].run();
                }
            });
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(i3, -2);
            layoutParams5.bottomMargin = launcherActivity.dp(2.0f);
            linearLayout7.addView(row, layoutParams5);
            arrayList.add(row);
            i5++;
            strArr = strArr;
            i4 = 3;
            i3 = -1;
        }
        NSSettingsOrder.placeReset(arrayList, linearLayout7);
        NSManualRepair.rows(launcherActivity, linearLayout7);
        linearLayout6.addView(linearLayout7);
        final LinearLayout linearLayout8 = new LinearLayout(launcherActivity);
        linearLayout8.setOrientation(1);
        ArrayList arrayList2 = new ArrayList();
        HashMap hashMap = new HashMap();
        GtaFrontend.Row row2 = new GtaFrontend.Row(launcherActivity, NSLauncherID.t(Tr.RUN_BENCHMARK));
        row2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.30
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                LauncherActivity.this.confirmBenchmark();
            }
        });
        linearLayout8.addView(row2, launcherActivity.fullWidthRow());
        arrayList2.add(row2);
        hashMap.put(row2, NSLauncherID.t(Tr.DESC_RUN));
        linearLayout8.addView(GtaFrontend.sectionHeader(launcherActivity, NSLauncherID.t(Tr.SECTION_RUNS)));
        List<File> runs = BenchmarkResults.runs(launcherActivity.benchmarks);
        if (runs.isEmpty()) {
            GtaFrontend.Row row3 = new GtaFrontend.Row(launcherActivity, NSLauncherID.t(Tr.NO_RUNS));
            row3.setEnabled(false);
            linearLayout8.addView(row3, launcherActivity.fullWidthRow());
        }
        int i6 = 0;
        ScrollView scrollView3 = scrollView2;
        FrameLayout frameLayout3 = frameLayout2;
        while (i6 < runs.size() && i6 < 40) {
            final BenchmarkResults read = BenchmarkResults.read(runs.get(i6));
            List<File> list2 = runs;
            LinearLayout linearLayout9 = linearLayout7;
            GtaFrontend.Row row4 = new GtaFrontend.Row(launcherActivity, read.when());
            float averageFps = read.averageFps();
            TextView textView = row4.value;
            if (averageFps >= 0.0f) {
                scrollView = scrollView3;
                i = i6;
                frameLayout = frameLayout3;
                str = String.format(Locale.getDefault(), "%.1f fps", Float.valueOf(averageFps));
            } else {
                scrollView = scrollView3;
                frameLayout = frameLayout3;
                i = i6;
                str = "--";
            }
            textView.setText(str);
            row4.setOnClickListener(new View.OnClickListener(launcherActivity) { // from class: com.thegwchr.fuzzy.LauncherActivity.31
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = launcherActivity;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    this.this$0.showBenchmarkResults(read);
                }
            });
            linearLayout8.addView(row4, launcherActivity.fullWidthRow());
            arrayList2.add(row4);
            hashMap.put(row4, read.details());
            i6 = i + 1;
            runs = list2;
            linearLayout7 = linearLayout9;
            frameLayout3 = frameLayout;
            scrollView3 = scrollView;
        }
        final LinearLayout linearLayout10 = linearLayout7;
        final ScrollView scrollView4 = scrollView3;
        FrameLayout frameLayout4 = frameLayout3;
        linearLayout8.setVisibility(8);
        linearLayout6.addView(linearLayout8);
        launcherActivity.selectRows(arrayList, description, null);
        launcherActivity.selectRows(arrayList2, description, hashMap);
        GtaFrontend.Row row5 = new GtaFrontend.Row(launcherActivity, NSLauncherID.t(Tr.SETTINGS_ROOT));
        final GtaFrontend.Row row6 = new GtaFrontend.Row(launcherActivity, NSLauncherID.t(Tr.BENCHMARK_RUNS));
        linearLayout4.addView(row5, launcherActivity.fullWidthRow());
        linearLayout4.addView(row6, launcherActivity.fullWidthRow());
        final GtaFrontend.Row[] install = NSSavePage.install(launcherActivity, linearLayout4, linearLayout6, row5, row6);
        NSSavePage.setup(launcherActivity, linearLayout6, description);
        int length = install.length;
        int i7 = 0;
        while (i7 < length) {
            LinearLayout linearLayout11 = linearLayout4;
            final GtaFrontend.Row row7 = install[i7];
            row7.onSelect = new Runnable(launcherActivity) { // from class: com.thegwchr.fuzzy.LauncherActivity.32
                final /* synthetic */ LauncherActivity this$0;

                {
                    this.this$0 = launcherActivity;
                }

                @Override // java.lang.Runnable
                public void run() {
                    GtaFrontend.Row[] rowArr = install;
                    GtaFrontend.Row row8 = row7;
                    if (!row8.selectedRow) {
                        UiSounds.move();
                    }
                    int i8 = 0;
                    int length2 = rowArr.length;
                    for (int i9 = 0; i9 < length2; i9++) {
                        GtaFrontend.Row row9 = rowArr[i9];
                        boolean z = false;
                        if (row9 == row8) {
                            z = true;
                            i8 = i9;
                        }
                        row9.setSelectedRow(z);
                    }
                    LinearLayout linearLayout12 = (LinearLayout) linearLayout10.getParent();
                    int i10 = 0;
                    while (i10 < length2) {
                        View childAt = linearLayout12.getChildAt(i10);
                        if (childAt != null) {
                            childAt.setVisibility(i10 == i8 ? 0 : 8);
                        }
                        i10++;
                    }
                    scrollView4.scrollTo(0, 0);
                    description.setText(i8 == 2 ? "Back up or restore Story and Sandbox saves separately." : NSLauncherID.t(i8 != 0 ? Tr.DESC_RUN : Tr.SETTINGS_NOTE));
                }
            };
            launcherActivity = this;
            length = length;
            row6 = row6;
            i7++;
            linearLayout4 = linearLayout11;
        }
        row5.setSelectedRow(true);
        final ArrayList arrayList3 = new ArrayList(arrayList);
        arrayList3.addAll(arrayList2);
        NSSavePage.append(arrayList3, linearLayout6);
        GtaFrontend.onColumnFocus(linearLayout6, new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.33
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                View activeColumn = GtaFrontend.activeColumn();
                LinearLayout linearLayout12 = linearLayout6;
                boolean z = activeColumn == linearLayout12;
                linearLayout12.animate().alpha(z ? 1.0f : 0.55f).setDuration(140L).start();
                if (z) {
                    return;
                }
                for (GtaFrontend.Row row8 : arrayList3) {
                    if (row8.selectedRow) {
                        row8.setSelectedRow(false);
                    }
                }
                TextView textView2 = description;
                View childAt = linearLayout6.getChildAt(2);
                textView2.setText((childAt == null || childAt.getVisibility() != 0) ? linearLayout8.getVisibility() == 0 ? NSLauncherID.t(Tr.DESC_RUN) : NSLauncherID.t(Tr.SETTINGS_NOTE) : "Back up or restore Story and Sandbox saves separately.");
            }
        });
        linearLayout6.setAlpha(0.55f);
        GtaFrontend.setActiveColumn(linearLayout4);
        LinearLayout pillBar = GtaFrontend.pillBar(this);
        GtaFrontend.addPill(pillBar, GtaFrontend.pill(this, "B", NSLauncherID.t(Tr.BACK), new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.34
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                dialogArr[0].dismiss();
            }
        }));
        GtaFrontend.addPill(pillBar, GtaFrontend.pill(this, "A", NSLauncherID.t(Tr.SELECT), null));
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.topMargin = dp(8.0f);
        linearLayout.addView(pillBar, layoutParams6);
        Dialog screen = GtaFrontend.screen(this, frameLayout4, -16777216);
        dialogArr[0] = screen;
        screen.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.35
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                LauncherActivity.this.refreshState();
                LauncherActivity.this.hideSystemBars();
            }
        });
        dialogArr[0].show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showAccountState() {
        boolean signedIn = signedIn();
        int i = 8;
        this.signedOutPanel.setVisibility(signedIn ? 8 : 0);
        this.signedInPanel.setVisibility(signedIn ? 0 : 8);
        this.signInHeading.setText(NSLauncherID.f(Tr.SIGN_IN_TO, serverName()));
        if (signedIn) {
            String string = this.prefs.getString("nickname", "");
            paintAvatar(this.avatarView, string, true);
            this.nicknameView.setText(string);
            this.detailView.setText("Rockstar ID " + this.prefs.getInt("rockstarId", 0) + "  •  " + this.prefs.getString("email", ""));
        }
        View view = this.friendsPanel;
        if (signedIn && this.friendsOpen) {
            i = 0;
        }
        view.setVisibility(i);
        paintLanding();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showBenchmarkResults(BenchmarkResults benchmarkResults) {
        float averageFps = benchmarkResults.averageFps();
        String t = NSLauncherID.t(Tr.BENCHMARK_RESULTS);
        StringBuilder sb = new StringBuilder();
        sb.append(averageFps >= 0.0f ? String.format(Locale.getDefault(), "%.1f fps  ·  %s\n\n", Float.valueOf(averageFps), benchmarkResults.when()) : "");
        sb.append(benchmarkResults.details());
        GtaFrontend.warning(this, t, sb.toString(), new String[]{NSLauncherID.t(Tr.DONE)}, new String[]{"A"}, null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showCrash(final CrashReport.Found found) {
        String f;
        String t = NSLauncherID.t(found.lowMemory() ? Tr.GAME_CLOSED_MEMORY : Tr.GAME_CRASHED);
        if (found.shared == null) {
            f = NSLauncherID.t(Tr.CRASH_NOT_SAVED);
        } else {
            f = NSLauncherID.f(found.lowMemory() ? Tr.CRASH_LOW_MEMORY : Tr.CRASH_SAVED, found.sharedName);
        }
        String str = f;
        final boolean z = found.shared != null;
        GtaFrontend.warning(this, t, str, z ? new String[]{NSLauncherID.t(Tr.SHARE), NSLauncherID.t(Tr.DONE)} : new String[]{NSLauncherID.t(Tr.DONE)}, z ? new String[]{"A", "B"} : new String[]{"A"}, new GtaFrontend.Choice(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.4
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.Choice
            public void chosen(int i) {
                if (z && i == 0) {
                    CrashReport.share(this.this$0, found);
                }
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showFinishedBenchmark() {
        long j = this.prefs.getLong("benchmarkStarted", 0L);
        if (j == 0 || gameProcessRunning()) {
            return;
        }
        this.prefs.edit().remove("benchmarkStarted").commit();
        List<File> runs = BenchmarkResults.runs(this.benchmarks);
        if (runs.isEmpty() || runs.get(0).lastModified() < j - 5000) {
            return;
        }
        showBenchmarkResults(BenchmarkResults.read(runs.get(0)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showFriendCount(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("friends");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("incoming");
        int i = 0;
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            if (optJSONArray.optJSONObject(i2).optBoolean("online")) {
                i++;
            }
        }
        int length = optJSONArray2 == null ? 0 : optJSONArray2.length();
        Button button = this.friendsButton;
        StringBuilder sb = new StringBuilder();
        sb.append(NSLauncherID.f(Tr.FRIENDS_COUNT, Integer.valueOf(i), Integer.valueOf(optJSONArray == null ? 0 : optJSONArray.length())));
        sb.append(length > 0 ? "  +" + length : "");
        button.setText(sb.toString());
        StringBuilder sb2 = new StringBuilder();
        sb2.append("● ");
        sb2.append(i);
        sb2.append("/");
        sb2.append(optJSONArray != null ? optJSONArray.length() : 0);
        sb2.append(length > 0 ? "   +" + length : "");
        this.friendsDetail = sb2.toString();
        paintAccountDetail();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void signIn() {
        if (officialBuildAllowed()) {
            final String trim = this.emailField.getText().toString().trim();
            String obj = this.passwordField.getText().toString();
            if (trim.isEmpty() || obj.isEmpty()) {
                NSBanner.show(this, NSLauncherID.t(Tr.ENTER_EMAIL), 0);
                return;
            }
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("email", trim).put("password", obj).put("client", PREFS).put(b.c(), a.c(this));
                this.signInButton.setEnabled(false);
                this.signInButton.setText(NSLauncherID.t(Tr.SIGNING_IN));
                this.gwsc.callWithApproval("POST", "/login", jSONObject, new GwscClient.ApprovalCallback(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.65
                    final /* synthetic */ LauncherActivity this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GwscClient.ApprovalCallback
                    public void done(JSONObject jSONObject2, String str, int i, boolean z) {
                        this.this$0.signInButton.setEnabled(true);
                        this.this$0.signInButton.setText(NSLauncherID.t(Tr.SIGN_IN));
                        if (jSONObject2 != null) {
                            this.this$0.saveSession(jSONObject2, trim);
                            this.this$0.passwordField.setText("");
                            this.this$0.showAccountState();
                            this.this$0.refreshOnline();
                            return;
                        }
                        LauncherActivity launcherActivity = this.this$0;
                        if (z) {
                            launcherActivity.approvalNotice(str);
                        } else {
                            NSBanner.show(launcherActivity, str, 1);
                        }
                    }
                });
            } catch (JSONException unused) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void signInPage() {
        LinearLayout dialogForm = dialogForm();
        EditText[] editTextArr = {this.emailField, this.passwordField};
        for (int i = 0; i < 2; i++) {
            EditText editText = editTextArr[i];
            if (editText.getParent() instanceof ViewGroup) {
                ((ViewGroup) editText.getParent()).removeView(editText);
            }
            dialogForm.addView(editText, new LinearLayout.LayoutParams(-1, dp(44.0f)));
        }
        dialog(NSLauncherID.f(Tr.SIGN_IN_TO, serverName())).setView(dialogForm).setPositiveButton(NSLauncherID.t(Tr.SIGN_IN), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.25
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                LauncherActivity.this.signIn();
            }
        }).setNeutralButton(NSLauncherID.t(Tr.CREATE_ACCOUNT), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.24
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                LauncherActivity.this.createAccountDialog();
            }
        }).setNegativeButton(NSLauncherID.t(Tr.CANCEL), null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void signOut() {
        this.gwsc.call("POST", "/logout", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.67
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
            }
        });
        sessionEnded(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean signedIn() {
        return !this.prefs.getString("token", "").isEmpty();
    }

    private static long sizeOf(File file) {
        if (file.isFile()) {
            return file.length();
        }
        File[] listFiles = file.listFiles();
        long j = 0;
        if (listFiles != null) {
            for (File file2 : listFiles) {
                j += sizeOf(file2);
            }
        }
        return j;
    }

    private Button smallButton(String str, boolean z, final Runnable runnable) {
        Button makeButton = makeButton(str, false);
        makeButton.setAutoSizeTextTypeWithDefaults(0);
        makeButton.setTextSize(12.0f);
        if (z) {
            makeButton.setTextColor(-13799751);
        }
        makeButton.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.92
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(34.0f));
        layoutParams.leftMargin = dp(6.0f);
        makeButton.setLayoutParams(layoutParams);
        makeButton.setMinWidth(0);
        makeButton.setMinimumWidth(dp(64.0f));
        return makeButton;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void social() {
        if (signedIn()) {
            setFriendsOpen(!this.friendsOpen);
        } else {
            signInPage();
        }
    }

    private void startChecks() {
        if (ReleaseCheck.online(this)) {
            this.gwsc.call("GET", "/info", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.LauncherActivity.22
                @Override // com.thegwchr.fuzzy.GwscClient.Callback
                public void done(JSONObject jSONObject, String str, int i) {
                    LauncherActivity.this.gwscState = jSONObject != null ? 1 : 0;
                    LauncherActivity.this.paintLanding();
                    if (jSONObject == null || !LauncherActivity.this.signedIn()) {
                        return;
                    }
                    LauncherActivity.this.refreshOnline();
                }
            });
        } else {
            this.gwscState = 0;
            paintLanding();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startGame(boolean z) {
        startGame(z, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startOnline() {
        requestGameLaunch(true);
    }

    private void startSlideshow() {
        this.handler.removeCallbacks(this.nextBackground);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startStory() {
        if (this.nsSandboxSelected) {
            nsStartSandbox();
        } else if (signedIn() && a.a(this).a) {
            requestGameLaunch(false);
        } else {
            startGame(false);
        }
    }

    private LinearLayout.LayoutParams statusParams() {
        return new LinearLayout.LayoutParams(this.compact ? dp(340.0f) : -2, -2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void storyOffline(String str) {
        String str2;
        StringBuilder sb = new StringBuilder();
        sb.append(NSLauncherID.f(Tr.KEEP_OFFLINE, serverName()));
        if (str == null) {
            str2 = "";
        } else {
            str2 = "\n\n" + str;
        }
        sb.append(str2);
        GtaFrontend.warning(this, null, sb.toString(), new String[]{NSLauncherID.t(Tr.CONTINUE_OFFLINE), NSLauncherID.t(Tr.BACK)}, new String[]{"A", "B"}, new GtaFrontend.Choice() { // from class: com.thegwchr.fuzzy.LauncherActivity.99
            @Override // com.thegwchr.fuzzy.GtaFrontend.Choice
            public void chosen(int i) {
                if (i == 0) {
                    LauncherActivity.this.startGame(false);
                }
            }
        }).show();
    }

    private LinearLayout toolRow(Button... buttonArr) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        for (int i = 0; i < buttonArr.length; i++) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(44.0f), 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = dp(8.0f);
            }
            linearLayout.addView(buttonArr[i], layoutParams);
        }
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean writeFile(File file, String str) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                fileOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
                return true;
            } finally {
            }
        } catch (IOException unused) {
            return false;
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        return GtaFrontend.dispatchMotion(getWindow().getDecorView(), motionEvent) || super.dispatchGenericMotionEvent(motionEvent);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (this.nsManager == null) {
            return GtaFrontend.dispatchKey(getWindow().getDecorView(), keyEvent) || super.dispatchKeyEvent(keyEvent);
        }
        if (keyEvent.getKeyCode() - 97 != 0) {
            return super.dispatchKeyEvent(keyEvent);
        }
        if (keyEvent.getAction() == 0) {
            return true;
        }
        nsCloseModManager();
        return true;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            GtaFrontend.touched();
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public void nsCloseModManager() {
        NSLauncherModManager nSLauncherModManager = this.nsManager;
        if (nSLauncherModManager != null) {
            if (!nSLauncherModManager.canLeave()) {
                NSBanner.show(this, NSLauncherID.l("Please wait until the current mod operation finishes."), 0);
                return;
            }
            nSLauncherModManager.close();
            this.nsManager = null;
            View view = this.nsManagerBack;
            if (view != null) {
                this.landingPage.removeView(view);
                this.nsManagerBack = null;
            }
            this.landingCard.setVisibility(0);
            ((View) this.bottomLine.getParent()).setVisibility(0);
        }
    }

    void nsMoveTab(boolean z) {
        if (z) {
            if (this.nsSandboxSelected) {
                return;
            }
            nsSelectSandbox();
        } else if (this.nsSandboxSelected) {
            selectTab(false);
        }
    }

    public void nsOpenModManager() {
        View view;
        int indexOfChild;
        if (this.nsManager != null || this.launching) {
            return;
        }
        if (gameProcessRunning()) {
            NSBanner.show(this, NSLauncherID.l("Exit the game to manage Sandbox mods."), 0);
            return;
        }
        LinearLayout linearLayout = (LinearLayout) this.landingPage;
        if (linearLayout == null || (view = this.landingCard) == null || (indexOfChild = linearLayout.indexOfChild(view)) < 0) {
            return;
        }
        view.setVisibility(8);
        View view2 = (View) this.bottomLine.getParent();
        view2.setVisibility(8);
        this.nsManager = NSLauncherModManager.open(this, linearLayout, indexOfChild);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(21);
        TextView textView = new TextView(this);
        textView.setText(NSLauncherID.l("BACK"));
        GtaFrontend.stylePill(textView, "B");
        textView.setTextSize(15.0f * GtaFrontend.uiScale(this));
        textView.setOnClickListener(new NSModBackClick(this));
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, view2.getLayoutParams().height));
        this.nsManagerBack = linearLayout2;
    }

    public void nsPlaySplit(boolean z) {
        if (z) {
            nsSelectSandbox();
        } else {
            selectTab(false);
        }
        select();
    }

    public void nsResetGraphicsDefaults() {
        SharedPreferences.Editor edit = this.prefs.edit();
        for (Map.Entry<GtaFrontend.Row, String> entry : this.settingKeys.entrySet()) {
            String value = entry.getValue();
            if (value != null && ("fpsTarget".equals(value) || "gfx_aniso".equals(value) || "gfx_distanceScaling".equals(value) || "gfx_extendedDistance".equals(value) || "gfx_fog".equals(value) || "gfx_fxaa".equals(value) || "gfx_hiresShadows".equals(value) || "gfx_lod".equals(value) || "gfx_longShadows".equals(value) || "gfx_motionBlur".equals(value) || "gfx_popVariety".equals(value) || "gfx_shadowDistance".equals(value) || "gfx_water".equals(value) || "ns_aspect".equals(value) || "ns_gameconfig_profile".equals(value) || "ns_ped_density".equals(value) || "ns_render_scale".equals(value) || "ns_vehicle_density".equals(value) || "quality".equals(value) || "resolution".equals(value) || "textureQuality".equals(value) || "vkDiagAllowShadowMerge".equals(value) || "vkDiagEmulateClipDistance".equals(value) || "vkDiagExactFramebufferPass".equals(value) || "vkDiagFullBarriers".equals(value) || "vkDiagNoAmbientVolumes".equals(value) || "vkDiagNoDepthBounds".equals(value) || "vkDiagNoLocalLights".equals(value) || "vkDiagNoPassMerge".equals(value) || "vkDiagNoRecordMerge".equals(value) || "vkDiagNoRenderPass".equals(value) || "vkDiagNoReplayMerge".equals(value) || "vkDiagNoShadowReveal".equals(value) || "vsync".equals(value) || "vulkanDriver".equals(value) || "gfx_grass".equals(value) || "gfx_particles".equals(value) || "gfx_popDensity".equals(value) || "gfx_postfx".equals(value) || "gfx_reflections".equals(value) || "gfx_shadows".equals(value) || "gfx_softShadows".equals(value) || "gfx_ssao".equals(value) || "low_ram_optimizer".equals(value) || "threadPinning2".equals(value))) {
                GtaFrontend.Row key = entry.getKey();
                if (key instanceof GtaFrontend.OptionRow) {
                    GtaFrontend.OptionRow optionRow = (GtaFrontend.OptionRow) key;
                    int i = 0;
                    if ("quality".equals(value)) {
                        i = 1;
                        GtaFrontend.OptionRow.Listener listener = optionRow.listener;
                        if (listener != null) {
                            listener.changed(1);
                        }
                    } else if ("fpsTarget".equals(value)) {
                        i = 2;
                    }
                    optionRow.setIndex(i);
                }
                edit.remove(value);
            }
        }
        edit.remove("fpsTarget");
        edit.remove("gfx_aniso");
        edit.remove("gfx_distanceScaling");
        edit.remove("gfx_extendedDistance");
        edit.remove("gfx_fog");
        edit.remove("gfx_fxaa");
        edit.remove("gfx_grass");
        edit.remove("gfx_hiresShadows");
        edit.remove("gfx_lod");
        edit.remove("gfx_longShadows");
        edit.remove("gfx_motionBlur");
        edit.remove("gfx_particles");
        edit.remove("gfx_popDensity");
        edit.remove("gfx_popVariety");
        edit.remove("gfx_postfx");
        edit.remove("gfx_reflections");
        edit.remove("gfx_shadowDistance");
        edit.remove("gfx_shadows");
        edit.remove("gfx_softShadows");
        edit.remove("gfx_ssao");
        edit.remove("gfx_water");
        edit.remove("low_ram_optimizer");
        edit.remove("ns_aspect");
        edit.remove("ns_gameconfig_profile");
        edit.remove("ns_ped_density");
        edit.remove("ns_render_scale");
        edit.remove("ns_vehicle_density");
        edit.remove("quality");
        edit.remove("resolution");
        edit.remove("textureQuality");
        edit.remove("threadPinning2");
        edit.remove("vkDiagAllowShadowMerge");
        edit.remove("vkDiagEmulateClipDistance");
        edit.remove("vkDiagExactFramebufferPass");
        edit.remove("vkDiagFullBarriers");
        edit.remove("vkDiagNoAmbientVolumes");
        edit.remove("vkDiagNoDepthBounds");
        edit.remove("vkDiagNoLocalLights");
        edit.remove("vkDiagNoPassMerge");
        edit.remove("vkDiagNoRecordMerge");
        edit.remove("vkDiagNoRenderPass");
        edit.remove("vkDiagNoReplayMerge");
        edit.remove("vkDiagNoShadowReveal");
        edit.remove("vsync");
        edit.remove("vulkanDriver");
        edit.remove("ns_custom_res");
        edit.apply();
        NSGraphicsRestore.requestReset(this.userDir);
        NSBanner.show(this, NSLauncherID.l("Settings reset to default. Applies on next Play."), 0);
    }

    public void nsResumeAutoLaunch(boolean z, String str, String str2) {
        startGame(z, str, str2);
    }

    void nsSelectSandbox() {
        this.nsSandboxSelected = true;
        nsApplyTab(false);
    }

    void nsStartSandbox() {
        this.nsSandbox = true;
        startGame(false);
        this.nsSandbox = false;
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 28741) {
            NSLauncherModManager nSLauncherModManager = this.nsManager;
            if (nSLauncherModManager != null) {
                nSLauncherModManager.receiveZip(i2, intent);
                return;
            }
            return;
        }
        if (NSSaveBackup.result(this, i, i2, intent) || i != REQUEST_DRIVER || i2 != -1 || intent == null || intent.getData() == null) {
            return;
        }
        final Uri data = intent.getData();
        new Thread(new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.42
            final /* synthetic */ LauncherActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                final String f;
                final boolean z;
                try {
                    VulkanDrivers.Driver importPack = VulkanDrivers.importPack(this.this$0, data);
                    this.this$0.prefs.edit().putString("vulkanDriver", importPack.folder).commit();
                    f = NSLauncherID.f(Tr.DRIVER_IMPORTED, importPack.label());
                    z = true;
                } catch (Exception e) {
                    f = NSLauncherID.f(Tr.DRIVER_IMPORT_FAILED, e.getMessage());
                    z = false;
                }
                this.this$0.runOnUiThread(new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.42.1
                    final /* synthetic */ AnonymousClass42 this$1;

                    {
                        this.this$1 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        NSBanner.show(this.this$1.this$0, f, 1);
                        if (z) {
                            this.this$1.this$0.recreate();
                        }
                    }
                });
            }
        }, "driver-import").start();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.nsManager != null) {
            nsCloseModManager();
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        NSLauncherID.init(this);
        NSAutoGpu.normalizeManual(this);
        UiSounds.init(this);
        if (!getIntent().getBooleanExtra(EXTRA_FROM_GAME, false) && gameProcessRunning()) {
            Intent intent = new Intent(this, (Class<?>) GTAVNativeActivity.class);
            intent.addFlags(603979776);
            startActivity(intent);
            finish();
            return;
        }
        this.gameDir = GameFolders.game(this);
        this.userDir = GameFolders.user(this);
        this.commandLineFile = new File(this.userDir, "commandline.txt");
        this.benchmarkRequest = new File(this.userDir, "benchmark.cfg");
        this.benchmarks = new File(this.userDir, "Benchmarks");
        setRequestedOrientation(6);
        getWindow().addFlags(128);
        getWindow().getAttributes().layoutInDisplayCutoutMode = 1;
        SharedPreferences sharedPreferences = getSharedPreferences(PREFS, 0);
        this.prefs = sharedPreferences;
        if (sharedPreferences.contains("password")) {
            this.prefs.edit().remove("password").apply();
        }
        this.gwsc = new GwscClient(this);
        applyServer();
        this.gwsc.setToken(this.prefs.getString("token", ""));
        setContentView(buildUi());
        GtaFrontend.padFocus(getWindow().getDecorView());
        hideSystemBars();
        selectTab(this.prefs.getBoolean("online", false));
        showAccountState();
        if (NSLauncherID.consumeSettings()) {
            selectSettings();
            return;
        }
        if (getIntent() != null) {
            if (getIntent().getBooleanExtra("online", false)) {
                startOnline();
            } else if (getIntent().getBooleanExtra("play", false) || getIntent().hasExtra("args")) {
                startGame(false);
            }
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        NSLauncherModManager nSLauncherModManager = this.nsManager;
        if (nSLauncherModManager != null) {
            nSLauncherModManager.close();
            this.nsManager = null;
        }
        super.onDestroy();
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        this.handler.removeCallbacksAndMessages(null);
        LauncherMusic.pause();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        NSFileAccess.apply(this);
        if (this.launching) {
            this.launching = false;
            View view = this.landingRoot;
            if (view != null) {
                view.setAlpha(1.0f);
            }
            View view2 = this.landingCard;
            if (view2 != null) {
                view2.setScaleX(1.0f);
                this.landingCard.setScaleY(1.0f);
                this.landingCard.setTranslationX(0.0f);
                this.landingCard.setTranslationY(0.0f);
            }
            Iterator<View> it = this.landingChrome.iterator();
            while (it.hasNext()) {
                it.next().setAlpha(1.0f);
            }
            View view3 = this.friendsPanel;
            if (view3 != null) {
                view3.setAlpha(1.0f);
            }
        }
        hideSystemBars();
        refreshState();
        startSlideshow();
        LauncherMusic.play(this);
        startChecks();
        this.handler.post(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.1
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.showFinishedBenchmark();
            }
        });
        this.crashWaitUntil = getIntent().getBooleanExtra(EXTRA_CRASHED, false) ? System.currentTimeMillis() + 15000 : 0L;
        getIntent().removeExtra(EXTRA_CRASHED);
        this.handler.postDelayed(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.2
            @Override // java.lang.Runnable
            public void run() {
                LauncherActivity.this.checkCrash();
            }
        }, this.crashWaitUntil != 0 ? 800L : 1500L);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideSystemBars();
        }
    }

    private void startGame(boolean z, String str) {
        startGame(z, str, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startGame(boolean z, String str, String str2) {
        String str3;
        if (NSAutoGpu.startIfNeeded(this, z, str, str2)) {
            return;
        }
        try {
            InputStream open = getAssets().open("launcher-only");
            try {
                NSBanner.show(this, NSLauncherID.t(Tr.LAUNCHER_ONLY), 1);
                if (open != null) {
                    open.close();
                }
            } finally {
            }
        } catch (IOException unused) {
            if (!LocalGameData.ready(this)) {
                chooseGameLocation();
                return;
            }
            if (z) {
                this.prefs.edit().putLong("benchmarkStarted", System.currentTimeMillis()).commit();
            }
            if (z && !writeFile(this.benchmarkRequest, "enabled=1\nframe_times=1\niterations=1\npass=-1\n")) {
                NSBanner.show(this, NSLauncherID.f(Tr.WRITE_FAILED, this.benchmarkRequest), 1);
                return;
            }
            final Intent intent = new Intent(this, (Class<?>) GTAVNativeActivity.class);
            if (getIntent() != null) {
                intent.putExtras(getIntent());
            }
            LaunchProfiles.setSandbox(intent, this.nsSandbox);
            LaunchProfiles.setGameconfigProfile(this, intent);
            nsPassAspect(intent);
            nsPassPopulation(intent);
            intent.removeExtra("gwscLaunchToken");
            intent.removeExtra("gwscLaunchEmail");
            if (str2 != null) {
                intent.putExtra("gwscLaunchToken", str2);
                intent.putExtra("gwscLaunchEmail", this.prefs.getString("email", ""));
            }
            if (str != null) {
                String stringExtra = intent.getStringExtra("args");
                if (stringExtra != null && !stringExtra.trim().isEmpty()) {
                    str = stringExtra + " " + str;
                }
                intent.putExtra("args", str);
            }
            String stringExtra2 = intent.getStringExtra("args");
            if (intent.getBooleanExtra("play", false)) {
                str3 = "";
            } else {
                str3 = settingsArgs(stringExtra2 == null ? "" : stringExtra2);
            }
            if (!str3.isEmpty()) {
                if (stringExtra2 != null && !stringExtra2.trim().isEmpty()) {
                    str3 = stringExtra2 + " " + str3;
                }
                intent.putExtra("args", str3);
            }
            intent.removeExtra("vulkanDriver");
            try {
                String environment = VulkanDrivers.environment(this, this.prefs.getString("vulkanDriver", ""));
                if (environment != null) {
                    intent.putExtra("vulkanDriver", environment);
                    NSAutoGpu.markIntent(this, intent);
                }
                if (environment == null && !VulkanDrivers.systemHas13(this)) {
                    dialog(NSLauncherID.t(Tr.VULKAN_REQUIRED)).setMessage(NSLauncherID.f(Tr.VULKAN_OLD_DRIVER, VulkanDrivers.systemVersion(this))).setPositiveButton(NSLauncherID.t(Tr.IMPORT_DRIVER), new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.LauncherActivity.95
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                            LauncherActivity.this.pickDriver();
                        }
                    }).setNegativeButton(NSLauncherID.t(Tr.BACK), null).show();
                    return;
                }
                if (LaunchProfiles.prepare(this, GameFolders.user(this), this.nsSandbox)) {
                    intent.addFlags(603979776);
                    LauncherMusic.stop();
                    final Runnable runnable = new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.96
                        final /* synthetic */ LauncherActivity this$0;

                        {
                            this.this$0 = this;
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            this.this$0.startActivity(intent);
                            this.this$0.finish();
                            this.this$0.overridePendingTransition(0, 0);
                            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherActivity.96.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    if (DownloadService.isRunning()) {
                                        return;
                                    }
                                    Process.killProcess(Process.myPid());
                                }
                            }, 1500L);
                        }
                    };
                    if (this.landingRoot != null && !z && !getIntent().getBooleanExtra("play", false)) {
                        if (this.launching) {
                            return;
                        }
                        this.launching = true;
                        View view = this.friendsPanel;
                        if (view != null) {
                            view.animate().alpha(0.0f).setDuration(250L).start();
                        }
                        getWindow().setBackgroundDrawable(new ColorDrawable(-16777216));
                        Iterator<View> it = this.landingChrome.iterator();
                        while (it.hasNext()) {
                            it.next().animate().alpha(0.0f).setDuration(300L).start();
                        }
                        View view2 = this.landingCard;
                        if (view2 != null && view2.getWidth() > 0 && this.landingCard.getHeight() > 0) {
                            this.landingPage.setClipChildren(false);
                            this.landingPage.setClipToPadding(false);
                            this.landingCard.getLocationOnScreen(new int[2]);
                            this.landingRoot.getLocationOnScreen(new int[2]);
                            float width = this.landingCard.getWidth();
                            float height = this.landingCard.getHeight();
                            float width2 = this.landingRoot.getWidth();
                            float height2 = this.landingRoot.getHeight();
                            float max = Math.max(width2 / width, height2 / height);
                            this.landingCard.animate().scaleX(max).scaleY(max).translationX((r10[0] + (width2 / 2.0f)) - (r12[0] + (width / 2.0f))).translationY((r10[1] + (height2 / 2.0f)) - (r12[1] + (height / 2.0f))).setDuration(500L).setInterpolator(new DecelerateInterpolator(1.6f)).start();
                        }
                        this.handler.postDelayed(new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherActivity.97
                            final /* synthetic */ LauncherActivity this$0;

                            {
                                this.this$0 = this;
                            }

                            @Override // java.lang.Runnable
                            public void run() {
                                this.this$0.landingRoot.animate().alpha(0.0f).setDuration(380L).withEndAction(runnable).start();
                            }
                        }, 850L);
                        return;
                    }
                    runnable.run();
                }
            } catch (IOException e) {
                NSBanner.show(this, NSLauncherID.f(Tr.DRIVER_IMPORT_FAILED, e.getMessage()), 1);
            }
        }
    }
}
