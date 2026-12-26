package com.thegwchr.fuzzy;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.app.PendingIntent;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.system.Os;
import android.util.Property;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.thegwchr.fuzzy.DepotDownloader;
import com.thegwchr.fuzzy.GameImport;
import com.thegwchr.fuzzy.GtaFrontend;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import javax.net.ssl.HttpsURLConnection;
import me.zhanghai.android.libarchive.Archive;
import me.zhanghai.android.libarchive.ArchiveEntry;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class UpdateActivity extends Activity {
    private static final String COMPLETE_MARKER = "preload-complete";
    private static final int ORANGE = -678365;
    private static final int ORANGE_DARK = -2521574;
    private static final int PANEL = -871691507;
    private static final int REQUEST_IMPORT = 2700;
    private static final int REQUEST_IMPORT_ZIP = 2701;
    private static final int TEXT_DIM = -4671304;
    private int backgroundIndex;
    private boolean compact;
    private boolean complete;
    private Bitmap cover;
    private ImageView coverView;
    private Button downloadButton;
    private Button importButton;
    private URL indexUrl;
    private long lastImportProgress;
    private ImageView[] layers;
    private ProgressBar progress;
    private boolean running;
    private Button serverButton;
    private TextView status;
    private boolean updateAvailable;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final List<Bitmap> backgrounds = new ArrayList();
    private final Runnable nextBackground = new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.7
        @Override // java.lang.Runnable
        public void run() {
            UpdateActivity.this.handler.removeCallbacks(this);
            if (UpdateActivity.this.backgrounds.isEmpty()) {
                return;
            }
            if (UpdateActivity.this.backgrounds.size() >= 2 || UpdateActivity.this.backgroundIndex != 0) {
                UpdateActivity updateActivity = UpdateActivity.this;
                updateActivity.backgroundIndex = (updateActivity.backgroundIndex + 1) % UpdateActivity.this.backgrounds.size();
                final ImageView imageView = UpdateActivity.this.layers[0];
                final ImageView imageView2 = UpdateActivity.this.layers[1];
                imageView2.setImageBitmap((Bitmap) UpdateActivity.this.backgrounds.get(UpdateActivity.this.backgroundIndex));
                imageView2.setScaleX(1.0f);
                imageView2.setScaleY(1.0f);
                AnimatorSet animatorSet = new AnimatorSet();
                Property property = View.ALPHA;
                animatorSet.playTogether(ObjectAnimator.ofFloat(imageView2, (Property<ImageView, Float>) property, 0.0f, 1.0f), ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) property, 1.0f, 0.0f));
                animatorSet.setDuration(1400L);
                animatorSet.addListener(new AnimatorListenerAdapter(this) { // from class: com.thegwchr.fuzzy.UpdateActivity.7.1
                    final /* synthetic */ AnonymousClass7 this$1;

                    {
                        this.this$1 = this;
                    }

                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        UpdateActivity.this.layers[0] = imageView2;
                        UpdateActivity.this.layers[1] = imageView;
                        UpdateActivity.this.drift(imageView2);
                    }
                });
                animatorSet.start();
                if (UpdateActivity.this.backgrounds.size() > 1) {
                    UpdateActivity.this.handler.postDelayed(this, 9000L);
                }
            }
        }
    };

    private View buildUi() {
        float f;
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-16777216);
        this.compact = getResources().getConfiguration().screenHeightDp < 600;
        loadBackgrounds(this.backgrounds, "launcher/background");
        this.cover = loadAsset("launcher/cover.png");
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(this.compact ? 28.0f : 44.0f), dp(this.compact ? 10.0f : 16.0f), dp(this.compact ? 28.0f : 44.0f), dp(this.compact ? 8.0f : 14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(16);
        float f2 = 15.0f;
        TextView text = GtaFrontend.text(this, Tr.t(Tr.TAB_STORY), 15.0f, -16777216, false);
        text.setBackgroundColor(-1);
        text.setGravity(17);
        text.setPadding(dp(12.0f), 0, dp(12.0f), 0);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(-2, dp(30.0f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, dp(this.compact ? 44.0f : 52.0f)));
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.setBackgroundColor(-15658735);
        int i = 2;
        this.layers = new ImageView[2];
        int i2 = 0;
        while (true) {
            float f3 = 0.0f;
            f = f2;
            if (i2 >= i) {
                break;
            }
            ImageView imageView = new ImageView(this);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            if (i2 == 0) {
                f3 = 1.0f;
            }
            imageView.setAlpha(f3);
            frameLayout2.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
            this.layers[i2] = imageView;
            i2++;
            f2 = f;
            i = 2;
        }
        if (!this.backgrounds.isEmpty()) {
            this.layers[0].setImageBitmap(this.backgrounds.get(0));
        }
        View view = new View(this);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.BL_TR, new int[]{-536870912, 1610612736, 0}));
        frameLayout2.addView(view, new FrameLayout.LayoutParams(-1, -1));
        if (this.cover != null) {
            ImageView imageView2 = new ImageView(this);
            this.coverView = imageView2;
            imageView2.setImageBitmap(this.cover);
            this.coverView.setAdjustViewBounds(true);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(dp(this.compact ? 110.0f : 150.0f), -2, 8388659);
            layoutParams.setMargins(dp(20.0f), dp(20.0f), 0, 0);
            frameLayout2.addView(this.coverView, layoutParams);
        }
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        TextView text2 = GtaFrontend.text(this, "Grand Theft Auto V", this.compact ? 22.0f : 28.0f, -1, true);
        text2.setShadowLayer(dp(3.0f), 0.0f, dp(1.0f), -1073741824);
        linearLayout3.addView(text2);
        TextView makeStatus = makeStatus();
        this.status = makeStatus;
        makeStatus.setTextColor(-1);
        this.status.setTypeface(GtaFrontend.font(this));
        this.status.setTextSize(this.compact ? 13.0f : f);
        this.status.setPadding(0, dp(4.0f), 0, 0);
        this.status.setMaxWidth(dp(460.0f));
        this.status.setShadowLayer(dp(3.0f), 0.0f, dp(1.0f), -1073741824);
        linearLayout3.addView(this.status);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 8388691);
        layoutParams2.setMargins(dp(20.0f), 0, dp(20.0f), dp(this.compact ? 14.0f : 22.0f));
        frameLayout2.addView(linearLayout3, layoutParams2);
        ProgressBar progressBar = new ProgressBar(this, null, R.attr.progressBarStyleHorizontal);
        this.progress = progressBar;
        progressBar.setMax(1000);
        this.progress.setProgress(0);
        this.progress.setProgressTintList(ColorStateList.valueOf(-1));
        this.progress.setProgressBackgroundTintList(ColorStateList.valueOf(1090519039));
        frameLayout2.addView(this.progress, new FrameLayout.LayoutParams(-1, dp(4.0f), 80));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams3.topMargin = dp(4.0f);
        linearLayout.addView(frameLayout2, layoutParams3);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setGravity(16);
        TextView text3 = GtaFrontend.text(this, "Grand Theft Auto V", 13.0f, -1, false);
        text3.setSingleLine(true);
        linearLayout4.addView(text3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Button button = new Button(this);
        this.serverButton = button;
        button.setText(Tr.t(Tr.SERVER));
        GtaFrontend.stylePill(this.serverButton, "X");
        this.serverButton.setTextSize(GtaFrontend.uiScale(this) * f);
        this.serverButton.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.UpdateActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (UpdateActivity.this.running) {
                    return;
                }
                MirrorPicker.show(UpdateActivity.this, new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                    }
                }, false);
            }
        });
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.rightMargin = dp(10.0f);
        linearLayout4.addView(this.serverButton, layoutParams4);
        Button button2 = new Button(this);
        this.importButton = button2;
        button2.setText(Tr.t(Tr.IMPORT_FILES));
        GtaFrontend.stylePill(this.importButton, "Y");
        this.importButton.setTextSize(GtaFrontend.uiScale(this) * f);
        this.importButton.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.UpdateActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (UpdateActivity.this.running) {
                    return;
                }
                new GtaFrontend.Builder(UpdateActivity.this, Tr.t(Tr.IMPORT_FILES)).setItems(new String[]{Tr.t(Tr.IMPORT_FOLDER), Tr.t(Tr.IMPORT_ZIP)}, new DialogInterface.OnClickListener() { // from class: com.thegwchr.fuzzy.UpdateActivity.2.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        try {
                            if (i3 == 0) {
                                UpdateActivity.this.startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT_TREE"), UpdateActivity.REQUEST_IMPORT);
                            } else {
                                UpdateActivity.this.startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("*/*").putExtra("android.intent.extra.MIME_TYPES", new String[]{"application/zip", "application/x-zip-compressed", "application/octet-stream"}), UpdateActivity.REQUEST_IMPORT_ZIP);
                            }
                        } catch (Exception e) {
                            UpdateActivity.this.show(Tr.t(Tr.DOWNLOAD_STOPPED) + " " + e.getMessage());
                        }
                    }
                }).show();
            }
        });
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams5.rightMargin = dp(10.0f);
        linearLayout4.addView(this.importButton, layoutParams5);
        Button button3 = new Button(this);
        button3.setText(Tr.t(Tr.BACK));
        GtaFrontend.stylePill(button3, "B");
        button3.setTextSize(GtaFrontend.uiScale(this) * f);
        button3.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.UpdateActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                UpdateActivity.this.finish();
            }
        });
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams6.rightMargin = dp(10.0f);
        linearLayout4.addView(button3, layoutParams6);
        Button button4 = new Button(this);
        this.downloadButton = button4;
        button4.setText(Tr.t(Tr.DOWNLOAD));
        GtaFrontend.stylePill(this.downloadButton, "A");
        this.downloadButton.setTextSize(GtaFrontend.uiScale(this) * f);
        this.downloadButton.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.UpdateActivity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                UpdateActivity.this.startDownload();
            }
        });
        linearLayout4.addView(this.downloadButton);
        linearLayout.addView(linearLayout4, new LinearLayout.LayoutParams(-1, dp(this.compact ? 44.0f : 52.0f)));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        frameLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.UpdateActivity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (UpdateActivity.this.downloadButton.getVisibility() == 0 && UpdateActivity.this.downloadButton.isEnabled()) {
                    UpdateActivity.this.startDownload();
                }
            }
        });
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String buttonLabel() {
        return gameFilesMissing() ? this.updateAvailable ? Tr.t(Tr.UPDATE_AND_PLAY) : Tr.t(Tr.DOWNLOAD) : this.updateAvailable ? Tr.t(Tr.UPDATE) : Tr.t(Tr.CHECK_UPDATES);
    }

    private void checkForUpdate() {
        new Thread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.9
            @Override // java.lang.Runnable
            public void run() {
                try {
                    URL indexUrl = Origins.indexUrl(UpdateActivity.this);
                    if (!"https".equals(indexUrl.getProtocol())) {
                        return;
                    }
                    HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(Uri.parse(indexUrl.toString()).buildUpon().appendQueryParameter("check", Long.toString(System.currentTimeMillis())).build().toString()).openConnection();
                    httpsURLConnection.setConnectTimeout(10000);
                    httpsURLConnection.setReadTimeout(10000);
                    final boolean z = false;
                    httpsURLConnection.setInstanceFollowRedirects(false);
                    try {
                        InputStream inputStream = httpsURLConnection.getInputStream();
                        try {
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                            byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
                            while (true) {
                                int read = inputStream.read(bArr);
                                if (read == -1) {
                                    JSONObject jSONObject = new JSONObject(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                                    DepotState.validate(UpdateActivity.this, jSONObject);
                                    final boolean ready = DepotState.ready(UpdateActivity.this);
                                    String trim = jSONObject.optString("gameApp", "").trim();
                                    JSONObject optJSONObject = jSONObject.optJSONObject("apk");
                                    if (jSONObject.getInt("schema") == 1 && !trim.isEmpty() && (optJSONObject == null || (trim.equals(optJSONObject.optString("url")) && AppUpdate.isNewer(UpdateActivity.this, optJSONObject)))) {
                                        z = true;
                                    }
                                    inputStream.close();
                                    httpsURLConnection.disconnect();
                                    UpdateActivity.this.runOnUiThread(new Runnable(this) { // from class: com.thegwchr.fuzzy.UpdateActivity.9.1
                                        final /* synthetic */ AnonymousClass9 this$1;

                                        {
                                            this.this$1 = this;
                                        }

                                        @Override // java.lang.Runnable
                                        public void run() {
                                            UpdateActivity.this.updateAvailable = z;
                                            if (UpdateActivity.this.running) {
                                                return;
                                            }
                                            UpdateActivity.this.complete = ready;
                                            UpdateActivity.this.refreshState();
                                        }
                                    });
                                    return;
                                }
                                if (byteArrayOutputStream.size() + read > 2097152) {
                                    throw new IOException("Index too large");
                                }
                                byteArrayOutputStream.write(bArr, 0, read);
                            }
                        } finally {
                        }
                    } catch (Throwable th) {
                        httpsURLConnection.disconnect();
                        throw th;
                    }
                } catch (Exception unused) {
                }
            }
        }, "preload-update-check").start();
    }

    private File destination(File file, JSONObject jSONObject) throws Exception {
        String string = jSONObject.getString("path");
        File canonicalFile = new File(file, string).getCanonicalFile();
        if (!canonicalFile.getPath().equals(file.getPath() + "/" + string) || string.endsWith(".fuzzy-part") || string.contains("\\")) {
            throw new IOException("Invalid asset path");
        }
        return canonicalFile;
    }

    /* JADX WARN: Removed duplicated region for block: B:74:0x013b  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x0141  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void downloadDepot(JSONObject jSONObject) throws Exception {
        boolean z;
        JSONArray jSONArray;
        String str;
        String str2;
        DepotDownloader.Verified verified;
        File file;
        boolean z2;
        long j;
        File canonicalFile = GameFolders.game(this).getCanonicalFile();
        if (!canonicalFile.mkdirs() && !canonicalFile.isDirectory()) {
            throw new IOException("Cannot create " + canonicalFile);
        }
        JSONArray jSONArray2 = jSONObject.getJSONArray("files");
        HashSet hashSet = new HashSet();
        long j2 = 0;
        long j3 = 0;
        for (int i = 0; i < jSONArray2.length(); i++) {
            JSONObject jSONObject2 = jSONArray2.getJSONObject(i);
            if (!hashSet.add(destination(canonicalFile, jSONObject2))) {
                throw new IOException("Duplicate asset path");
            }
            j3 = Math.addExact(j3, length(jSONObject2));
        }
        if (hashSet.isEmpty()) {
            throw new IOException("Empty depot");
        }
        String sha256 = sha256(jSONArray2.toString().getBytes(StandardCharsets.UTF_8));
        File file2 = new File(getFilesDir(), COMPLETE_MARKER);
        if (DepotState.ready(this)) {
            this.complete = true;
            runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.12
                @Override // java.lang.Runnable
                public void run() {
                    UpdateActivity.this.progress.setProgress(1000);
                }
            });
            show(Tr.t(Tr.PRELOAD_VERIFIED));
        } else {
            DepotDownloader.Verified verified2 = new DepotDownloader.Verified(this);
            ArrayList arrayList = new ArrayList();
            int i2 = 0;
            while (i2 < jSONArray2.length()) {
                JSONObject jSONObject3 = jSONArray2.getJSONObject(i2);
                File destination = destination(canonicalFile, jSONObject3);
                long length = length(jSONObject3);
                String string = jSONObject3.getString("sha256");
                File file3 = canonicalFile;
                if (!string.matches("[0-9a-f]{64}")) {
                    throw new IOException("Invalid SHA-256");
                }
                String string2 = jSONObject3.getString("path");
                if (destination.isFile() && destination.length() == length) {
                    DepotDownloader.Verified verified3 = verified2;
                    boolean known = verified3.known(string2, destination, length, string);
                    jSONArray = jSONArray2;
                    str = string2;
                    verified = verified3;
                    file = destination;
                    str2 = string;
                    if (known) {
                        z2 = true;
                        if (z2 && file.isFile() && file.length() == length) {
                            j = j2;
                            show(Tr.f(Tr.CHECKING_FILE, file.getName()));
                            z2 = matches(file, str2);
                            if (z2) {
                                verified.remember(str, file, str2);
                            }
                        } else {
                            j = j2;
                        }
                        if (z2) {
                            File file4 = file;
                            arrayList.add(new DepotDownloader.Item(file4, str, length, str2, new URL(this.indexUrl, jSONObject3.getString("url"))));
                            j2 = j;
                        } else {
                            j2 = j + length;
                            report(j2, j3);
                        }
                        i2++;
                        verified2 = verified;
                        jSONArray2 = jSONArray;
                        canonicalFile = file3;
                    }
                } else {
                    jSONArray = jSONArray2;
                    str = string2;
                    str2 = string;
                    verified = verified2;
                    file = destination;
                }
                z2 = false;
                if (z2) {
                }
                j = j2;
                if (z2) {
                }
                i2++;
                verified2 = verified;
                jSONArray2 = jSONArray;
                canonicalFile = file3;
            }
            long j4 = j2;
            DepotDownloader.Verified verified4 = verified2;
            if (arrayList.isEmpty()) {
                z = true;
            } else {
                show(Tr.f(Tr.DOWNLOADING_FROM, this.indexUrl.getHost()));
                z = true;
                new DepotDownloader(new DepotDownloader.Opener() { // from class: com.thegwchr.fuzzy.y
                    @Override // com.thegwchr.fuzzy.DepotDownloader.Opener
                    public final HttpURLConnection open(URL url) {
                        HttpsURLConnection open;
                        open = UpdateActivity.this.open(url);
                        return open;
                    }
                }, new DepotDownloader.Progress() { // from class: com.thegwchr.fuzzy.z
                    @Override // com.thegwchr.fuzzy.DepotDownloader.Progress
                    public final void report(long j5, long j6) {
                        UpdateActivity.this.report(j5, j6);
                    }
                }, verified4).download(arrayList, j4, j3);
            }
            if (!writeText(file2, sha256)) {
                throw new IOException("Cannot record the preload");
            }
            this.complete = z;
        }
        String trim = jSONObject.optString("gameApp", "").trim();
        JSONObject optJSONObject = jSONObject.optJSONObject("apk");
        if (trim.isEmpty()) {
            runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.13
                @Override // java.lang.Runnable
                public void run() {
                    UpdateActivity.this.setPrepared();
                }
            });
            return;
        }
        if (optJSONObject != null && !trim.equals(optJSONObject.getString("url"))) {
            throw new IOException("gameApp does not match the APK metadata");
        }
        if (optJSONObject != null && !AppUpdate.isNewer(this, optJSONObject)) {
            show(Tr.t(Tr.UP_TO_DATE));
            return;
        }
        if (!getPackageManager().canRequestPackageInstalls()) {
            show(Tr.t(Tr.ALLOW_INSTALLS));
            runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.14
                @Override // java.lang.Runnable
                public void run() {
                    UpdateActivity.this.startActivity(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + UpdateActivity.this.getPackageName())));
                }
            });
            return;
        }
        show(Tr.t(Tr.DOWNLOADING_UPDATE));
        File file5 = new File(getCacheDir(), "fuzzy-update.apk");
        if (optJSONObject != null) {
            fetch(optJSONObject, file5, 0L, length(optJSONObject));
            install(file5, optJSONObject.getInt("versionCode"));
            return;
        }
        downloadGameApp(trim, file5);
        PackageInfo packageArchiveInfo = getPackageManager().getPackageArchiveInfo(file5.getPath(), 0);
        if (packageArchiveInfo == null || packageArchiveInfo.getLongVersionCode() > 2147483647L) {
            throw new IOException("Invalid update APK");
        }
        install(file5, (int) packageArchiveInfo.getLongVersionCode());
    }

    private void downloadGameApp(String str, File file) throws Exception {
        File file2 = new File(getCacheDir(), "fuzzy-update.download");
        HttpsURLConnection open = open(new URL(this.indexUrl, str));
        try {
            if (open.getResponseCode() != 200) {
                throw new IOException("Update download HTTP " + open.getResponseCode());
            }
            long contentLengthLong = open.getContentLengthLong();
            InputStream inputStream = open.getInputStream();
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    byte[] bArr = new byte[Archive.FORMAT_ISO9660];
                    long j = 0;
                    long j2 = 0;
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read == -1) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, read);
                        j += read;
                        long elapsedRealtime = SystemClock.elapsedRealtime();
                        if (contentLengthLong > 0 && elapsedRealtime - j2 >= 250) {
                            report(j, contentLengthLong);
                            j2 = elapsedRealtime;
                        }
                    }
                    fileOutputStream.getFD().sync();
                    fileOutputStream.close();
                    inputStream.close();
                    if (contentLengthLong >= 0 && j != contentLengthLong) {
                        throw new IOException("Incomplete update download");
                    }
                    Os.rename(file2.getPath(), file.getPath());
                    open.disconnect();
                } finally {
                }
            } finally {
            }
        } catch (Throwable th) {
            open.disconnect();
            throw th;
        }
    }

    private int dp(float f) {
        return Math.round(TypedValue.applyDimension(1, f, getResources().getDisplayMetrics()));
    }

    private Drawable drawnCheck() {
        final int dp = dp(20.0f);
        Drawable drawable = new Drawable(this) { // from class: com.thegwchr.fuzzy.UpdateActivity.8
            private final Paint paint = new Paint(1);
            final /* synthetic */ UpdateActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                Rect bounds = getBounds();
                this.paint.setColor(-11740828);
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(bounds.width() * 0.14f);
                this.paint.setStrokeCap(Paint.Cap.ROUND);
                this.paint.setStrokeJoin(Paint.Join.ROUND);
                Path path = new Path();
                path.moveTo(bounds.left + (bounds.width() * 0.18f), bounds.top + (bounds.height() * 0.52f));
                path.lineTo(bounds.left + (bounds.width() * 0.42f), bounds.top + (bounds.height() * 0.76f));
                path.lineTo(bounds.left + (bounds.width() * 0.84f), bounds.top + (bounds.height() * 0.28f));
                canvas.drawPath(path, this.paint);
            }

            @Override // android.graphics.drawable.Drawable
            public int getIntrinsicHeight() {
                return dp;
            }

            @Override // android.graphics.drawable.Drawable
            public int getIntrinsicWidth() {
                return dp;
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
        drawable.setBounds(0, 0, dp, dp);
        return drawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drift(ImageView imageView) {
        imageView.animate().scaleX(1.08f).scaleY(1.08f).setDuration(10000L).start();
    }

    /* JADX WARN: Code restructure failed: missing block: B:118:0x013b, code lost:
    
        if (("bytes " + r8 + "-" + (r2 - 1) + "/" + r2).equals(r1.getHeaderField("Content-Range")) != false) goto L47;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void fetch(JSONObject jSONObject, File file, long j, long j2) throws Exception {
        File file2;
        HttpsURLConnection httpsURLConnection;
        int responseCode;
        FileOutputStream fileOutputStream;
        long j3;
        long length = length(jSONObject);
        String string = jSONObject.getString("sha256");
        if (!string.matches("[0-9a-f]{64}")) {
            throw new IOException("Invalid SHA-256");
        }
        show(Tr.f(Tr.CHECKING_FILE, file.getName()));
        if (file.isFile() && file.length() == length) {
            file2 = file;
            if (matches(file2, string)) {
                return;
            }
        } else {
            file2 = file;
        }
        File canonicalFile = file2.getParentFile().getCanonicalFile();
        if (!canonicalFile.mkdirs() && !canonicalFile.isDirectory()) {
            throw new IOException("Cannot create " + canonicalFile);
        }
        File file3 = new File(canonicalFile, file2.getName() + "." + string + ".fuzzy-part");
        if (!file3.getCanonicalFile().equals(file3)) {
            throw new IOException("Invalid partial file path");
        }
        if (file3.length() > length && !file3.delete()) {
            throw new IOException("Cannot reset partial file");
        }
        long length2 = file3.length();
        if (canonicalFile.getUsableSpace() < length - length2) {
            throw new IOException("Not enough free space");
        }
        if (length2 < length || !file3.isFile()) {
            HttpsURLConnection open = open(new URL(this.indexUrl, jSONObject.getString("url")));
            long j4 = 0;
            if (length2 > 0) {
                open.setRequestProperty("Range", "bytes=" + length2 + "-");
            }
            try {
                responseCode = open.getResponseCode();
            } catch (Throwable th) {
                th = th;
                httpsURLConnection = open;
            }
            try {
                if (responseCode != 200) {
                    if (length2 != 0 && responseCode == 206) {
                    }
                    throw new IOException("Unexpected download response " + responseCode);
                }
                length2 = 0;
                InputStream inputStream = open.getInputStream();
                try {
                    fileOutputStream = new FileOutputStream(file3, length2 > 0);
                } catch (Throwable th2) {
                    th = th2;
                    httpsURLConnection = open;
                }
                try {
                    try {
                        byte[] bArr = new byte[Archive.FORMAT_ISO9660];
                        while (true) {
                            int read = inputStream.read(bArr);
                            if (read == -1) {
                                j3 = length;
                                HttpsURLConnection httpsURLConnection2 = open;
                                fileOutputStream.getFD().sync();
                                fileOutputStream.close();
                                inputStream.close();
                                httpsURLConnection2.disconnect();
                                break;
                            }
                            long j5 = length;
                            httpsURLConnection = open;
                            long j6 = read;
                            if (j6 > j5 - length2) {
                                throw new IOException("Download exceeds declared size");
                            }
                            try {
                                fileOutputStream.write(bArr, 0, read);
                                length2 += j6;
                                long elapsedRealtime = SystemClock.elapsedRealtime();
                                if (elapsedRealtime - j4 >= 250) {
                                    report(j + length2, j2);
                                    j4 = elapsedRealtime;
                                }
                                open = httpsURLConnection;
                                length = j5;
                            } catch (Throwable th3) {
                                th = th3;
                                Throwable th4 = th;
                                try {
                                    fileOutputStream.close();
                                    throw th4;
                                } catch (Throwable th5) {
                                    th4.addSuppressed(th5);
                                    throw th4;
                                }
                            }
                        }
                    } catch (Throwable th6) {
                        th = th6;
                        httpsURLConnection = open;
                    }
                } catch (Throwable th7) {
                    th = th7;
                    Throwable th8 = th;
                    if (inputStream == null) {
                        throw th8;
                    }
                    try {
                        inputStream.close();
                        throw th8;
                    } catch (Throwable th9) {
                        th8.addSuppressed(th9);
                        throw th8;
                    }
                }
            } catch (Throwable th10) {
                th = th10;
                httpsURLConnection.disconnect();
                throw th;
            }
        } else {
            j3 = length;
        }
        if (file3.length() != j3) {
            throw new IOException("Incomplete download");
        }
        if (matches(file3, string)) {
            Os.rename(file3.getPath(), file2.getPath());
        } else {
            if (!file3.delete()) {
                throw new IOException("Cannot remove corrupt download");
            }
            throw new IOException("SHA-256 mismatch for " + file2.getName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONObject fetchIndex() throws Exception {
        show(Tr.t(Tr.SELECTING_MIRROR));
        URL indexUrl = Origins.indexUrl(this);
        this.indexUrl = indexUrl;
        show(Tr.f(Tr.SELECTED_MIRROR, indexUrl.getHost()));
        HttpsURLConnection open = open(new URL(Uri.parse(this.indexUrl.toString()).buildUpon().appendQueryParameter("check", Long.toString(System.currentTimeMillis())).build().toString()));
        try {
            InputStream inputStream = open.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read == -1) {
                        JSONObject jSONObject = new JSONObject(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                        inputStream.close();
                        open.disconnect();
                        DepotState.save(this, jSONObject);
                        return jSONObject;
                    }
                    if (byteArrayOutputStream.size() + read > 2097152) {
                        throw new IOException("Index too large");
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
            } finally {
            }
        } catch (Throwable th) {
            open.disconnect();
            throw th;
        }
    }

    private boolean gameFilesMissing() {
        return !DepotState.ready(this);
    }

    private void hideSystemBars() {
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void importProgress(final long j, final long j2) {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        if (j == j2 || elapsedRealtime - this.lastImportProgress >= 250) {
            this.lastImportProgress = elapsedRealtime;
            runOnUiThread(new Runnable(this) { // from class: com.thegwchr.fuzzy.UpdateActivity.15
                final /* synthetic */ UpdateActivity this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    ProgressBar progressBar = this.this$0.progress;
                    long j3 = j2;
                    progressBar.setProgress(j3 == 0 ? 0 : (int) ((j * 1000.0d) / j3));
                }
            });
        }
    }

    private void install(File file, int i) throws Exception {
        PackageInfo packageArchiveInfo = getPackageManager().getPackageArchiveInfo(file.getPath(), 0);
        getPackageManager().getPackageInfo(getPackageName(), 0).getLongVersionCode();
        if (packageArchiveInfo != null && getPackageName().equals(packageArchiveInfo.packageName)) {
            long j = i;
            if (packageArchiveInfo.getLongVersionCode() == j && AppUpdate.installable(this, j)) {
                PackageInstaller packageInstaller = getPackageManager().getPackageInstaller();
                PackageInstaller.SessionParams sessionParams = new PackageInstaller.SessionParams(1);
                sessionParams.setAppPackageName(getPackageName());
                int createSession = packageInstaller.createSession(sessionParams);
                try {
                    PackageInstaller.Session openSession = packageInstaller.openSession(createSession);
                    try {
                        FileInputStream fileInputStream = new FileInputStream(file);
                        try {
                            OutputStream openWrite = openSession.openWrite("base.apk", 0L, file.length());
                            try {
                                byte[] bArr = new byte[Archive.FORMAT_ISO9660];
                                while (true) {
                                    int read = fileInputStream.read(bArr);
                                    if (read == -1) {
                                        break;
                                    } else {
                                        openWrite.write(bArr, 0, read);
                                    }
                                }
                                openSession.fsync(openWrite);
                                if (openWrite != null) {
                                    openWrite.close();
                                }
                                fileInputStream.close();
                                openSession.commit(PendingIntent.getBroadcast(this, createSession, new Intent(this, (Class<?>) InstallResult.class), 167772160).getIntentSender());
                                show(Tr.t(Tr.CONFIRM_INSTALL));
                                openSession.close();
                                return;
                            } finally {
                            }
                        } finally {
                        }
                    } finally {
                    }
                } catch (Exception e) {
                    packageInstaller.abandonSession(createSession);
                    throw e;
                }
            }
        }
        throw new IOException("APK package or version does not match this release");
    }

    private long length(JSONObject jSONObject) throws Exception {
        long j = jSONObject.getLong("bytes");
        if (j >= 0) {
            return j;
        }
        throw new IOException("Invalid file size");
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

    private Button makeButton(String str, boolean z) {
        Button button = new Button(this);
        button.setText(str);
        button.setAllCaps(z);
        button.setTextColor(z ? -16777216 : -1);
        button.setTypeface(Typeface.create("sans-serif-condensed", 1));
        button.setTextSize(z ? 22.0f : 13.0f);
        button.setLetterSpacing(z ? 0.18f : 0.02f);
        button.setStateListAnimator(null);
        button.setPadding(dp(8.0f), 0, dp(8.0f), 0);
        if (!z) {
            button.setMaxLines(1);
            button.setAutoSizeTextTypeUniformWithConfiguration(9, 13, 1, 2);
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(z ? 4.0f : 3.0f));
        if (z) {
            gradientDrawable.setColors(new int[]{ORANGE, ORANGE_DARK});
            gradientDrawable.setOrientation(GradientDrawable.Orientation.TOP_BOTTOM);
        } else {
            gradientDrawable.setColor(PANEL);
            gradientDrawable.setStroke(dp(1.0f), 1090519039);
        }
        button.setBackground(gradientDrawable);
        button.setOnTouchListener(new View.OnTouchListener() { // from class: com.thegwchr.fuzzy.UpdateActivity.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 0) {
                    view.animate().scaleX(0.97f).scaleY(0.97f).setDuration(80L).start();
                    return false;
                }
                if (motionEvent.getAction() != 1 && motionEvent.getAction() != 3) {
                    return false;
                }
                view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(120L).start();
                return false;
            }
        });
        return button;
    }

    private TextView makeStatus() {
        TextView textView = new TextView(this);
        textView.setTextColor(TEXT_DIM);
        textView.setTextSize(12.0f);
        textView.setLineSpacing(0.0f, 1.25f);
        textView.setPadding(0, dp(this.compact ? 14.0f : 22.0f), 0, 0);
        return textView;
    }

    private TextView makeTab(String str) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTypeface(Typeface.create("sans-serif-condensed", 1));
        textView.setLetterSpacing(0.12f);
        textView.setTextSize(13.0f);
        textView.setPadding(dp(16.0f), dp(14.0f), dp(16.0f), dp(12.0f));
        return textView;
    }

    private TextView makeText(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.create("sans-serif-condensed", 1));
        }
        return textView;
    }

    private boolean matches(File file, String str) throws Exception {
        int i;
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArr = new byte[Archive.FORMAT_ISO9660];
            while (true) {
                int read = fileInputStream.read(bArr);
                if (read == -1) {
                    break;
                }
                messageDigest.update(bArr, 0, read);
            }
            fileInputStream.close();
            StringBuilder sb = new StringBuilder();
            for (byte b : messageDigest.digest()) {
                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
            }
            return str.contentEquals(sb);
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public HttpsURLConnection open(URL url) throws IOException {
        if (!"https".equals(url.getProtocol()) || !url.getAuthority().equals(this.indexUrl.getAuthority())) {
            throw new IOException("Download URL must use the release server");
        }
        HttpsURLConnection httpsURLConnection = (HttpsURLConnection) url.openConnection();
        httpsURLConnection.setInstanceFollowRedirects(false);
        httpsURLConnection.setConnectTimeout(15000);
        httpsURLConnection.setReadTimeout(30000);
        httpsURLConnection.setRequestProperty("Accept-Encoding", "identity");
        return httpsURLConnection;
    }

    private LinearLayout.LayoutParams primaryParams() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(300.0f), dp(this.compact ? 56.0f : 64.0f));
        layoutParams.bottomMargin = dp(this.compact ? 10.0f : 14.0f);
        return layoutParams;
    }

    private static String readText(File file) {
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
                        return sb.toString().trim();
                    }
                    sb.append(readLine);
                } finally {
                }
            }
        } catch (IOException unused) {
            return "";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshState() {
        this.downloadButton.setText(buttonLabel());
        if (this.running) {
            return;
        }
        this.complete = DepotState.ready(this);
        if (gameFilesMissing()) {
            this.downloadButton.setVisibility(0);
            this.progress.setVisibility(0);
            this.status.setCompoundDrawablesWithIntrinsicBounds((Drawable) null, (Drawable) null, (Drawable) null, (Drawable) null);
            this.status.setText(Tr.t(Tr.VERIFY_FILES));
            return;
        }
        if (this.complete) {
            setPrepared();
        } else {
            this.status.setText(Tr.t(Tr.GAME_READY));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void report(final long j, final long j2) {
        DownloadService.progress(j, j2);
        runOnUiThread(new Runnable(this) { // from class: com.thegwchr.fuzzy.UpdateActivity.16
            final /* synthetic */ UpdateActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                ProgressBar progressBar = this.this$0.progress;
                long j3 = j2;
                progressBar.setProgress(j3 == 0 ? 1000 : (int) ((j * 1000.0d) / j3));
                TextView textView = this.this$0.status;
                StringBuilder sb = new StringBuilder();
                sb.append(Tr.f(Tr.DOWNLOADING_FROM, this.this$0.indexUrl != null ? this.this$0.indexUrl.getHost() : ""));
                sb.append("\n");
                Locale locale = Locale.ROOT;
                long j4 = j2;
                sb.append(String.format(locale, "%d%%  •  %.2f / %.2f GiB", Integer.valueOf(j4 == 0 ? 100 : (int) ((j * 100.0d) / j4)), Double.valueOf(j / 1.073741824E9d), Double.valueOf(j2 / 1.073741824E9d)));
                textView.setText(sb.toString());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runDownload() throws Exception {
        downloadDepot(fetchIndex());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPrepared() {
        this.status.setText(Tr.t(Tr.UP_TO_DATE));
        int identifier = getResources().getIdentifier("preload_check", "drawable", getPackageName());
        Drawable drawable = identifier != 0 ? getDrawable(identifier) : drawnCheck();
        this.status.setCompoundDrawablePadding(dp(8.0f));
        this.status.setCompoundDrawablesWithIntrinsicBounds(drawable, (Drawable) null, (Drawable) null, (Drawable) null);
    }

    private static String sha256(byte[] bArr) throws Exception {
        StringBuilder sb = new StringBuilder();
        for (byte b : MessageDigest.getInstance("SHA-256").digest(bArr)) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void show(final String str) {
        runOnUiThread(new Runnable(this) { // from class: com.thegwchr.fuzzy.UpdateActivity.17
            final /* synthetic */ UpdateActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.this$0.status.setText(str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startDownload() {
        if (this.running) {
            return;
        }
        this.running = true;
        this.downloadButton.setEnabled(false);
        this.serverButton.setEnabled(false);
        this.importButton.setEnabled(false);
        this.downloadButton.setText(Tr.t(Tr.DOWNLOADING));
        this.progress.setVisibility(0);
        this.progress.setProgress(0);
        this.status.setCompoundDrawablesWithIntrinsicBounds((Drawable) null, (Drawable) null, (Drawable) null, (Drawable) null);
        this.status.setText(gameFilesMissing() ? Tr.t(Tr.GETTING_LIST) : Tr.t(Tr.CONTACTING_SERVER));
        getWindow().addFlags(128);
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 2699);
        }
        DownloadService.start(this, UpdateActivity.class);
        new Thread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.11
            @Override // java.lang.Runnable
            public void run() {
                String str = null;
                try {
                    try {
                        UpdateActivity.this.runDownload();
                        DownloadService.finish(Tr.t(Tr.ALL_DOWNLOADED), true);
                        UpdateActivity.this.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.11.1
                            @Override // java.lang.Runnable
                            public void run() {
                                UpdateActivity.this.running = false;
                                UpdateActivity.this.getWindow().clearFlags(128);
                                UpdateActivity.this.downloadButton.setEnabled(true);
                                UpdateActivity.this.serverButton.setEnabled(true);
                                UpdateActivity.this.importButton.setEnabled(true);
                                UpdateActivity.this.downloadButton.setText(UpdateActivity.this.buttonLabel());
                            }
                        });
                    } catch (Exception e) {
                        str = Tr.t(Tr.DOWNLOAD_STOPPED) + " " + e.getMessage();
                        UpdateActivity.this.show(str);
                        DownloadService.finish(str != null ? str : Tr.t(Tr.ALL_DOWNLOADED), str == null);
                        UpdateActivity.this.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.11.1
                            @Override // java.lang.Runnable
                            public void run() {
                                UpdateActivity.this.running = false;
                                UpdateActivity.this.getWindow().clearFlags(128);
                                UpdateActivity.this.downloadButton.setEnabled(true);
                                UpdateActivity.this.serverButton.setEnabled(true);
                                UpdateActivity.this.importButton.setEnabled(true);
                                UpdateActivity.this.downloadButton.setText(UpdateActivity.this.buttonLabel());
                            }
                        });
                    }
                } catch (Throwable th) {
                    DownloadService.finish(str != null ? str : Tr.t(Tr.ALL_DOWNLOADED), str == null);
                    UpdateActivity.this.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.11.1
                        @Override // java.lang.Runnable
                        public void run() {
                            UpdateActivity.this.running = false;
                            UpdateActivity.this.getWindow().clearFlags(128);
                            UpdateActivity.this.downloadButton.setEnabled(true);
                            UpdateActivity.this.serverButton.setEnabled(true);
                            UpdateActivity.this.importButton.setEnabled(true);
                            UpdateActivity.this.downloadButton.setText(UpdateActivity.this.buttonLabel());
                        }
                    });
                    throw th;
                }
            }
        }, "preload-download").start();
    }

    private void startSlideshow() {
        this.handler.removeCallbacks(this.nextBackground);
        if (!this.backgrounds.isEmpty()) {
            drift(this.layers[0]);
        }
        this.handler.postDelayed(this.nextBackground, 9000L);
    }

    private LinearLayout.LayoutParams statusParams() {
        return new LinearLayout.LayoutParams(this.compact ? dp(340.0f) : -2, -2);
    }

    private static boolean writeText(File file, String str) {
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
        return GtaFrontend.dispatchKey(getWindow().getDecorView(), keyEvent) || super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            GtaFrontend.touched();
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if ((i != REQUEST_IMPORT && i != REQUEST_IMPORT_ZIP) || i2 != -1 || intent == null || intent.getData() == null || this.running) {
            return;
        }
        final Uri data = intent.getData();
        final boolean z = i == REQUEST_IMPORT_ZIP;
        this.running = true;
        this.downloadButton.setEnabled(false);
        this.serverButton.setEnabled(false);
        this.importButton.setEnabled(false);
        getWindow().addFlags(128);
        new Thread(new Runnable(this) { // from class: com.thegwchr.fuzzy.UpdateActivity.10
            final /* synthetic */ UpdateActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                String str;
                try {
                    JSONObject fetchIndex = this.this$0.fetchIndex();
                    File canonicalFile = GameFolders.game(this.this$0).getCanonicalFile();
                    if (!canonicalFile.mkdirs() && !canonicalFile.isDirectory()) {
                        throw new IOException("Cannot create " + canonicalFile);
                    }
                    GameImport.Progress progress = new GameImport.Progress() { // from class: com.thegwchr.fuzzy.UpdateActivity.10.1
                        @Override // com.thegwchr.fuzzy.GameImport.Progress
                        public void file(String str2) {
                            AnonymousClass10.this.this$0.show(Tr.f(Tr.IMPORTING, str2));
                        }

                        @Override // com.thegwchr.fuzzy.GameImport.Progress
                        public void report(long j, long j2) {
                            AnonymousClass10.this.this$0.importProgress(j, j2);
                        }
                    };
                    DepotDownloader.Verified verified = new DepotDownloader.Verified(this.this$0);
                    GameImport.Result fromZip = z ? GameImport.fromZip(this.this$0, data, fetchIndex.getJSONArray("files"), canonicalFile, verified, progress) : GameImport.fromFolder(this.this$0, data, fetchIndex.getJSONArray("files"), canonicalFile, verified, progress);
                    UpdateActivity updateActivity = this.this$0;
                    updateActivity.complete = DepotState.ready(updateActivity);
                    str = Tr.f(Tr.IMPORT_DONE, Integer.valueOf(fromZip.imported + fromZip.alreadyThere), Integer.valueOf(fromZip.missing + fromZip.rejected));
                } catch (Exception e) {
                    str = Tr.t(Tr.DOWNLOAD_STOPPED) + " " + e.getMessage();
                }
                this.this$0.show(str);
                this.this$0.runOnUiThread(new Runnable() { // from class: com.thegwchr.fuzzy.UpdateActivity.10.2
                    @Override // java.lang.Runnable
                    public void run() {
                        AnonymousClass10.this.this$0.running = false;
                        AnonymousClass10.this.this$0.getWindow().clearFlags(128);
                        AnonymousClass10.this.this$0.downloadButton.setEnabled(true);
                        AnonymousClass10.this.this$0.serverButton.setEnabled(true);
                        AnonymousClass10.this.this$0.importButton.setEnabled(true);
                        AnonymousClass10.this.this$0.downloadButton.setText(AnonymousClass10.this.this$0.buttonLabel());
                    }
                });
            }
        }, "game-import").start();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        UiSounds.init(this);
        setRequestedOrientation(6);
        getWindow().addFlags(128);
        getWindow().getAttributes().layoutInDisplayCutoutMode = 1;
        GameFolders.create(this);
        this.complete = DepotState.ready(this);
        setContentView(buildUi());
        GtaFrontend.padFocus(getWindow().getDecorView());
        hideSystemBars();
        refreshState();
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        LauncherMusic.pause();
        this.handler.removeCallbacksAndMessages(null);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        LauncherMusic.play(this);
        hideSystemBars();
        if (!this.running) {
            refreshState();
            checkForUpdate();
        }
        startSlideshow();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideSystemBars();
        }
    }
}
