package com.openiv.gtavloader.rpf;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import com.openiv.gtavloader.L10n;
import com.openiv.gtavloader.ui.AuroraView;
import com.openiv.gtavloader.ui.Glass;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Stack;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes2.dex */
public class RpfEditorActivity extends Activity {
    private static final String GAME_PKG = "com.thegwchr.fuzzy";
    private static final String KEY_LAST_RPF = "last_rpf_path";
    private static final String PREFS_NAME = "rpf_editor_prefs";
    private static final int REQ_ADD_FILE = 2003;
    private static final int REQ_EDIT_TEXT = 2004;
    private static final int REQ_PICK_RPF = 2001;
    private static final int REQ_REPLACE_FILE = 2002;
    private EntryAdapter adapter;
    private RpfArchive archive;
    private TextView btnUp;
    private RpfDirectory currentDir;
    private EditText etSearch;
    private ListView lvEntries;
    private RpfFileEntry pendingReplaceEntry;
    private TextView tvArchiveInfo;
    private TextView tvCurrentPath;
    private final List<RpfEntry> displayedEntries = new ArrayList();
    private final Stack<File> archiveStack = new Stack<>();

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        GtaCrypto.init(this);
        buildUI();
        String stringExtra = getIntent().getStringExtra("rpf_path");
        if (stringExtra == null) {
            stringExtra = getSharedPreferences(PREFS_NAME, 0).getString(KEY_LAST_RPF, null);
        }
        if (stringExtra != null && new File(stringExtra).exists()) {
            openRpf(new File(stringExtra));
            return;
        }
        File file = new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods/update/update.rpf");
        if (file.exists()) {
            openRpf(file);
        } else {
            promptOpenRpf();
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
        linearLayout.addView(Glass.text(this, L10n.tr("RPF editor", "RPF Editor"), 22.0f, Glass.TEXT, 2));
        this.tvArchiveInfo = Glass.text(this, L10n.tr("Archive not open", "No archive open"), 12.0f, Glass.TEXT_2, 0);
        linearLayout.addView(this.tvArchiveInfo, Glass.stack(this, 4));
        LinearLayout bar = new LinearLayout(this);
        TextView[] actions = {Glass.chip(this, L10n.tr("Open", "Open"), 1, new View.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RpfEditorActivity.this.lambda$buildUI$0(view);
            }
        }), Glass.chip(this, L10n.tr("+ File", "+ File"), 0, new View.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RpfEditorActivity.this.lambda$buildUI$1(view);
            }
        }), Glass.chip(this, L10n.tr("+ Folder", "+ Folder"), 0, new View.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RpfEditorActivity.this.lambda$buildUI$2(view);
            }
        }), Glass.chip(this, L10n.tr("Extract", "Extract"), 0, new View.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RpfEditorActivity.this.lambda$buildUI$3(view);
            }
        })};
        for (int i = 0; i < actions.length; i++) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i > 0) {
                lp.leftMargin = dp(6.0f);
            }
            bar.addView(actions[i], lp);
        }
        linearLayout.addView(bar, Glass.stack(this, 12));
        LinearLayout pathRow = new LinearLayout(this);
        pathRow.setGravity(16);
        pathRow.setPadding(dp(8.0f), dp(6.0f), dp(12.0f), dp(6.0f));
        pathRow.setBackground(Glass.surface(this, 16.0f, -1, 0.1f));
        this.btnUp = Glass.chip(this, L10n.tr("▲ Up", "▲ Up"), 3, new View.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RpfEditorActivity.this.lambda$buildUI$4(view);
            }
        });
        pathRow.addView(this.btnUp, new LinearLayout.LayoutParams(-2, -2));
        this.tvCurrentPath = Glass.text(this, "/", 12.0f, Glass.TEXT, 0);
        this.tvCurrentPath.setTypeface(Typeface.MONOSPACE);
        LinearLayout.LayoutParams pl = new LinearLayout.LayoutParams(0, -2, 1.0f);
        pl.leftMargin = dp(10.0f);
        pathRow.addView(this.tvCurrentPath, pl);
        linearLayout.addView(pathRow, Glass.stack(this, 10));
        this.etSearch = new EditText(this);
        this.etSearch.setHint(L10n.tr("Search in current folder…", "Search this folder…"));
        this.etSearch.setHintTextColor(Glass.TEXT_3);
        this.etSearch.setTextColor(Glass.TEXT);
        this.etSearch.setTextSize(13.0f);
        this.etSearch.setSingleLine(true);
        this.etSearch.setBackground(Glass.insetBackground(this));
        this.etSearch.setPadding(dp(14.0f), dp(10.0f), dp(14.0f), dp(10.0f));
        linearLayout.addView(this.etSearch, Glass.stack(this, 10));
        this.etSearch.addTextChangedListener(new TextWatcher() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence s, int a, int b, int c) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence s, int a, int b, int c) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable s) {
                RpfEditorActivity.this.applyFilter(s.toString().trim());
            }
        });
        this.lvEntries = new ListView(this);
        this.lvEntries.setDivider(null);
        this.lvEntries.setSelector(R.color.transparent);
        this.lvEntries.setVerticalScrollBarEnabled(false);
        this.adapter = new EntryAdapter();
        this.lvEntries.setAdapter((ListAdapter) this.adapter);
        this.lvEntries.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity$$ExternalSyntheticLambda5
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i2, long j) {
                RpfEditorActivity.this.lambda$buildUI$5(adapterView, view, i2, j);
            }
        });
        this.lvEntries.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity$$ExternalSyntheticLambda6
            @Override // android.widget.AdapterView.OnItemLongClickListener
            public final boolean onItemLongClick(AdapterView adapterView, View view, int i2, long j) {
                boolean lambda$buildUI$6;
                lambda$buildUI$6 = RpfEditorActivity.this.lambda$buildUI$6(adapterView, view, i2, j);
                return lambda$buildUI$6;
            }
        });
        LinearLayout.LayoutParams ll = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        ll.topMargin = dp(10.0f);
        linearLayout.addView(this.lvEntries, ll);
        setContentView(frameLayout);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUI$0(View v) {
        promptOpenRpf();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUI$1(View v) {
        promptAddFile();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUI$2(View v) {
        promptAddDirectory();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUI$3(View v) {
        extractCurrentFolder();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUI$4(View v) {
        navigateUp();
    }

    public void synthLambda_buildUI$0(View view) {
        promptOpenRpf();
    }

    public void synthLambda_buildUI$1(View view) {
        promptAddFile();
    }

    public void synthLambda_buildUI$2(View view) {
        promptAddDirectory();
    }

    public void synthLambda_buildUI$3(View view) {
        extractCurrentFolder();
    }

    public void synthLambda_buildUI$4(View view) {
        navigateUp();
    }

    /* renamed from: synthLambda_buildUI$5, reason: merged with bridge method [inline-methods] */
    public void lambda$buildUI$5(AdapterView adapterView, View view, int i, long j) {
        if (i < 0 || i >= this.displayedEntries.size()) {
            return;
        }
        RpfEntry rpfEntry = this.displayedEntries.get(i);
        if (rpfEntry.isDirectory()) {
            enterDirectory((RpfDirectory) rpfEntry);
        } else {
            handleFileClick((RpfFileEntry) rpfEntry);
        }
    }

    /* renamed from: synthLambda_buildUI$6, reason: merged with bridge method [inline-methods] */
    public boolean lambda$buildUI$6(AdapterView adapterView, View view, int i, long j) {
        if (i < 0 || i >= this.displayedEntries.size()) {
            return false;
        }
        showEntryContextMenu(this.displayedEntries.get(i));
        return true;
    }

    private Button createBarButton(String str, String str2, View.OnClickListener onClickListener) {
        Button button = new Button(this);
        button.setText(str);
        button.setTextColor(-1);
        button.setBackgroundColor(Color.parseColor(str2));
        button.setTextSize(11.0f);
        button.setPadding(dp(2.0f), 0, dp(2.0f), 0);
        button.setOnClickListener(onClickListener);
        return button;
    }

    private void promptOpenRpf() {
        ArrayList arrayList = new ArrayList();
        final ArrayList arrayList2 = new ArrayList();
        File file = new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods/update/update.rpf");
        if (file.exists()) {
            arrayList.add("mods/update/update.rpf");
            arrayList2.add(file);
        }
        File file2 = new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf");
        if (file2.exists()) {
            arrayList.add(L10n.tr("game/update/update.rpf (Original)", "game/update/update.rpf (Original)"));
            arrayList2.add(file2);
        }
        File file3 = new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/common.rpf");
        if (file3.exists()) {
            arrayList.add("game/common.rpf");
            arrayList2.add(file3);
        }
        scanForRpfs(new File("/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods"), arrayList, arrayList2, 4);
        arrayList.add(L10n.tr("📂 Choose any RPF file from storage...", "📂 Choose any RPF file from storage..."));
        arrayList2.add(null);
        new AlertDialog.Builder(this).setTitle(L10n.tr("Choose an RPF archive", "Choose RPF Archive")).setItems((CharSequence[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                RpfEditorActivity.this.synthLambda_promptOpenRpf$7(arrayList2, dialogInterface, i);
            }
        }).setNegativeButton(L10n.tr("Cancel", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    public void synthLambda_promptOpenRpf$7(List list, DialogInterface dialogInterface, int i) {
        File file = (File) list.get(i);
        if (file != null) {
            this.archiveStack.clear();
            openRpf(file);
        } else {
            Intent intent = new Intent("android.intent.action.GET_CONTENT");
            intent.setType("*/*");
            startActivityForResult(Intent.createChooser(intent, L10n.tr("Choose an .rpf file", "Choose .rpf file")), REQ_PICK_RPF);
        }
    }

    private void scanForRpfs(File file, List<String> list, List<File> list2, int i) {
        File[] fileArrListFiles;
        if (file == null || !file.exists() || i <= 0 || list2.size() >= 20 || (fileArrListFiles = file.listFiles()) == null) {
            return;
        }
        for (File file2 : fileArrListFiles) {
            if (file2.isDirectory()) {
                scanForRpfs(file2, list, list2, i - 1);
            } else if (file2.getName().toLowerCase(Locale.US).endsWith(".rpf") && !list2.contains(file2)) {
                list.add("mods: " + file2.getName() + " (" + file2.getParentFile().getName() + ")");
                list2.add(file2);
            }
        }
    }

    private void openRpf(final File file) {
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.3
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_openRpf$10(file);
            }
        }).start();
    }

    public void synthLambda_openRpf$10(final File file) {
        try {
            final RpfArchive rpfArchive = new RpfArchive();
            rpfArchive.open(file);
            if (!file.getAbsolutePath().contains("nested_rpf")) {
                getSharedPreferences(PREFS_NAME, 0).edit().putString(KEY_LAST_RPF, file.getAbsolutePath()).apply();
            }
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.4
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_openRpf$8(rpfArchive, file);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.5
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_openRpf$9(th);
                }
            });
        }
    }

    public void synthLambda_openRpf$8(RpfArchive rpfArchive, File file) {
        this.archive = rpfArchive;
        this.currentDir = rpfArchive.getRoot();
        this.tvArchiveInfo.setText(String.format(Locale.US, L10n.tr("Archive: %s%s | %s | Entries: %d", "Archive: %s%s | %s | Entries: %d"), file.getName(), this.archiveStack.isEmpty() ? "" : L10n.tr(" (Nested)", " (Nested)"), rpfArchive.getEncryptionName(), Integer.valueOf(rpfArchive.getEntryCount())));
        refreshFolderView();
        Toast.makeText(this, L10n.tr("RPF opened: ", "RPF opened: ") + file.getName(), 0).show();
    }

    public void synthLambda_openRpf$9(Throwable th) {
        Toast.makeText(this, L10n.tr("Error opening RPF: ", "RPF open error: ") + th.getMessage(), 1).show();
    }

    private void enterDirectory(RpfDirectory rpfDirectory) {
        this.currentDir = rpfDirectory;
        this.etSearch.setText("");
        refreshFolderView();
    }

    private void navigateUp() {
        if (this.currentDir != null && this.currentDir.getParent() != null) {
            this.currentDir = this.currentDir.getParent();
            this.etSearch.setText("");
            refreshFolderView();
        } else if (!this.archiveStack.isEmpty()) {
            openRpf(this.archiveStack.pop());
        }
    }

    private void refreshFolderView() {
        String str;
        if (this.currentDir == null) {
            return;
        }
        if (this.archive == null || this.archive.getFile() == null) {
            str = "";
        } else {
            str = "[" + this.archive.getFile().getName() + "] ";
        }
        this.tvCurrentPath.setText(str + this.currentDir.getPath());
        this.btnUp.setEnabled((this.currentDir.getParent() == null && this.archiveStack.isEmpty()) ? false : true);
        applyFilter(this.etSearch.getText().toString().trim());
    }

    public void applyFilter(String str) {
        this.displayedEntries.clear();
        if (this.currentDir != null) {
            for (RpfEntry rpfEntry : this.currentDir.getChildren()) {
                if (str.isEmpty() || rpfEntry.getName().toLowerCase(Locale.US).contains(str.toLowerCase(Locale.US))) {
                    this.displayedEntries.add(rpfEntry);
                }
            }
        }
        this.adapter.notifyDataSetChanged();
    }

    private void handleFileClick(RpfFileEntry rpfFileEntry) {
        if (rpfFileEntry.isNestedRpf()) {
            openNestedRpf(rpfFileEntry);
            return;
        }
        if (rpfFileEntry.isTextOrXml()) {
            Intent intent = new Intent(this, (Class<?>) RpfTextEditorActivity.class);
            intent.putExtra(RpfTextEditorActivity.EXTRA_RPF_PATH, this.archive.getFile().getAbsolutePath());
            intent.putExtra(RpfTextEditorActivity.EXTRA_ENTRY_PATH, rpfFileEntry.getPath());
            startActivityForResult(intent, REQ_EDIT_TEXT);
            return;
        }
        showEntryContextMenu(rpfFileEntry);
    }

    private void openNestedRpf(final RpfFileEntry rpfFileEntry) {
        Toast.makeText(this, L10n.tr("Extracting to temporary cache...", "Extracting to temp cache..."), 0).show();
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.6
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_openNestedRpf$13(rpfFileEntry);
            }
        }).start();
    }

    public void synthLambda_openNestedRpf$13(RpfFileEntry rpfFileEntry) {
        try {
            File file = new File(getCacheDir(), "nested_rpf");
            if (!file.exists()) {
                file.mkdirs();
            }
            final File file2 = new File(file, rpfFileEntry.getName());
            this.archive.extractFileToDisk(rpfFileEntry, file2);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.7
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_openNestedRpf$11(file2);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.8
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_openNestedRpf$12(th);
                }
            });
        }
    }

    public void synthLambda_openNestedRpf$11(File file) {
        if (this.archive != null && this.archive.getFile() != null) {
            this.archiveStack.push(this.archive.getFile());
        }
        openRpf(file);
    }

    public void synthLambda_openNestedRpf$12(Throwable th) {
        Toast.makeText(this, L10n.tr("Error opening nested RPF: ", "Error opening nested RPF: ") + th.getMessage(), 1).show();
    }

    private void showEntryContextMenu(final RpfEntry rpfEntry) {
        final ArrayList arrayList = new ArrayList();
        if (!rpfEntry.isDirectory() && ((RpfFileEntry) rpfEntry).isTextOrXml()) {
            arrayList.add(L10n.tr("📝 Edit XML / Text", "📝 Edit XML / Text"));
        }
        if (!rpfEntry.isDirectory() && ((RpfFileEntry) rpfEntry).isNestedRpf()) {
            arrayList.add(L10n.tr("📦 Open as RPF", "📦 Open as RPF"));
        }
        arrayList.add(L10n.tr("✏ Rename", "✏ Rename"));
        if (!rpfEntry.isDirectory()) {
            arrayList.add(L10n.tr("🔄 Replace with file from device", "🔄 Replace with file from device"));
        }
        arrayList.add(L10n.tr("⬇ Extract to device", "⬇ Extract to device"));
        arrayList.add(L10n.tr("🗑 Delete", "🗑 Delete"));
        new AlertDialog.Builder(this).setTitle(rpfEntry.getName()).setItems((CharSequence[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.9
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                RpfEditorActivity.this.synthLambda_showEntryContextMenu$14(arrayList, rpfEntry, dialogInterface, i);
            }
        }).setNegativeButton(L10n.tr("Cancel", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    public void synthLambda_showEntryContextMenu$14(List list, RpfEntry rpfEntry, DialogInterface dialogInterface, int i) {
        String str = (String) list.get(i);
        if (str.contains(L10n.tr("Edit", "Edit")) || str.contains("Edit XML")) {
            handleFileClick((RpfFileEntry) rpfEntry);
            return;
        }
        if (str.contains("RPF")) {
            openNestedRpf((RpfFileEntry) rpfEntry);
            return;
        }
        if (str.contains(L10n.tr("Rename", "Rename")) || str.contains("Rename")) {
            promptRename(rpfEntry);
            return;
        }
        if (str.contains(L10n.tr("Replace", "Replace")) || str.contains("Replace")) {
            this.pendingReplaceEntry = (RpfFileEntry) rpfEntry;
            Intent intent = new Intent("android.intent.action.GET_CONTENT");
            intent.setType("*/*");
            startActivityForResult(Intent.createChooser(intent, L10n.tr("Choose a file to replace ", "Choose file to replace ") + rpfEntry.getName()), REQ_REPLACE_FILE);
            return;
        }
        if (str.contains(L10n.tr("Extract", "Extract")) || str.contains("Extract")) {
            extractEntry(rpfEntry);
        } else if (str.contains(L10n.tr("Delete", "Delete")) || str.contains("Delete")) {
            promptDelete(rpfEntry);
        }
    }

    private void promptAddDirectory() {
        if (this.archive == null || this.currentDir == null) {
            return;
        }
        final EditText editText = new EditText(this);
        editText.setHint(L10n.tr("New folder name", "New folder name"));
        editText.setTextColor(-1);
        new AlertDialog.Builder(this).setTitle(L10n.tr("📁 Create new folder", "📁 Create New Folder")).setView(editText).setPositiveButton(L10n.tr("Create", "Create"), new DialogInterface.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.10
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                RpfEditorActivity.this.synthLambda_promptAddDirectory$18(editText, dialogInterface, i);
            }
        }).setNegativeButton(L10n.tr("Cancel", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    public void synthLambda_promptAddDirectory$18(EditText editText, DialogInterface dialogInterface, int i) {
        final String strTrim = editText.getText().toString().trim();
        if (strTrim.isEmpty()) {
            return;
        }
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.11
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_promptAddDirectory$17(strTrim);
            }
        }).start();
    }

    public void synthLambda_promptAddDirectory$17(final String str) {
        try {
            this.archive.addDirectory(this.currentDir, str);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.12
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptAddDirectory$15(str);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.13
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptAddDirectory$16(th);
                }
            });
        }
    }

    public void synthLambda_promptAddDirectory$15(String str) {
        Toast.makeText(this, L10n.tr("Folder created: ", "Folder created: ") + str, 0).show();
        refreshFolderView();
    }

    public void synthLambda_promptAddDirectory$16(Throwable th) {
        Toast.makeText(this, L10n.tr("Error creating folder: ", "Folder creation error: ") + th.getMessage(), 1).show();
    }

    private void promptAddFile() {
        if (this.archive == null || this.currentDir == null) {
            return;
        }
        new AlertDialog.Builder(this).setTitle(L10n.tr("➕ Add file to archive", "➕ Add File to Archive")).setItems(new String[]{L10n.tr("📂 Choose file from device", "📂 Choose file from device"), L10n.tr("📝 Create new XML / text file", "📝 Create new XML / Text file")}, new DialogInterface.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.14
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                RpfEditorActivity.this.synthLambda_promptAddFile$19(dialogInterface, i);
            }
        }).setNegativeButton(L10n.tr("Cancel", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    public void synthLambda_promptAddFile$19(DialogInterface dialogInterface, int i) {
        if (i == 0) {
            Intent intent = new Intent("android.intent.action.GET_CONTENT");
            intent.setType("*/*");
            startActivityForResult(Intent.createChooser(intent, L10n.tr("Choose a file to add", "Choose file to add")), REQ_ADD_FILE);
            return;
        }
        promptCreateNewTextFile();
    }

    private void promptCreateNewTextFile() {
        final EditText editText = new EditText(this);
        editText.setHint(L10n.tr("For example: setup2.xml or custom.meta", "E.g.: setup2.xml or custom.meta"));
        editText.setTextColor(-1);
        new AlertDialog.Builder(this).setTitle(L10n.tr("📝 Create new text file", "📝 Create New Text File")).setView(editText).setPositiveButton(L10n.tr("Create", "Create"), new DialogInterface.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.15
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                RpfEditorActivity.this.synthLambda_promptCreateNewTextFile$23(editText, dialogInterface, i);
            }
        }).setNegativeButton(L10n.tr("Cancel", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    public void synthLambda_promptCreateNewTextFile$23(EditText editText, DialogInterface dialogInterface, int i) {
        final String strTrim = editText.getText().toString().trim();
        if (strTrim.isEmpty()) {
            return;
        }
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.16
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_promptCreateNewTextFile$22(strTrim);
            }
        }).start();
    }

    public void synthLambda_promptCreateNewTextFile$22(final String str) {
        try {
            this.archive.addFile(this.currentDir, str, new byte[0]);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.17
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptCreateNewTextFile$20(str);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.18
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptCreateNewTextFile$21(th);
                }
            });
        }
    }

    public void synthLambda_promptCreateNewTextFile$20(String str) {
        Toast.makeText(this, L10n.tr("File created: ", "File created: ") + str, 0).show();
        refreshFolderView();
        RpfEntry rpfEntryFindChild = this.currentDir.findChild(str);
        if (rpfEntryFindChild == null || rpfEntryFindChild.isDirectory()) {
            return;
        }
        RpfFileEntry rpfFileEntry = (RpfFileEntry) rpfEntryFindChild;
        if (rpfFileEntry.isTextOrXml()) {
            handleFileClick(rpfFileEntry);
        }
    }

    public void synthLambda_promptCreateNewTextFile$21(Throwable th) {
        Toast.makeText(this, L10n.tr("Error creating file: ", "File creation error: ") + th.getMessage(), 1).show();
    }

    private void promptRename(final RpfEntry rpfEntry) {
        final EditText editText = new EditText(this);
        editText.setText(rpfEntry.getName());
        editText.setTextColor(-1);
        new AlertDialog.Builder(this).setTitle(L10n.tr("✏ Rename: ", "✏ Rename: ") + rpfEntry.getName()).setView(editText).setPositiveButton(L10n.tr("Save", "Save"), new DialogInterface.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.19
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                RpfEditorActivity.this.synthLambda_promptRename$27(editText, rpfEntry, dialogInterface, i);
            }
        }).setNegativeButton(L10n.tr("Cancel", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    public void synthLambda_promptRename$27(EditText editText, final RpfEntry rpfEntry, DialogInterface dialogInterface, int i) {
        final String strTrim = editText.getText().toString().trim();
        if (strTrim.isEmpty() || strTrim.equalsIgnoreCase(rpfEntry.getName())) {
            return;
        }
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.20
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_promptRename$26(rpfEntry, strTrim);
            }
        }).start();
    }

    public void synthLambda_promptRename$26(RpfEntry rpfEntry, final String str) {
        try {
            this.archive.renameEntry(rpfEntry, str);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.21
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptRename$24(str);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.22
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptRename$25(th);
                }
            });
        }
    }

    public void synthLambda_promptRename$24(String str) {
        Toast.makeText(this, L10n.tr("Renamed to: ", "Renamed to: ") + str, 0).show();
        refreshFolderView();
    }

    public void synthLambda_promptRename$25(Throwable th) {
        Toast.makeText(this, L10n.tr("Rename error: ", "Rename error: ") + th.getMessage(), 1).show();
    }

    private void promptDelete(final RpfEntry rpfEntry) {
        new AlertDialog.Builder(this).setTitle(L10n.tr("🗑 Delete", "🗑 Delete")).setMessage(L10n.tr("Are you sure you want to delete '" + rpfEntry.getName() + L10n.tr("' from the archive?", "' from the archive?"), "Are you sure you want to delete '" + rpfEntry.getName() + "' from archive?")).setPositiveButton(L10n.tr("Delete", "Delete"), new DialogInterface.OnClickListener() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.23
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                RpfEditorActivity.this.synthLambda_promptDelete$31(rpfEntry, dialogInterface, i);
            }
        }).setNegativeButton(L10n.tr("Cancel", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    public void synthLambda_promptDelete$31(final RpfEntry rpfEntry, DialogInterface dialogInterface, int i) {
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.24
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_promptDelete$30(rpfEntry);
            }
        }).start();
    }

    public void synthLambda_promptDelete$30(final RpfEntry rpfEntry) {
        try {
            this.archive.deleteEntry(rpfEntry);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.25
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptDelete$28(rpfEntry);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.26
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_promptDelete$29(th);
                }
            });
        }
    }

    public void synthLambda_promptDelete$28(RpfEntry rpfEntry) {
        Toast.makeText(this, L10n.tr("Deleted: ", "Deleted: ") + rpfEntry.getName(), 0).show();
        refreshFolderView();
    }

    public void synthLambda_promptDelete$29(Throwable th) {
        Toast.makeText(this, L10n.tr("Error deleting: ", "Delete error: ") + th.getMessage(), 1).show();
    }

    private void extractEntry(final RpfEntry rpfEntry) {
        final File file = new File(Environment.getExternalStorageDirectory(), "OpenIV_Extracted/" + this.archive.getFile().getName());
        file.mkdirs();
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.27
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_extractEntry$34(rpfEntry, file);
            }
        }).start();
    }

    public void synthLambda_extractEntry$34(RpfEntry rpfEntry, final File file) {
        try {
            if (rpfEntry.isDirectory()) {
                this.archive.extractDirectoryToDisk((RpfDirectory) rpfEntry, new File(file, rpfEntry.getName()));
            } else {
                this.archive.extractFileToDisk((RpfFileEntry) rpfEntry, new File(file, rpfEntry.getName()));
            }
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.28
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_extractEntry$32(file);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.29
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_extractEntry$33(th);
                }
            });
        }
    }

    public void synthLambda_extractEntry$32(File file) {
        Toast.makeText(this, L10n.tr("Successfully extracted to:\n", "Successfully extracted to:\n") + file.getAbsolutePath(), 1).show();
    }

    public void synthLambda_extractEntry$33(Throwable th) {
        Toast.makeText(this, L10n.tr("Extraction error: ", "Extraction error: ") + th.getMessage(), 1).show();
    }

    private void extractCurrentFolder() {
        if (this.currentDir == null || this.archive == null) {
            return;
        }
        extractEntry(this.currentDir);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i2 != -1 || intent == null) {
            return;
        }
        if (i == REQ_PICK_RPF) {
            Uri data = intent.getData();
            if (data != null) {
                String path = data.getPath();
                if (path != null && path.contains(":")) {
                    path = "/storage/emulated/0/" + path.substring(path.indexOf(":") + 1);
                }
                if (path != null) {
                    this.archiveStack.clear();
                    openRpf(new File(path));
                    return;
                }
                return;
            }
            return;
        }
        if (i == REQ_REPLACE_FILE && this.pendingReplaceEntry != null) {
            Uri data2 = intent.getData();
            if (data2 != null) {
                replaceEntryFromUri(this.pendingReplaceEntry, data2);
                return;
            }
            return;
        }
        if (i == REQ_ADD_FILE) {
            Uri data3 = intent.getData();
            if (data3 != null) {
                addFileFromUri(data3);
                return;
            }
            return;
        }
        if (i == REQ_EDIT_TEXT && this.archive != null && this.archive.getFile() != null) {
            openRpf(this.archive.getFile());
        }
    }

    private void replaceEntryFromUri(final RpfFileEntry rpfFileEntry, final Uri uri) {
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.30
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_replaceEntryFromUri$37(uri, rpfFileEntry);
            }
        }).start();
    }

    public void synthLambda_replaceEntryFromUri$37(Uri uri, final RpfFileEntry rpfFileEntry) {
        boolean z;
        try {
            RpfArchive rpfArchive = this.archive;
            byte[] readUriBytes = readUriBytes(uri);
            if (rpfFileEntry.getFileSize() <= 0 && !rpfFileEntry.isTextOrXml()) {
                z = false;
                rpfArchive.replaceFile(rpfFileEntry, readUriBytes, z);
                runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.31
                    @Override // java.lang.Runnable
                    public final void run() {
                        RpfEditorActivity.this.synthLambda_replaceEntryFromUri$35(rpfFileEntry);
                    }
                });
            }
            z = true;
            rpfArchive.replaceFile(rpfFileEntry, readUriBytes, z);
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.31
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_replaceEntryFromUri$35(rpfFileEntry);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.32
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_replaceEntryFromUri$36(th);
                }
            });
        }
    }

    public void synthLambda_replaceEntryFromUri$35(RpfFileEntry rpfFileEntry) {
        Toast.makeText(this, L10n.tr("File replaced successfully: ", "File successfully replaced: ") + rpfFileEntry.getName(), 0).show();
        refreshFolderView();
    }

    public void synthLambda_replaceEntryFromUri$36(Throwable th) {
        Toast.makeText(this, L10n.tr("Error replacing file: ", "File replace error: ") + th.getMessage(), 1).show();
    }

    private void addFileFromUri(final Uri uri) {
        final String strQueryFileName = queryFileName(uri);
        new Thread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.33
            @Override // java.lang.Runnable
            public final void run() {
                RpfEditorActivity.this.synthLambda_addFileFromUri$40(uri, strQueryFileName);
            }
        }).start();
    }

    public void synthLambda_addFileFromUri$40(Uri uri, final String str) {
        try {
            this.archive.addFile(this.currentDir, str, readUriBytes(uri));
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.34
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_addFileFromUri$38(str);
                }
            });
        } catch (Throwable th) {
            runOnUiThread(new Runnable() { // from class: com.openiv.gtavloader.rpf.RpfEditorActivity.35
                @Override // java.lang.Runnable
                public final void run() {
                    RpfEditorActivity.this.synthLambda_addFileFromUri$39(th);
                }
            });
        }
    }

    public void synthLambda_addFileFromUri$38(String str) {
        Toast.makeText(this, L10n.tr("File added successfully: ", "File successfully added: ") + str, 0).show();
        refreshFolderView();
    }

    public void synthLambda_addFileFromUri$39(Throwable th) {
        Toast.makeText(this, L10n.tr("Error adding file: ", "File add error: ") + th.getMessage(), 1).show();
    }

    private byte[] readUriBytes(Uri uri) throws Exception {
        InputStream inputStreamOpenInputStream = getContentResolver().openInputStream(uri);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
            while (true) {
                int i = inputStreamOpenInputStream.read(bArr);
                if (i == -1) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, i);
            }
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            if (inputStreamOpenInputStream != null) {
                inputStreamOpenInputStream.close();
            }
            return byteArray;
        } catch (Throwable th) {
            if (inputStreamOpenInputStream != null) {
                try {
                    inputStreamOpenInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private String queryFileName(Uri uri) {
        Uri uri2;
        int columnIndex;
        int iLastIndexOf;
        String string = null;
        if (!"content".equals(uri.getScheme())) {
            uri2 = uri;
        } else {
            try {
                uri2 = uri;
                try {
                    Cursor cursorQuery = getContentResolver().query(uri2, null, null, null, null);
                    if (cursorQuery != null) {
                        try {
                            if (cursorQuery.moveToFirst() && (columnIndex = cursorQuery.getColumnIndex("_display_name")) >= 0) {
                                string = cursorQuery.getString(columnIndex);
                            }
                        } finally {
                        }
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                } catch (Throwable th) {
                }
            } catch (Throwable th2) {
                uri2 = uri;
            }
        }
        if (string == null) {
            String path = uri2.getPath();
            string = path;
            if (path != null && (iLastIndexOf = string.lastIndexOf(47)) != -1) {
                string = string.substring(iLastIndexOf + 1);
            }
        }
        return (string == null || string.isEmpty()) ? "file.bin" : string;
    }

    public int dp(float f) {
        return Math.round(getResources().getDisplayMetrics().density * f);
    }

    private class EntryAdapter extends BaseAdapter {
        private EntryAdapter() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return RpfEditorActivity.this.displayedEntries.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return RpfEditorActivity.this.displayedEntries.get(i);
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            LinearLayout linearLayout;
            if (view == null) {
                linearLayout = new LinearLayout(RpfEditorActivity.this);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.setPadding(RpfEditorActivity.this.dp(12.0f), RpfEditorActivity.this.dp(10.0f), RpfEditorActivity.this.dp(12.0f), RpfEditorActivity.this.dp(10.0f));
                TextView textView = new TextView(RpfEditorActivity.this);
                textView.setId(1001);
                textView.setTextSize(18.0f);
                linearLayout.addView(textView, new LinearLayout.LayoutParams(RpfEditorActivity.this.dp(30.0f), -2));
                LinearLayout linearLayout3 = new LinearLayout(RpfEditorActivity.this);
                linearLayout3.setOrientation(1);
                TextView textView2 = new TextView(RpfEditorActivity.this);
                textView2.setId(1002);
                textView2.setTextSize(14.0f);
                textView2.setTextColor(Glass.TEXT);
                linearLayout3.addView(textView2);
                TextView textView3 = new TextView(RpfEditorActivity.this);
                textView3.setId(1003);
                textView3.setTextSize(10.0f);
                textView3.setTextColor(Glass.TEXT_3);
                linearLayout3.addView(textView3);
                linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            } else {
                linearLayout = (LinearLayout) view;
            }
            RpfEntry rpfEntry = (RpfEntry) RpfEditorActivity.this.displayedEntries.get(i);
            TextView textView4 = (TextView) linearLayout.findViewById(1001);
            TextView textView5 = (TextView) linearLayout.findViewById(1002);
            TextView textView6 = (TextView) linearLayout.findViewById(1003);
            if (rpfEntry.isDirectory()) {
                RpfDirectory rpfDirectory = (RpfDirectory) rpfEntry;
                textView4.setText("📁");
                textView5.setText(rpfEntry.getName());
                textView5.setTextColor(Glass.WARN);
                textView6.setText(L10n.tr("Folder (" + rpfDirectory.getChildren().size() + L10n.tr(" items)", " items)"), "Folder (" + rpfDirectory.getChildren().size() + " items)"));
            } else {
                RpfFileEntry rpfFileEntry = (RpfFileEntry) rpfEntry;
                if (rpfFileEntry.isNestedRpf()) {
                    textView4.setText("📦");
                    textView5.setTextColor(Glass.OK);
                } else if (rpfFileEntry.isTextOrXml()) {
                    textView4.setText("📝");
                    textView5.setTextColor(-7934036);
                } else if (rpfFileEntry.isResource()) {
                    textView4.setText("🎨");
                    textView5.setTextColor(Glass.ACCENT);
                } else {
                    textView4.setText("📄");
                    textView5.setTextColor(Glass.TEXT);
                }
                textView5.setText(rpfEntry.getName());
                textView6.setText(rpfFileEntry.getFormattedSize() + (rpfFileEntry.isCompressed() ? L10n.tr(" (Deflate compressed)", " (Deflate Compressed)") : "") + (rpfFileEntry.isEncrypted() ? " • 🔒 Encrypted" : ""));
            }
            linearLayout.setBackground(i % 2 == 0 ? Glass.surface(RpfEditorActivity.this, 14.0f, -1, 0.06f) : null);
            return linearLayout;
        }
    }
}
