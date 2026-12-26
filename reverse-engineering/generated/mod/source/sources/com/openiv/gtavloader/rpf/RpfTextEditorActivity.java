package com.openiv.gtavloader.rpf;

import android.app.Activity;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.openiv.gtavloader.L10n;
import com.openiv.gtavloader.ui.AuroraView;
import com.openiv.gtavloader.ui.Glass;
import java.io.File;
import java.nio.charset.StandardCharsets;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class RpfTextEditorActivity extends Activity {
    public static final String EXTRA_ENTRY_PATH = "extra_entry_path";
    public static final String EXTRA_RPF_PATH = "extra_rpf_path";
    private RpfArchive archive;
    private TextView btnSave;
    private String entryPath;
    private EditText etContent;
    private String rpfPath;
    private RpfFileEntry targetEntry;
    private TextView tvPath;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        GtaCrypto.init(this);
        this.rpfPath = getIntent().getStringExtra(EXTRA_RPF_PATH);
        this.entryPath = getIntent().getStringExtra(EXTRA_ENTRY_PATH);
        if (this.rpfPath == null || this.entryPath == null) {
            Toast.makeText(this, L10n.tr("File parameters not specified", "File parameters not specified"), 0).show();
            finish();
        } else {
            buildUI();
            loadFileContent();
        }
    }

    private void buildUI() {
        Glass.enableEdgeToEdge(this);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.addView(new AuroraView(this), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        Glass.applySystemBarPadding(linearLayout, dp(14.0f), dp(14.0f), dp(14.0f), dp(14.0f));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout head = new LinearLayout(this);
        head.setGravity(16);
        this.tvPath = Glass.text(this, this.entryPath, 14.0f, Glass.TEXT, 2);
        this.tvPath.setSingleLine(true);
        this.tvPath.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        head.addView(this.tvPath, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.btnSave = Glass.chip(this, L10n.tr("Save", "Save"), 1, new View.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RpfTextEditorActivity.this.lambda$buildUI$0(view);
            }
        });
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(-2, -2);
        sl.leftMargin = dp(10.0f);
        head.addView(this.btnSave, sl);
        TextView close = Glass.chip(this, L10n.tr("Close", "Close"), 0, new View.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RpfTextEditorActivity.this.lambda$buildUI$1(view);
            }
        });
        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(-2, -2);
        cl.leftMargin = dp(6.0f);
        head.addView(close, cl);
        linearLayout.addView(head);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        HorizontalScrollView horizontal = new HorizontalScrollView(this);
        horizontal.setFillViewport(true);
        this.etContent = new EditText(this);
        this.etContent.setBackground(Glass.insetBackground(this));
        this.etContent.setTextColor(Glass.TEXT);
        this.etContent.setTypeface(Typeface.MONOSPACE);
        this.etContent.setTextSize(12.0f);
        this.etContent.setPadding(dp(14.0f), dp(14.0f), dp(14.0f), dp(14.0f));
        this.etContent.setGravity(8388659);
        this.etContent.setHorizontallyScrolling(true);
        horizontal.addView(this.etContent, new ViewGroup.LayoutParams(-1, -1));
        scrollView.addView(horizontal, new ViewGroup.LayoutParams(-1, -1));
        LinearLayout.LayoutParams el = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        el.topMargin = dp(12.0f);
        linearLayout.addView(scrollView, el);
        setContentView(frameLayout);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUI$0(View v) {
        saveFileContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUI$1(View v) {
        finish();
    }

    public void onBuildUIAction0(View view) {
        saveFileContent();
    }

    public void onBuildUIAction1(View view) {
        finish();
    }

    private void loadFileContent() {
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity.1
            @Override // java.lang.Runnable
            public final void run() {
                RpfTextEditorActivity.this.synthLambda_loadFileContent$4();
            }
        }).start();
    }

    public void synthLambda_loadFileContent$4() {
        try {
            this.archive = new RpfArchive();
            this.archive.open(new File(this.rpfPath));
            this.targetEntry = null;
            Iterator<RpfEntry> it = this.archive.getAllEntries().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                RpfEntry rpfEntry = it.next();
                if (!rpfEntry.isDirectory() && rpfEntry.getPath().equalsIgnoreCase(this.entryPath)) {
                    this.targetEntry = (RpfFileEntry) rpfEntry;
                    break;
                }
            }
            if (this.targetEntry == null) {
                throw new Exception(L10n.tr("File " + this.entryPath + L10n.tr(" not found in archive", " not found in archive"), "File " + this.entryPath + " not found in archive"));
            }
            final String str = new String(this.archive.extractFileBytes(this.targetEntry), StandardCharsets.UTF_8);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity.2
                @Override // java.lang.Runnable
                public final void run() {
                    RpfTextEditorActivity.this.synthLambda_loadFileContent$2(str);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity.3
                @Override // java.lang.Runnable
                public final void run() {
                    RpfTextEditorActivity.this.synthLambda_loadFileContent$3(th);
                }
            });
        }
    }

    public void synthLambda_loadFileContent$2(String str) {
        this.etContent.setText(str);
    }

    public void synthLambda_loadFileContent$3(Throwable th) {
        Toast.makeText(this, L10n.tr("Load error: ", "Load error: ") + th.getMessage(), 1).show();
        this.etContent.setText(L10n.tr("File load error:\n", "File load error:\n") + th.getMessage());
    }

    private void saveFileContent() {
        if (this.targetEntry == null || this.archive == null) {
            Toast.makeText(this, L10n.tr("Archive is not ready for writing", "Archive not ready for writing"), 0).show();
            return;
        }
        this.btnSave.setEnabled(false);
        this.btnSave.setText(L10n.tr("Saving...", "Saving..."));
        final String string = this.etContent.getText().toString();
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity.4
            @Override // java.lang.Runnable
            public final void run() {
                RpfTextEditorActivity.this.synthLambda_saveFileContent$7(string);
            }
        }).start();
    }

    public void synthLambda_saveFileContent$7(String str) {
        boolean z;
        try {
            RpfArchive rpfArchive = this.archive;
            RpfFileEntry rpfFileEntry = this.targetEntry;
            byte[] bytes = str.getBytes(StandardCharsets.UTF_8);
            if (this.targetEntry.getFileSize() <= 0 && !this.targetEntry.isTextOrXml()) {
                z = false;
                rpfArchive.replaceFile(rpfFileEntry, bytes, z);
                runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity.5
                    @Override // java.lang.Runnable
                    public final void run() {
                        RpfTextEditorActivity.this.synthLambda_saveFileContent$5();
                    }
                });
            }
            z = true;
            rpfArchive.replaceFile(rpfFileEntry, bytes, z);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity.5
                @Override // java.lang.Runnable
                public final void run() {
                    RpfTextEditorActivity.this.synthLambda_saveFileContent$5();
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfTextEditorActivity.6
                @Override // java.lang.Runnable
                public final void run() {
                    RpfTextEditorActivity.this.synthLambda_saveFileContent$6(th);
                }
            });
        }
    }

    public void synthLambda_saveFileContent$5() {
        this.btnSave.setEnabled(true);
        this.btnSave.setText(L10n.tr("Save", "Save"));
        Toast.makeText(this, L10n.tr("File saved to RPF successfully!", "File successfully saved to RPF!"), 0).show();
        setResult(-1);
    }

    public void synthLambda_saveFileContent$6(Throwable th) {
        this.btnSave.setEnabled(true);
        this.btnSave.setText(L10n.tr("Save", "Save"));
        Toast.makeText(this, L10n.tr("Save error: ", "Save error: ") + th.getMessage(), 1).show();
    }

    private int dp(float f) {
        return Math.round(getResources().getDisplayMetrics().density * f);
    }
}
