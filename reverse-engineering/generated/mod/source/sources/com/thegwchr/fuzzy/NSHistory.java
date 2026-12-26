package com.thegwchr.fuzzy;

import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes15.dex */
public final class NSHistory {
    static final int LIMIT = 4096;
    static final int MAX = 5;
    static final ThreadLocal<ArrayList<String>> details = new ThreadLocal<>();
    static WeakReference<TextView> tile = new WeakReference<>(null);
    static boolean exiting = false;

    static Path path(Context context) {
        return new File(context.getFilesDir(), "ns_dlc_session_history.bin").toPath();
    }

    static List<String> read(Path path) {
        ArrayList arrayList = new ArrayList();
        try {
        } catch (Exception e) {
            arrayList.clear();
        }
        if (Files.isRegularFile(path, new LinkOption[0]) && Files.size(path) <= 65536) {
            DataInputStream dataInputStream = new DataInputStream(Files.newInputStream(path, new OpenOption[0]));
            try {
                int readInt = dataInputStream.readInt();
                if (readInt >= 0 && readInt <= 5) {
                    for (int i = 0; i < readInt; i++) {
                        arrayList.add(dataInputStream.readUTF());
                    }
                    dataInputStream.close();
                    return arrayList;
                }
                dataInputStream.close();
                return arrayList;
            } finally {
            }
        }
        return arrayList;
    }

    static void write(Path path, List<String> list) throws IOException {
        Path createTempFile = Files.createTempFile(path.getParent(), ".ns-hist-", ".tmp", new FileAttribute[0]);
        try {
            DataOutputStream dataOutputStream = new DataOutputStream(Files.newOutputStream(createTempFile, new OpenOption[0]));
            try {
                dataOutputStream.writeInt(list.size());
                Iterator<String> it = list.iterator();
                while (it.hasNext()) {
                    dataOutputStream.writeUTF(it.next());
                }
                dataOutputStream.close();
                try {
                    Files.move(createTempFile, path, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
                } catch (AtomicMoveNotSupportedException e) {
                    Files.move(createTempFile, path, StandardCopyOption.REPLACE_EXISTING);
                }
            } finally {
            }
        } finally {
            Files.deleteIfExists(createTempFile);
        }
    }

    static String bounded(String str, int i) {
        return str == null ? "Unknown error" : str.length() > i ? str.substring(0, i - 3) + "..." : str;
    }

    static synchronized void append(Path path, String str) throws IOException {
        synchronized (NSHistory.class) {
            List<String> read = read(path);
            read.add(0, bounded(str, 4096));
            while (read.size() > 5) {
                read.remove(read.size() - 1);
            }
            write(path, read);
        }
    }

    public static synchronized void record(Context context, String str) {
        synchronized (NSHistory.class) {
            if (!exiting) {
                try {
                    append(path(context), str);
                } catch (Exception e) {
                }
            }
        }
    }

    public static synchronized void clear(Context context) {
        synchronized (NSHistory.class) {
            try {
                Files.deleteIfExists(path(context));
            } catch (Exception e) {
            }
        }
    }

    public static synchronized void exit(Context context) {
        synchronized (NSHistory.class) {
            exiting = true;
            clear(context);
        }
    }

    public static void begin() {
        details.set(new ArrayList<>());
    }

    public static void detail(String str) {
        ArrayList<String> arrayList = details.get();
        if (arrayList == null || arrayList.size() >= 64) {
            return;
        }
        arrayList.add(bounded(str, 384));
    }

    public static void imported(String str) {
        detail(str + " - Imported");
    }

    public static void skipped(String str) {
        detail(str + " - Already installed; skipped");
    }

    public static void errors(List<?> list) {
        if (list != null) {
            Iterator<?> it = list.iterator();
            while (it.hasNext()) {
                detail(String.valueOf(it.next()));
            }
        }
    }

    public static void finish(Context context, String str) {
        ArrayList<String> arrayList = details.get();
        details.remove();
        if ("NS_DLC_CONFLICT".equals(str)) {
            return;
        }
        String bounded = bounded(str, 1024);
        if (arrayList != null && !arrayList.isEmpty()) {
            int indexOf = bounded.indexOf(" First error: ");
            if (indexOf >= 0) {
                bounded = bounded.substring(0, indexOf);
            }
            StringBuilder sb = new StringBuilder(bounded);
            Iterator<String> it = arrayList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                String next = it.next();
                if (sb.length() + next.length() + 1 > 4066) {
                    sb.append("\n...more DLC entries");
                    break;
                }
                sb.append('\n').append(next);
            }
            bounded = sb.toString();
        }
        record(context, "IMPORT\n" + bounded);
    }

    public static void failure(Context context, Exception exc) {
        String message = exc.getMessage();
        if ("NS_DLC_CONFLICT".equals(message)) {
            details.remove();
            return;
        }
        StringBuilder append = new StringBuilder().append("Import failed: ");
        if (message == null) {
            message = exc.getClass().getSimpleName();
        }
        finish(context, append.append(message).toString());
    }

    public static void crash(Context context, String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        record(context, "CRASH RECOVERY\n" + str);
    }

    static int dp(Context context, int i) {
        return Math.round(context.getResources().getDisplayMetrics().density * i);
    }

    static String summary(List<String> list) {
        if (list.isEmpty()) {
            return "DLC RECOVERY\nNo issues";
        }
        String[] split = list.get(0).split("\n", 3);
        return "DLC RECOVERY  |  " + list.size() + "/5\n" + bounded(split.length > 1 ? split[1] : split[0], 100);
    }

    public static void refresh(Context context) {
        TextView textView = tile.get();
        if (textView == null || textView.getContext() != context) {
            return;
        }
        List<String> read = read(path(context));
        textView.setText(summary(read));
        textView.setTextColor(read.isEmpty() ? -5977688 : -1780297);
    }

    static final class Open implements View.OnClickListener {
        final Activity c;

        Open(Activity activity) {
            this.c = activity;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            NSHistory.show(this.c);
        }
    }

    public static void attach(Activity activity, LinearLayout linearLayout) {
        try {
            TextView textView = new TextView(activity);
            textView.setTextSize(11.0f);
            textView.setGravity(19);
            textView.setPadding(dp(activity, 8), dp(activity, 5), dp(activity, 4), dp(activity, 5));
            textView.setBackgroundColor(-14079703);
            textView.setMaxLines(2);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = dp(activity, 2);
            linearLayout.addView(textView, layoutParams);
            tile = new WeakReference<>(textView);
            refresh(activity);
            textView.setOnClickListener(new Open(activity));
        } catch (Exception e) {
        }
    }

    static final class Clear implements DialogInterface.OnClickListener {
        final Activity c;

        Clear(Activity activity) {
            this.c = activity;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            NSHistory.clear(this.c);
            NSHistory.refresh(this.c);
        }
    }

    static void show(Activity activity) {
        try {
            List<String> read = read(path(activity));
            LinearLayout linearLayout = new LinearLayout(activity);
            linearLayout.setOrientation(1);
            linearLayout.setPadding(dp(activity, 16), dp(activity, 4), dp(activity, 16), dp(activity, 8));
            if (read.isEmpty()) {
                TextView textView = new TextView(activity);
                textView.setText("No issues. Up to 5 recent import or recovery events.");
                textView.setTextColor(-5977688);
                textView.setTextSize(12.0f);
                linearLayout.addView(textView);
            } else {
                int i = 0;
                while (i < read.size()) {
                    String str = read.get(i);
                    TextView textView2 = new TextView(activity);
                    i++;
                    textView2.setText(i + ". " + str);
                    textView2.setTextSize(12.0f);
                    textView2.setTextColor(str.startsWith("CRASH") ? -943462 : -2236963);
                    textView2.setPadding(0, dp(activity, 6), 0, dp(activity, 6));
                    linearLayout.addView(textView2);
                }
            }
            ScrollView scrollView = new ScrollView(activity);
            scrollView.addView(linearLayout);
            NSDialogStyle.show(NSDialogStyle.builder(activity).setTitle("DLC Recovery  (" + read.size() + "/5)").setView(scrollView).setNegativeButton("Clear History", new Clear(activity)).setPositiveButton("Close", (DialogInterface.OnClickListener) null));
        } catch (Exception e) {
        }
    }
}
