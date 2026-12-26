package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.view.View;
import android.widget.LinearLayout;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes14.dex */
public final class NSRecovery {
    static final int MAX = 1048576;
    static final long WINDOW = 120000;

    public static void attach(Activity activity, LinearLayout linearLayout) {
        recover(activity);
        NSHistory.attach(activity, linearLayout);
    }

    static final class State {
        byte[] baseline;
        String notice = "";
        long started;
        byte[] trial;

        State() {
        }
    }

    static Path dir(Context context) throws Exception {
        byte[] digest = MessageDigest.getInstance("SHA-256").digest(GameFolders.user(context).getCanonicalPath().getBytes(StandardCharsets.UTF_8));
        StringBuilder sb = new StringBuilder();
        for (byte b : digest) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return context.getFilesDir().toPath().resolve("ns-recovery-" + ((Object) sb));
    }

    static Path list(Context context) {
        return GameFolders.user(context).toPath().resolve("ns_dlclist.xml");
    }

    static byte[] read(Path path) throws IOException {
        if (!Files.isRegularFile(path, new LinkOption[0]) || Files.size(path) > 1048576) {
            return null;
        }
        return Files.readAllBytes(path);
    }

    static byte[] loadBytes(DataInputStream dataInputStream) throws IOException {
        int readInt = dataInputStream.readInt();
        if (readInt == -1) {
            return null;
        }
        if (readInt < 0 || readInt > 1048576) {
            throw new IOException("Invalid state");
        }
        byte[] bArr = new byte[readInt];
        dataInputStream.readFully(bArr);
        return bArr;
    }

    static void put(DataOutputStream dataOutputStream, byte[] bArr) throws IOException {
        dataOutputStream.writeInt(bArr == null ? -1 : bArr.length);
        if (bArr != null) {
            dataOutputStream.write(bArr);
        }
    }

    static State load(Path path) throws IOException {
        State state = new State();
        if (!Files.exists(path, new LinkOption[0])) {
            return state;
        }
        DataInputStream dataInputStream = new DataInputStream(Files.newInputStream(path, new OpenOption[0]));
        try {
            if (dataInputStream.readInt() != 1314083378) {
                throw new IOException("Invalid recovery state");
            }
            state.started = dataInputStream.readLong();
            state.baseline = loadBytes(dataInputStream);
            state.trial = loadBytes(dataInputStream);
            state.notice = dataInputStream.readUTF();
            dataInputStream.close();
            return state;
        } catch (Throwable th) {
            try {
                dataInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static void write(Path path, byte[] bArr) throws IOException {
        Path createTempFile = Files.createTempFile(path.getParent(), ".ns-recover-", ".tmp", new FileAttribute[0]);
        try {
            Files.write(createTempFile, bArr, new OpenOption[0]);
            try {
                Files.move(createTempFile, path, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
                NSFileAccess.path(path);
            } catch (AtomicMoveNotSupportedException e) {
                Files.move(createTempFile, path, StandardCopyOption.REPLACE_EXISTING);
                NSFileAccess.path(path);
            }
        } finally {
            Files.deleteIfExists(createTempFile);
        }
    }

    static void save(Path path, State state) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
        try {
            dataOutputStream.writeInt(1314083378);
            dataOutputStream.writeLong(state.started);
            put(dataOutputStream, state.baseline);
            put(dataOutputStream, state.trial);
            dataOutputStream.writeUTF(state.notice);
            dataOutputStream.close();
            write(path, byteArrayOutputStream.toByteArray());
        } catch (Throwable th) {
            try {
                dataOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static Set<String> names(byte[] bArr) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (bArr == null) {
            return linkedHashSet;
        }
        Matcher matcher = Pattern.compile("(?i)<Item>\\s*dlcpacks:/([a-z0-9_.+-]+)/?\\s*</Item>").matcher(new String(bArr, StandardCharsets.UTF_8));
        while (matcher.find()) {
            linkedHashSet.add(matcher.group(1).toLowerCase(Locale.ROOT));
        }
        return linkedHashSet;
    }

    static Set<String> added(byte[] bArr, byte[] bArr2) {
        Set<String> names = names(bArr2);
        names.removeAll(names(bArr));
        return names;
    }

    static String summarize(Set<String> set) {
        StringBuilder sb = new StringBuilder();
        Iterator<String> it = set.iterator();
        int i = 0;
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            String next = it.next();
            int i2 = i + 1;
            if (i >= 12) {
                sb.append(", ...");
                break;
            }
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append(next);
            i = i2;
        }
        return sb.toString();
    }

    static boolean decide(State state, Path path, int i, int i2, long j) throws IOException {
        if (state.started <= 0 || j < state.started) {
            return false;
        }
        byte[] read = read(path);
        boolean z = i == 4 || i == 5 || (i == 2 && (i2 == 11 || i2 == 6 || i2 == 7));
        boolean z2 = j - state.started <= WINDOW;
        Set<String> added = added(state.baseline, state.trial);
        if (z && z2 && state.baseline != null && state.trial != null && Arrays.equals(read, state.trial) && !added.isEmpty()) {
            write(path, state.baseline);
            state.notice = "Auto disabled " + added.size() + ": " + summarize(added) + ". Previous DLC list restored after startup crash. Suspected DLC; no files deleted.";
        } else if (z && z2 && state.trial != null && Arrays.equals(read, state.trial) && state.baseline == null) {
            state.notice = "Startup crash detected. No previous DLC list available; no automatic changes.";
        } else if (!z && state.trial != null && Arrays.equals(read, state.trial) && (i == 1 || j - state.started > WINDOW)) {
            state.baseline = state.trial;
        }
        state.started = 0L;
        state.trial = null;
        return true;
    }

    public static synchronized void recover(Context context) {
        ActivityManager activityManager;
        synchronized (NSRecovery.class) {
            try {
                Path dir = dir(context);
                State load = load(dir);
                if (load.started != 0 && (activityManager = (ActivityManager) context.getSystemService("activity")) != null) {
                    ApplicationExitInfo applicationExitInfo = null;
                    for (ApplicationExitInfo applicationExitInfo2 : activityManager.getHistoricalProcessExitReasons(context.getPackageName(), 0, 16)) {
                        if ((context.getPackageName() + ":game").equals(applicationExitInfo2.getProcessName()) && applicationExitInfo2.getTimestamp() >= load.started && (applicationExitInfo == null || applicationExitInfo2.getTimestamp() > applicationExitInfo.getTimestamp())) {
                            applicationExitInfo = applicationExitInfo2;
                        }
                    }
                    if (applicationExitInfo != null) {
                        Path list = list(context);
                        int reason = applicationExitInfo.getReason();
                        int status = applicationExitInfo.getStatus();
                        long timestamp = applicationExitInfo.getTimestamp();
                        load.notice = "";
                        if (decide(load, list, reason, status, timestamp)) {
                            save(dir, load);
                            NSHistory.crash(context, load.notice);
                        }
                    }
                }
            } catch (Exception e) {
            }
        }
    }

    public static synchronized void beforeApply(Context context) {
        synchronized (NSRecovery.class) {
            try {
                recover(context);
                Path dir = dir(context);
                State load = load(dir);
                byte[] read = read(list(context));
                if (load.baseline == null && read != null && !names(read).isEmpty()) {
                    load.baseline = read;
                    save(dir, load);
                }
            } catch (Exception e) {
            }
        }
    }

    public static synchronized void launch(Context context, Intent intent) {
        byte[] read;
        synchronized (NSRecovery.class) {
            try {
                recover(context);
                Path dir = dir(context);
                State load = load(dir);
                load.started = 0L;
                load.trial = null;
                if (intent.getBooleanExtra("com.thegwchr.fuzzy.NS_SANDBOX", false) && (read = read(list(context))) != null && !names(read).isEmpty()) {
                    load.started = System.currentTimeMillis();
                    load.trial = read;
                }
                save(dir, load);
            } catch (Exception e) {
            }
        }
    }

    /* renamed from: com.thegwchr.fuzzy.NSRecovery$1, reason: invalid class name */
    class AnonymousClass1 implements View.OnClickListener {
        final /* synthetic */ Activity val$c;
        final /* synthetic */ String val$info;

        AnonymousClass1(Activity activity, String str) {
            this.val$c = activity;
            this.val$info = str;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new AlertDialog.Builder(this.val$c).setTitle("DLC Recovery").setMessage(this.val$info.isEmpty() ? "No recovery events. New DLC changes are checked after a startup crash." : this.val$info).setPositiveButton("OK", (DialogInterface.OnClickListener) null).show();
        }
    }

    static String notice(Context context) {
        try {
            return load(dir(context)).notice;
        } catch (Exception e) {
            return "Recovery status unavailable";
        }
    }
}
