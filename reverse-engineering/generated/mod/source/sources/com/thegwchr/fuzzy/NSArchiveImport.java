package com.thegwchr.fuzzy;

import java.io.BufferedOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PushbackInputStream;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.function.Consumer;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import me.zhanghai.android.libarchive.Archive;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes11.dex */
public final class NSArchiveImport {
    static final String[] EXT = {".ydd", ".yft", ".ymt", ".ytd"};
    static final long LIMIT = 2147483648L;
    static final int MAX = 4096;

    static final class Budget {
        int count;
        long n;

        Budget() {
        }

        void add(int i) throws IOException {
            this.n += i;
            if (this.n > NSArchiveImport.LIMIT) {
                throw new IOException("Archive expands beyond 2 GiB");
            }
        }

        void entry() throws IOException {
            int i = this.count + 1;
            this.count = i;
            if (i > 4096) {
                throw new IOException("Too many archive entries");
            }
        }
    }

    static void copy(InputStream inputStream, OutputStream outputStream, Budget budget) throws IOException {
        byte[] bArr = new byte[Archive.FORMAT_CPIO];
        while (true) {
            int read = inputStream.read(bArr);
            if (read == -1) {
                return;
            }
            if (read != 0) {
                budget.add(read);
                outputStream.write(bArr, 0, read);
            }
        }
    }

    static String safe(String str) throws IOException {
        if (str == null) {
            throw new IOException("Missing archive path");
        }
        String replace = str.replace('\\', '/');
        while (replace.startsWith("./")) {
            replace = replace.substring(2);
        }
        if (!replace.isEmpty() && replace.length() <= 1024 && !replace.startsWith("/") && replace.indexOf(58) < 0) {
            if (replace.indexOf(0) < 0) {
                for (String str2 : replace.split("/")) {
                    if (str2.equals("..")) {
                        throw new IOException("Unsafe archive path");
                    }
                }
                return replace;
            }
        }
        throw new IOException("Unsafe archive path");
    }

    /* JADX WARN: Removed duplicated region for block: B:80:0x015b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static void nativeZip(Path path, Path path2) throws IOException {
        Throwable th;
        long readNew;
        Budget budget;
        ByteBuffer byteBuffer;
        byte[] pathname;
        Budget budget2 = new Budget();
        byte[] bArr = new byte[Archive.FORMAT_CPIO];
        ByteBuffer allocateDirect = ByteBuffer.allocateDirect(Archive.FORMAT_CPIO);
        long j = 0;
        try {
            try {
                try {
                    ZipOutputStream zipOutputStream = new ZipOutputStream(new BufferedOutputStream(Files.newOutputStream(path2, new OpenOption[0])));
                    try {
                        zipOutputStream.setLevel(0);
                        readNew = Archive.readNew();
                    } catch (Throwable th2) {
                        th = th2;
                    }
                    try {
                        if (readNew == 0) {
                            throw new IOException("Archive decoder unavailable");
                        }
                        Archive.readSupportFormatRar(readNew);
                        Archive.readSupportFormatRar5(readNew);
                        Archive.readSupportFormat7zip(readNew);
                        Archive.readOpenFileName(readNew, path.toAbsolutePath().toString().getBytes(StandardCharsets.UTF_8), 65536L);
                        while (true) {
                            long readNextHeader = Archive.readNextHeader(readNew);
                            if (readNextHeader == j) {
                                zipOutputStream.close();
                                if (readNew != 0) {
                                    Archive.readFree(readNew);
                                    return;
                                }
                                return;
                            }
                            budget2.entry();
                            if (ArchiveEntry.isEncrypted(readNextHeader)) {
                                throw new IOException("Password-protected archive is unsupported");
                            }
                            if (ArchiveEntry.filetype(readNextHeader) != 32768) {
                                budget = budget2;
                                byteBuffer = allocateDirect;
                            } else if (ArchiveEntry.hardlinkIsSet(readNextHeader)) {
                                budget = budget2;
                                byteBuffer = allocateDirect;
                            } else {
                                String pathnameUtf8 = ArchiveEntry.pathnameUtf8(readNextHeader);
                                if (pathnameUtf8 == null && (pathname = ArchiveEntry.pathname(readNextHeader)) != null) {
                                    pathnameUtf8 = new String(pathname, StandardCharsets.UTF_8);
                                }
                                String safe = safe(pathnameUtf8);
                                if (ArchiveEntry.sizeIsSet(readNextHeader) && ArchiveEntry.size(readNextHeader) > LIMIT - budget2.n) {
                                    throw new IOException("Archive expands beyond 2 GiB");
                                }
                                zipOutputStream.putNextEntry(new ZipEntry(safe));
                                long j2 = 0;
                                while (true) {
                                    allocateDirect.clear();
                                    Archive.readData(readNew, allocateDirect);
                                    int position = allocateDirect.position();
                                    if (position <= 0) {
                                        break;
                                    }
                                    allocateDirect.flip();
                                    allocateDirect.get(bArr, 0, position);
                                    budget2.add(position);
                                    j2 += position;
                                    zipOutputStream.write(bArr, 0, position);
                                    budget2 = budget2;
                                    allocateDirect = allocateDirect;
                                }
                                if (ArchiveEntry.sizeIsSet(readNextHeader) && ArchiveEntry.size(readNextHeader) != j2) {
                                    throw new IOException("Incomplete archive entry: " + safe);
                                }
                                zipOutputStream.closeEntry();
                                j = 0;
                            }
                            Archive.readDataSkip(readNew);
                            budget2 = budget;
                            allocateDirect = byteBuffer;
                            j = 0;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        try {
                            zipOutputStream.close();
                            throw th;
                        } catch (Throwable th4) {
                            th.addSuppressed(th4);
                            throw th;
                        }
                    }
                } catch (Throwable th5) {
                    th = th5;
                    if (0 != 0) {
                        Archive.readFree(0L);
                    }
                    throw th;
                }
            } catch (LinkageError e) {
                e = e;
                throw new IOException("Archive decoder could not load: " + e.getMessage(), e);
            }
        } catch (LinkageError e2) {
            e = e2;
            throw new IOException("Archive decoder could not load: " + e.getMessage(), e);
        } catch (Throwable th6) {
            th = th6;
            if (0 != 0) {
            }
            throw th;
        }
    }

    static final class Part {
        long crc;
        Path file;
        long size;

        Part(Path path, long j, long j2) {
            this.file = path;
            this.crc = j;
            this.size = j2;
        }
    }

    static final class Group {
        String model;
        Map<String, Part> parts = new TreeMap();
        String path;

        Group(String str, String str2) {
            this.path = str;
            this.model = str2;
        }

        boolean complete() {
            for (String str : NSArchiveImport.EXT) {
                if (!this.parts.containsKey(str)) {
                    return false;
                }
            }
            return true;
        }
    }

    static final class Scan {
        final Path dir;
        boolean ready;
        boolean vehicleMeta;
        final Budget budget = new Budget();
        final Map<String, Group> groups = new TreeMap();
        final Map<String, Path> metas = new TreeMap();
        final List<Path> notes = new ArrayList();

        Scan(Path path) {
            this.dir = path;
        }

        Path save(ZipFile zipFile, ZipEntry zipEntry) throws IOException {
            if (zipEntry.getSize() > NSArchiveImport.LIMIT - this.budget.n) {
                throw new IOException("Archive expands beyond 2 GiB");
            }
            Path createTempFile = Files.createTempFile(this.dir, "entry-", ".bin", new FileAttribute[0]);
            InputStream inputStream = zipFile.getInputStream(zipEntry);
            try {
                OutputStream newOutputStream = Files.newOutputStream(createTempFile, new OpenOption[0]);
                try {
                    NSArchiveImport.copy(inputStream, newOutputStream, this.budget);
                    if (newOutputStream != null) {
                        newOutputStream.close();
                    }
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    if (zipEntry.getSize() < 0 || Files.size(createTempFile) == zipEntry.getSize()) {
                        return createTempFile;
                    }
                    throw new IOException("Incomplete ZIP entry");
                } finally {
                }
            } catch (Throwable th) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }

        /* JADX WARN: Code restructure failed: missing block: B:72:0x0014, code lost:
        
            continue;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        void scan(Path path, String str, int i) throws IOException {
            if (i > 3) {
                throw new IOException("Too many nested archive levels");
            }
            ZipFile zipFile = new ZipFile(path.toFile());
            try {
                Enumeration<? extends ZipEntry> entries = zipFile.entries();
                while (entries.hasMoreElements()) {
                    ZipEntry nextElement = entries.nextElement();
                    this.budget.entry();
                    if (!nextElement.isDirectory()) {
                        String safe = NSArchiveImport.safe(nextElement.getName());
                        int lastIndexOf = safe.lastIndexOf(47);
                        String str2 = str + (lastIndexOf >= 0 ? safe.substring(0, lastIndexOf + 1) : "");
                        String lowerCase = safe.substring(lastIndexOf + 1).toLowerCase(Locale.ROOT);
                        if (lowerCase.equals("dlc.rpf")) {
                            this.ready = true;
                        } else {
                            if (!lowerCase.endsWith(".zip") && !lowerCase.endsWith(".oiv")) {
                                if (lowerCase.equals("vehicles.meta")) {
                                    this.vehicleMeta = true;
                                } else if (lowerCase.equals("peds.meta")) {
                                    if (nextElement.getSize() <= 8388608) {
                                        if (this.metas.put(str2, save(zipFile, nextElement)) != null) {
                                            throw new IOException("Duplicate peds.meta: " + str2);
                                        }
                                    } else {
                                        continue;
                                    }
                                } else if (!lowerCase.endsWith(".txt") || nextElement.getSize() < 0 || nextElement.getSize() > 65536 || this.notes.size() >= 8) {
                                    String[] strArr = NSArchiveImport.EXT;
                                    int length = strArr.length;
                                    int i2 = 0;
                                    while (true) {
                                        if (i2 < length) {
                                            String str3 = strArr[i2];
                                            if (lowerCase.endsWith(str3)) {
                                                String substring = lowerCase.substring(0, lowerCase.length() - 4);
                                                if (substring.matches("[a-z0-9_]{1,48}")) {
                                                    String str4 = str2 + "\u0000" + substring;
                                                    Group group = this.groups.get(str4);
                                                    if (group == null) {
                                                        group = new Group(str2, substring);
                                                        this.groups.put(str4, group);
                                                    }
                                                    if (group.parts.containsKey(str3)) {
                                                        throw new IOException("Duplicate resource in folder: " + lowerCase);
                                                    }
                                                    Path save = save(zipFile, nextElement);
                                                    group.parts.put(str3, new Part(save, nextElement.getCrc(), Files.size(save)));
                                                }
                                            } else {
                                                i2++;
                                            }
                                        }
                                    }
                                } else {
                                    this.notes.add(save(zipFile, nextElement));
                                }
                            }
                            Path save2 = save(zipFile, nextElement);
                            try {
                                scan(save2, str2 + lowerCase + "!/", i + 1);
                                Files.deleteIfExists(save2);
                            } catch (Throwable th) {
                                Files.deleteIfExists(save2);
                                throw th;
                            }
                        }
                    }
                }
                zipFile.close();
            } finally {
            }
        }
    }

    static void add(ZipOutputStream zipOutputStream, String str, Path path) throws IOException {
        zipOutputStream.putNextEntry(new ZipEntry(str));
        InputStream newInputStream = Files.newInputStream(path, new OpenOption[0]);
        try {
            byte[] bArr = new byte[Archive.FORMAT_CPIO];
            while (true) {
                int read = newInputStream.read(bArr);
                if (read == -1) {
                    break;
                } else {
                    zipOutputStream.write(bArr, 0, read);
                }
            }
            if (newInputStream != null) {
                newInputStream.close();
            }
            zipOutputStream.closeEntry();
        } catch (Throwable th) {
            if (newInputStream != null) {
                try {
                    newInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    static int selectPed(Path path, Path path2, Path path3) throws IOException {
        Scan scan = new Scan(path3);
        scan.scan(path, "", 0);
        return selectPed(scan, path2);
    }

    /* JADX WARN: Code restructure failed: missing block: B:23:0x0076, code lost:
    
        throw new java.io.IOException("Multiple complete variants for " + r2.model + "; choose one model archive");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static int selectPed(Scan scan, Path path) throws IOException {
        TreeMap treeMap = new TreeMap();
        Iterator<Group> it = scan.groups.values().iterator();
        loop0: while (true) {
            int i = 0;
            if (!it.hasNext()) {
                if (treeMap.isEmpty()) {
                    return scan.ready ? 2 : 0;
                }
                if (treeMap.size() > 64) {
                    throw new IOException("Too many PED models");
                }
                ZipOutputStream zipOutputStream = new ZipOutputStream(new BufferedOutputStream(Files.newOutputStream(path, new OpenOption[0])));
                try {
                    zipOutputStream.setLevel(0);
                    HashSet hashSet = new HashSet();
                    for (Group group : treeMap.values()) {
                        hashSet.add(group.path);
                        for (String str : EXT) {
                            add(zipOutputStream, group.model + str, group.parts.get(str).file);
                        }
                    }
                    if (hashSet.size() == 1) {
                        Path path2 = scan.metas.get(hashSet.iterator().next());
                        if (path2 == null && scan.metas.size() == 1) {
                            path2 = scan.metas.values().iterator().next();
                        }
                        if (path2 != null) {
                            add(zipOutputStream, "peds.meta", path2);
                        }
                    }
                    while (i < scan.notes.size()) {
                        add(zipOutputStream, "readme-" + i + ".txt", scan.notes.get(i));
                        i++;
                    }
                    zipOutputStream.close();
                    return 1;
                } catch (Throwable th) {
                    try {
                        zipOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            }
            Group next = it.next();
            if (next.complete()) {
                Group group2 = (Group) treeMap.get(next.model);
                if (group2 != null) {
                    String[] strArr = EXT;
                    int length = strArr.length;
                    while (i < length) {
                        String str2 = strArr[i];
                        Part part = group2.parts.get(str2);
                        Part part2 = next.parts.get(str2);
                        if (part.crc != part2.crc || part.size != part2.size) {
                            break loop0;
                        }
                        i++;
                    }
                } else {
                    treeMap.put(next.model, next);
                }
            }
        }
    }

    static boolean eq(byte[] bArr, int... iArr) {
        if (bArr.length < iArr.length) {
            return false;
        }
        for (int i = 0; i < iArr.length; i++) {
            if ((bArr[i] & 255) != iArr[i]) {
                return false;
            }
        }
        return true;
    }

    static void cleanup(Path path) {
        try {
            Stream<Path> walk = Files.walk(path, new FileVisitOption[0]);
            try {
                walk.sorted(Comparator.reverseOrder()).forEach(new Consumer() { // from class: com.thegwchr.fuzzy.NSArchiveImport$$ExternalSyntheticLambda0
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        Files.deleteIfExists((Path) obj);
                    }
                });
                if (walk != null) {
                    walk.close();
                }
            } finally {
            }
        } catch (IOException e) {
        }
    }

    static int classify(Scan scan) throws IOException {
        boolean z = false;
        if (scan.ready) {
            return 0;
        }
        boolean z2 = false;
        for (Group group : scan.groups.values()) {
            if (group.complete()) {
                z = true;
            } else if (group.parts.containsKey(".yft") && group.parts.containsKey(".ytd") && !group.parts.containsKey(".ydd") && !group.parts.containsKey(".ymt")) {
                z2 = true;
            }
        }
        if (z && scan.vehicleMeta) {
            throw new IOException("Mixed PED and vehicle resources. Import each mod archive separately.");
        }
        if (z) {
            return 4;
        }
        if (scan.vehicleMeta && z2) {
            return 1;
        }
        if (z2 || scan.vehicleMeta) {
            throw new IOException("Incomplete vehicle mod: model, texture and vehicles.meta are required.");
        }
        throw new IOException("No ready DLC or complete PED/vehicle model set found.");
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0073 A[Catch: all -> 0x007d, TRY_ENTER, TRY_LEAVE, TryCatch #5 {all -> 0x007d, blocks: (B:23:0x0073, B:31:0x0087, B:32:0x008e, B:33:0x008f, B:45:0x0105, B:81:0x0125, B:82:0x0128, B:35:0x009c, B:39:0x00b2, B:42:0x00c6, B:49:0x00cf, B:51:0x00df, B:54:0x00ec, B:55:0x00f3, B:56:0x00f4, B:60:0x0102, B:64:0x0117, B:69:0x0114, B:70:0x00b9, B:74:0x0123, B:79:0x0120, B:66:0x010f, B:37:0x00a8, B:58:0x00fc, B:76:0x011b), top: B:21:0x0071, outer: #4, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0080  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static synchronized String install(InputStream inputStream, Path path, int i, Set<String> set) throws Exception {
        boolean z;
        boolean eq;
        int i2;
        String install;
        synchronized (NSArchiveImport.class) {
            PushbackInputStream pushbackInputStream = new PushbackInputStream(inputStream, 8);
            byte[] bArr = new byte[8];
            int i3 = 0;
            while (i3 < 8) {
                int read = pushbackInputStream.read(bArr, i3, 8 - i3);
                if (read <= 0) {
                    break;
                }
                i3 += read;
            }
            if (i3 > 0) {
                pushbackInputStream.unread(bArr, 0, i3);
            }
            byte[] copyOf = Arrays.copyOf(bArr, i3);
            boolean eq2 = eq(copyOf, 82, 97, 114, 33, 26, 7);
            boolean eq3 = eq(copyOf, 55, 122, 188, 175, 39, 28);
            try {
                if (!eq(copyOf, 80, 75, 3, 4) && !eq(copyOf, 80, 75, 5, 6) && !eq(copyOf, 80, 75, 7, 8)) {
                    z = false;
                    eq = eq(copyOf, 55, 70, 80, 82);
                    i2 = NSPackMaker.category;
                    if (!eq) {
                        NSPackMaker.category = 0;
                        return NSPackMaker.install(pushbackInputStream, path, i, set);
                    }
                    if (!eq2 && !eq3 && !z) {
                        throw new IOException("Unsupported archive. Choose ZIP, RAR, 7Z, RPF or OIV.");
                    }
                    Files.createDirectories(path, new FileAttribute[0]);
                    Path createTempDirectory = Files.createTempDirectory(path, ".ns-archive-", new FileAttribute[0]);
                    try {
                        Path resolve = createTempDirectory.resolve("input.arc");
                        OutputStream newOutputStream = Files.newOutputStream(resolve, new OpenOption[0]);
                        try {
                            copy(pushbackInputStream, newOutputStream, new Budget());
                            if (newOutputStream != null) {
                                newOutputStream.close();
                            }
                            if (eq2 || eq3) {
                                Path resolve2 = createTempDirectory.resolve("unpacked.zip");
                                nativeZip(resolve, resolve2);
                                Files.deleteIfExists(resolve);
                                resolve = resolve2;
                            }
                            String install2 = NSMultiDlc.install(resolve, createTempDirectory, path, i, set);
                            if (install2 != null) {
                                install = install2;
                            } else {
                                Scan scan = new Scan(createTempDirectory);
                                scan.scan(resolve, "", 0);
                                int classify = classify(scan);
                                if (classify == 4) {
                                    resolve = createTempDirectory.resolve("selected.zip");
                                    if (selectPed(scan, resolve) != 1) {
                                        throw new IOException("No complete PED set");
                                    }
                                }
                                NSPackMaker.category = classify;
                                InputStream newInputStream = Files.newInputStream(resolve, new OpenOption[0]);
                                try {
                                    install = NSPackMaker.install(newInputStream, path, i, set);
                                    if (newInputStream != null) {
                                        newInputStream.close();
                                    }
                                } finally {
                                }
                            }
                            return install;
                        } finally {
                        }
                    } finally {
                        cleanup(createTempDirectory);
                    }
                }
                if (!eq) {
                }
            } finally {
                NSPackMaker.category = i2;
            }
            z = true;
            eq = eq(copyOf, 55, 70, 80, 82);
            i2 = NSPackMaker.category;
        }
    }

    public static void main(String[] strArr) throws Exception {
        Path path = Paths.get(strArr[2], new String[0]);
        Files.createDirectories(path, new FileAttribute[0]);
        System.out.println(selectPed(Paths.get(strArr[0], new String[0]), Paths.get(strArr[1], new String[0]), path));
    }
}
