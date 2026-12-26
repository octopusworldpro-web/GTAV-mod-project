package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.system.Os;
import android.util.Log;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.security.MessageDigest;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicLong;
import me.zhanghai.android.libarchive.Archive;

/* loaded from: classes.dex */
final class DepotDownloader {
    private static final int ATTEMPTS = 5;
    static final long CHUNK = 33554432;
    private static final String TAG = "GTAVDepot";
    static final int WORKERS = 6;
    private long base;
    private volatile Exception failure;
    private long lastReport;
    private final Opener opener;
    private final Progress progress;
    private final ArrayDeque<Job> queue = new ArrayDeque<>();
    private final AtomicLong received = new AtomicLong();
    private long total;
    private final Verified verified;

    static final class Item {
        final File file;
        final String relative;
        final String sha256;
        final long size;
        final URL url;

        Item(File file, String str, long j, String str2, URL url) {
            this.file = file;
            this.relative = str;
            this.size = j;
            this.sha256 = str2;
            this.url = url;
        }
    }

    private static final class Job {
        final int chunk;
        final Target target;

        Job(Target target, int i) {
            this.target = target;
            this.chunk = i;
        }
    }

    interface Opener {
        HttpURLConnection open(URL url) throws IOException;
    }

    interface Progress {
        void report(long j, long j2);
    }

    private final class Target {
        FileChannel channel;
        final int chunks;
        final File chunksFile;
        RandomAccessFile data;
        MessageDigest digest;
        final boolean[] done;
        long hashedTo;
        final Item item;
        final File part;
        int remaining;
        RandomAccessFile sidecar;

        Target(Item item) throws IOException {
            this.item = item;
            File parentFile = item.file.getParentFile();
            this.part = new File(parentFile, item.file.getName() + "." + item.sha256 + ".fuzzy-part");
            this.chunksFile = new File(parentFile, item.file.getName() + "." + item.sha256 + ".fuzzy-chunks");
            int max = (int) Math.max(1L, (item.size + 33554431) / DepotDownloader.CHUNK);
            this.chunks = max;
            this.done = new boolean[max];
        }

        void close() {
            try {
                RandomAccessFile randomAccessFile = this.data;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
            } catch (IOException unused) {
            }
            try {
                RandomAccessFile randomAccessFile2 = this.sidecar;
                if (randomAccessFile2 != null) {
                    randomAccessFile2.close();
                }
            } catch (IOException unused2) {
            }
            this.data = null;
            this.sidecar = null;
        }

        void complete() throws Exception {
            StringBuilder sb = new StringBuilder();
            for (byte b : this.digest.digest()) {
                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
            }
            close();
            if (sb.toString().equals(this.item.sha256)) {
                Os.rename(this.part.getPath(), this.item.file.getPath());
                this.chunksFile.delete();
                Verified verified = DepotDownloader.this.verified;
                Item item = this.item;
                verified.remember(item.relative, item.file, item.sha256);
                return;
            }
            this.part.delete();
            this.chunksFile.delete();
            throw new IOException("SHA-256 mismatch for " + this.item.file.getName());
        }

        long end(int i) {
            return Math.min(this.item.size, (i + 1) * DepotDownloader.CHUNK);
        }

        synchronized boolean finished(int i) throws Exception {
            this.channel.force(false);
            this.done[i] = true;
            this.sidecar.seek(i);
            this.sidecar.write(1);
            this.remaining--;
            hashContiguous();
            return this.remaining == 0;
        }

        synchronized void hashContiguous() throws IOException {
            try {
                ByteBuffer allocate = ByteBuffer.allocate(Archive.FORMAT_RAR_V5);
                while (true) {
                    long j = this.hashedTo;
                    if (j >= this.item.size) {
                        break;
                    }
                    int i = (int) (j / DepotDownloader.CHUNK);
                    if (this.done[i]) {
                        long end = end(i);
                        while (this.hashedTo < end) {
                            allocate.clear();
                            allocate.limit((int) Math.min(allocate.capacity(), end - this.hashedTo));
                            int read = this.channel.read(allocate, this.hashedTo);
                            if (read <= 0) {
                                throw new IOException("Short read hashing " + this.item.file.getName());
                            }
                            this.digest.update(allocate.array(), 0, read);
                            this.hashedTo += read;
                        }
                    }
                }
            } finally {
            }
        }

        void open() throws Exception {
            int i;
            File parentFile = this.part.getParentFile();
            if (!parentFile.mkdirs() && !parentFile.isDirectory()) {
                throw new IOException("Cannot create " + parentFile);
            }
            if (this.part.length() > this.item.size && !this.part.delete()) {
                throw new IOException("Cannot reset partial file");
            }
            long length = this.part.length();
            if (this.chunksFile.isFile() && length == this.item.size) {
                byte[] bArr = new byte[this.chunks];
                RandomAccessFile randomAccessFile = new RandomAccessFile(this.chunksFile, "r");
                try {
                    if (randomAccessFile.length() == this.chunks) {
                        randomAccessFile.readFully(bArr);
                    }
                    randomAccessFile.close();
                    for (int i2 = 0; i2 < this.chunks; i2++) {
                        this.done[i2] = bArr[i2] == 1;
                    }
                } catch (Throwable th) {
                    try {
                        randomAccessFile.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } else {
                if (this.chunksFile.isFile() && !this.chunksFile.delete()) {
                    throw new IOException("Cannot reset " + this.chunksFile);
                }
                int i3 = 0;
                while (i3 < this.chunks) {
                    int i4 = i3 + 1;
                    if (i4 * DepotDownloader.CHUNK > length) {
                        break;
                    }
                    this.done[i3] = true;
                    i3 = i4;
                }
                long j = this.item.size;
                if (length == j && j > 0) {
                    Arrays.fill(this.done, true);
                }
            }
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(this.part, "rw");
            this.data = randomAccessFile2;
            randomAccessFile2.setLength(this.item.size);
            this.channel = this.data.getChannel();
            this.sidecar = new RandomAccessFile(this.chunksFile, "rw");
            byte[] bArr2 = new byte[this.chunks];
            int i5 = 0;
            while (true) {
                i = this.chunks;
                if (i5 >= i) {
                    break;
                }
                bArr2[i5] = this.done[i5] ? (byte) 1 : (byte) 0;
                i5++;
            }
            this.sidecar.setLength(i);
            this.sidecar.seek(0L);
            this.sidecar.write(bArr2);
            this.digest = MessageDigest.getInstance("SHA-256");
            for (boolean z : this.done) {
                if (!z) {
                    this.remaining++;
                }
            }
        }

        long start(int i) {
            return i * DepotDownloader.CHUNK;
        }
    }

    static final class Verified {
        private final SharedPreferences prefs;

        Verified(Context context) {
            this.prefs = context.getSharedPreferences("depot-verified", 0);
        }

        boolean known(String str, File file, long j, String str2) {
            if (!file.isFile() || file.length() != j) {
                return false;
            }
            StringBuilder sb = new StringBuilder();
            sb.append(j);
            sb.append(":");
            sb.append(file.lastModified());
            sb.append(":");
            sb.append(str2);
            return sb.toString().equals(this.prefs.getString(str, ""));
        }

        void remember(String str, File file, String str2) {
            this.prefs.edit().putString(str, file.length() + ":" + file.lastModified() + ":" + str2).apply();
        }
    }

    DepotDownloader(Opener opener, Progress progress, Verified verified) {
        this.opener = opener;
        this.progress = progress;
        this.verified = verified;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(14:6|(4:117|118|119|(11:121|9|(5:105|106|107|108|109)(1:11)|12|13|(5:15|(6:(1:18)|19|20|21|22|24)|30|31|(4:32|33|34|(4:36|(11:38|39|40|41|(5:66|67|68|42|43)|45|46|47|48|49|50)(1:79)|75|(3:55|56|58)(1:62))(5:86|87|88|89|(2:91|92)(2:93|94))))(6:(1:101)|19|20|21|22|24)|103|104|27|28|29))|8|9|(0)(0)|12|13|(0)(0)|103|104|27|28|29|2) */
    /* JADX WARN: Code restructure failed: missing block: B:102:0x00c3, code lost:
    
        if (("bytes " + r5 + "-" + (r7 - r18) + "/" + r4.item.size).equals(r11.getHeaderField("Content-Range")) != false) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:83:0x0129, code lost:
    
        throw new java.io.IOException("Download exceeds declared size");
     */
    /* JADX WARN: Code restructure failed: missing block: B:85:0x012a, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Removed duplicated region for block: B:100:0x0092  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x0049 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:11:0x0078  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0084  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0167 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:62:? A[Catch: all -> 0x0037, IOException -> 0x015d, SYNTHETIC, TRY_LEAVE, TryCatch #9 {all -> 0x0037, blocks: (B:118:0x002d, B:106:0x0049, B:109:0x0061, B:13:0x007c, B:21:0x0179, B:22:0x019f, B:28:0x01a2, B:30:0x00c5, B:61:0x016f, B:60:0x016c, B:88:0x0131, B:93:0x013e, B:94:0x015c, B:101:0x0094), top: B:117:0x002d }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void fetch(Job job, byte[] bArr) throws Exception {
        long j;
        long j2;
        int i;
        boolean z;
        StringBuilder sb;
        Throwable th;
        int read;
        Target target = job.target;
        long start = target.start(job.chunk);
        long end = target.end(job.chunk);
        IOException e = null;
        int i2 = 0;
        loop0: while (i2 < 5 && this.failure == null) {
            HttpURLConnection open = this.opener.open(target.item.url);
            long j3 = 0;
            if (start == 0) {
                try {
                    try {
                    } catch (IOException e2) {
                        e = e2;
                        j = start;
                        j2 = end;
                        i = i2;
                        this.received.addAndGet(-j3);
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(target.item.file.getName());
                        sb2.append(" chunk ");
                        sb2.append(job.chunk);
                        sb2.append(" attempt ");
                        int i3 = i + 1;
                        sb2.append(i3);
                        sb2.append(": ");
                        sb2.append(e.getMessage());
                        Log.w(TAG, sb2.toString());
                        SystemClock.sleep(1000 << Math.min(i, 4));
                        open.disconnect();
                        i2 = i3;
                        start = j;
                        end = j2;
                    }
                    if (end == target.item.size) {
                        z = true;
                        if (z) {
                            try {
                                j = 1;
                                sb = new StringBuilder();
                                sb.append("bytes=");
                                sb.append(start);
                                sb.append("-");
                                i = i2;
                            } catch (IOException e3) {
                                e = e3;
                                i = i2;
                            }
                            try {
                                sb.append(end - 1);
                                open.setRequestProperty("Range", sb.toString());
                            } catch (IOException e4) {
                                e = e4;
                                j = start;
                                j2 = end;
                                j3 = 0;
                                this.received.addAndGet(-j3);
                                StringBuilder sb22 = new StringBuilder();
                                sb22.append(target.item.file.getName());
                                sb22.append(" chunk ");
                                sb22.append(job.chunk);
                                sb22.append(" attempt ");
                                int i32 = i + 1;
                                sb22.append(i32);
                                sb22.append(": ");
                                sb22.append(e.getMessage());
                                Log.w(TAG, sb22.toString());
                                SystemClock.sleep(1000 << Math.min(i, 4));
                                open.disconnect();
                                i2 = i32;
                                start = j;
                                end = j2;
                            }
                        } else {
                            i = i2;
                            j = 1;
                        }
                        int responseCode = open.getResponseCode();
                        if (z) {
                            if (responseCode == 206) {
                            }
                            j = start;
                            j2 = end;
                            throw new IOException("Unexpected download response " + responseCode + " for " + target.item.file.getName());
                        }
                        if (responseCode != 200) {
                            if (responseCode != 206) {
                            }
                            j = start;
                            j2 = end;
                            try {
                                throw new IOException("Unexpected download response " + responseCode + " for " + target.item.file.getName());
                            } catch (IOException e5) {
                                e = e5;
                            }
                        }
                        InputStream inputStream = open.getInputStream();
                        j3 = 0;
                        while (true) {
                            try {
                                try {
                                    read = inputStream.read(bArr);
                                } catch (IOException e6) {
                                    e = e6;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                            }
                            if (read == -1) {
                                long j4 = start;
                                long j5 = end;
                                inputStream.close();
                                if (j3 == j5 - j4) {
                                    return;
                                }
                                throw new IOException("Incomplete download of " + target.item.file.getName());
                            }
                            j = start;
                            long j6 = read;
                            long j7 = j3 + j6;
                            if (j7 > end - j) {
                                break loop0;
                            }
                            try {
                                j2 = end;
                                long j8 = j + j3;
                                while (ByteBuffer.wrap(bArr, 0, read).hasRemaining()) {
                                    try {
                                        try {
                                            j8 += target.channel.write(r0, j8);
                                        } catch (Throwable th3) {
                                            th = th3;
                                        }
                                    } catch (Throwable th4) {
                                        th = th4;
                                        th = th;
                                        if (inputStream == null) {
                                        }
                                    }
                                }
                                try {
                                    this.received.addAndGet(j6);
                                    try {
                                        report(false);
                                        j3 = j7;
                                        start = j;
                                        end = j2;
                                    } catch (Throwable th5) {
                                        th = th5;
                                        th = th;
                                        if (inputStream == null) {
                                        }
                                    }
                                } catch (Throwable th6) {
                                    th = th6;
                                }
                            } catch (Throwable th7) {
                                th = th7;
                            }
                            th = th;
                            if (inputStream == null) {
                                throw th;
                            }
                            try {
                                inputStream.close();
                                throw th;
                            } catch (Throwable th8) {
                                th.addSuppressed(th8);
                                throw th;
                            }
                        }
                        e = e;
                        j = start;
                        j2 = end;
                        j3 = 0;
                        this.received.addAndGet(-j3);
                        StringBuilder sb222 = new StringBuilder();
                        sb222.append(target.item.file.getName());
                        sb222.append(" chunk ");
                        sb222.append(job.chunk);
                        sb222.append(" attempt ");
                        int i322 = i + 1;
                        sb222.append(i322);
                        sb222.append(": ");
                        sb222.append(e.getMessage());
                        Log.w(TAG, sb222.toString());
                        SystemClock.sleep(1000 << Math.min(i, 4));
                        open.disconnect();
                        i2 = i322;
                        start = j;
                        end = j2;
                    }
                } finally {
                    open.disconnect();
                }
            }
            z = false;
            if (z) {
            }
            int responseCode2 = open.getResponseCode();
            if (z) {
            }
            e = e;
            j = start;
            j2 = end;
            j3 = 0;
            this.received.addAndGet(-j3);
            StringBuilder sb2222 = new StringBuilder();
            sb2222.append(target.item.file.getName());
            sb2222.append(" chunk ");
            sb2222.append(job.chunk);
            sb2222.append(" attempt ");
            int i3222 = i + 1;
            sb2222.append(i3222);
            sb2222.append(": ");
            sb2222.append(e.getMessage());
            Log.w(TAG, sb2222.toString());
            SystemClock.sleep(1000 << Math.min(i, 4));
            open.disconnect();
            i2 = i3222;
            start = j;
            end = j2;
        }
        if (e == null) {
            throw new IOException("Download stopped");
        }
    }

    private Job next() {
        Job poll;
        synchronized (this.queue) {
            poll = this.failure != null ? null : this.queue.poll();
        }
        return poll;
    }

    private void report(boolean z) {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        synchronized (this) {
            if (!z) {
                try {
                    if (elapsedRealtime - this.lastReport < 250) {
                        return;
                    }
                } catch (Throwable th) {
                    throw th;
                }
            }
            this.lastReport = elapsedRealtime;
            this.progress.report(Math.min(this.total, this.base + this.received.get()), this.total);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void work() {
        byte[] bArr = new byte[Archive.FORMAT_ISO9660];
        while (true) {
            Job next = next();
            if (next == null) {
                return;
            }
            try {
                fetch(next, bArr);
                if (next.target.finished(next.chunk)) {
                    next.target.complete();
                }
            } catch (Exception e) {
                synchronized (this.queue) {
                    try {
                        if (this.failure == null) {
                            this.failure = e;
                        }
                        Log.w(TAG, "stopped: " + e);
                        return;
                    } catch (Throwable th) {
                        throw th;
                    }
                }
            }
        }
    }

    void download(List<Item> list, long j, long j2) throws Exception {
        this.base = j;
        this.total = j2;
        ArrayList arrayList = new ArrayList();
        int i = 0;
        try {
            Iterator<Item> it = list.iterator();
            long j3 = 0;
            while (it.hasNext()) {
                Target target = new Target(it.next());
                target.open();
                arrayList.add(target);
                for (int i2 = 0; i2 < target.chunks; i2++) {
                    if (target.done[i2]) {
                        this.received.addAndGet(target.end(i2) - target.start(i2));
                    } else {
                        this.queue.add(new Job(target, i2));
                        j3 += target.end(i2) - target.start(i2);
                    }
                }
            }
            File parentFile = list.isEmpty() ? null : list.get(0).file.getParentFile();
            if (parentFile != null && parentFile.getUsableSpace() < j3) {
                throw new IOException("Not enough free space");
            }
            Log.i(TAG, list.size() + " files, " + this.queue.size() + " chunks (" + (j3 / 1048576) + " MB) on 6 connections");
            int size = arrayList.size();
            int i3 = 0;
            while (i3 < size) {
                Object obj = arrayList.get(i3);
                i3++;
                ((Target) obj).hashContiguous();
            }
            int size2 = arrayList.size();
            int i4 = 0;
            while (i4 < size2) {
                Object obj2 = arrayList.get(i4);
                i4++;
                Target target2 = (Target) obj2;
                if (target2.remaining == 0) {
                    target2.complete();
                }
            }
            ArrayList arrayList2 = new ArrayList();
            for (int i5 = 0; i5 < 6; i5++) {
                Thread thread = new Thread(new Runnable() { // from class: com.thegwchr.fuzzy.e
                    @Override // java.lang.Runnable
                    public final void run() {
                        DepotDownloader.this.work();
                    }
                }, "depot-" + i5);
                arrayList2.add(thread);
                thread.start();
            }
            int size3 = arrayList2.size();
            int i6 = 0;
            while (i6 < size3) {
                Object obj3 = arrayList2.get(i6);
                i6++;
                ((Thread) obj3).join();
            }
            if (this.failure != null) {
                throw this.failure;
            }
            report(true);
            int size4 = arrayList.size();
            while (i < size4) {
                Object obj4 = arrayList.get(i);
                i++;
                ((Target) obj4).close();
            }
        } catch (Throwable th) {
            int size5 = arrayList.size();
            while (i < size5) {
                Object obj5 = arrayList.get(i);
                i++;
                ((Target) obj5).close();
            }
            throw th;
        }
    }
}
