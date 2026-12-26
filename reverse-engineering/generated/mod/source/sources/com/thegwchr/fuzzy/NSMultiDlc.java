package com.thegwchr.fuzzy;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.CopyOption;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import me.zhanghai.android.libarchive.Archive;

/* loaded from: classes13.dex */
public final class NSMultiDlc {
    private static final long LIMIT = 2147483648L;
    private long bytes;
    private int canonical;
    private int entries;
    private int incompatible;
    private int seq;
    private final Path work;
    private final List<Item> items = new ArrayList();
    private final List<String> errors = new ArrayList();

    private NSMultiDlc(Path path) {
        this.work = path;
    }

    private static final class Item {
        final Path file;
        final String label;
        final boolean named;
        final String parent;

        Item(Path path, String str, String str2, boolean z) {
            this.file = path;
            this.parent = str;
            this.label = str2;
            this.named = z;
        }
    }

    private static String checked(String str) throws IOException {
        String replace = str.replace('\\', '/');
        while (replace.startsWith("./")) {
            replace = replace.substring(2);
        }
        if (!replace.startsWith("/") && replace.indexOf(58) < 0) {
            if (replace.indexOf(0) < 0) {
                for (String str2 : replace.split("/")) {
                    if (str2.equals("..")) {
                        throw new IOException("Invalid archive path");
                    }
                }
                return replace;
            }
        }
        throw new IOException("Invalid archive path");
    }

    private static boolean valid(String str) {
        return (str == null || !str.matches("[a-zA-Z0-9_.+-]+") || str.startsWith(".")) ? false : true;
    }

    /* JADX WARN: Code restructure failed: missing block: B:32:0x009a, code lost:
    
        r3.close();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private Path extract(ZipFile zipFile, ZipEntry zipEntry, String str) throws IOException {
        Path path = this.work;
        StringBuilder append = new StringBuilder().append("part-");
        int i = this.seq;
        this.seq = i + 1;
        Path resolve = path.resolve(append.append(i).append(str).toString());
        try {
            InputStream inputStream = zipFile.getInputStream(zipEntry);
            try {
                OutputStream newOutputStream = Files.newOutputStream(resolve, StandardOpenOption.CREATE_NEW);
                try {
                    byte[] bArr = new byte[Archive.FORMAT_CPIO];
                    CRC32 crc32 = new CRC32();
                    long j = 0;
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read != -1) {
                            long j2 = read;
                            this.bytes += j2;
                            j += j2;
                            if (this.bytes > LIMIT) {
                                throw new IOException("Archive expands beyond 2 GiB");
                            }
                            newOutputStream.write(bArr, 0, read);
                            crc32.update(bArr, 0, read);
                        } else {
                            if ((zipEntry.getSize() >= 0 && j != zipEntry.getSize()) || (zipEntry.getCrc() >= 0 && crc32.getValue() != zipEntry.getCrc())) {
                                throw new IOException("Archive entry CRC mismatch");
                            }
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            return resolve;
                        }
                    }
                } finally {
                }
            } finally {
            }
        } catch (IOException e) {
            Files.deleteIfExists(resolve);
            throw e;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:62:0x0190, code lost:
    
        if (r13 == null) goto L94;
     */
    /* JADX WARN: Removed duplicated region for block: B:57:0x016b  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x016e  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0170  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0128 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x01e6 A[Catch: all -> 0x01f6, TryCatch #4 {all -> 0x01f6, blocks: (B:5:0x0014, B:6:0x0018, B:8:0x001e, B:10:0x002e, B:13:0x0035, B:17:0x005a, B:18:0x0063, B:21:0x0071, B:23:0x0077, B:25:0x007d, B:27:0x0083, B:30:0x00c0, B:32:0x00c6, B:34:0x00ce, B:35:0x00d4, B:40:0x00f4, B:42:0x00fa, B:44:0x0100, B:46:0x0106, B:49:0x010f, B:51:0x0115, B:55:0x011f, B:61:0x018d, B:63:0x0192, B:96:0x01e1, B:98:0x01e6, B:99:0x01e9, B:92:0x01d9, B:106:0x0089, B:109:0x00a0, B:112:0x0054, B:117:0x01ea, B:118:0x01f1), top: B:4:0x0014 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void scan(Path path, String str, int i) throws IOException {
        boolean z;
        Path path2;
        if (i > 3) {
            throw new IOException("Nested archive depth exceeds 3");
        }
        ZipFile zipFile = new ZipFile(path.toFile());
        try {
            Enumeration<? extends ZipEntry> entries = zipFile.entries();
            while (entries.hasMoreElements()) {
                ZipEntry nextElement = entries.nextElement();
                int i2 = this.entries + 1;
                this.entries = i2;
                if (i2 > 4096) {
                    throw new IOException("Too many archive entries");
                }
                if (!nextElement.isDirectory()) {
                    String checked = checked(nextElement.getName());
                    String lowerCase = checked.toLowerCase(Locale.ROOT);
                    int lastIndexOf = checked.lastIndexOf(47);
                    String substring = checked.substring(lastIndexOf + 1);
                    String substring2 = lastIndexOf < 0 ? null : checked.substring(0, lastIndexOf);
                    if (substring2 != null) {
                        substring2 = substring2.substring(substring2.lastIndexOf(47) + 1);
                    }
                    if ((lowerCase.endsWith(".rpf") || lowerCase.endsWith(".zip") || lowerCase.endsWith(".rar") || lowerCase.endsWith(".7z") || lowerCase.endsWith(".oiv")) && NSCompatibility.folder(str + checked)) {
                        this.incompatible++;
                        this.errors.add(substring + ": Enhanced folder skipped");
                    } else if (lowerCase.endsWith(".rpf")) {
                        boolean equalsIgnoreCase = substring.equalsIgnoreCase("dlc.rpf");
                        if (equalsIgnoreCase) {
                            this.canonical++;
                        }
                        this.items.add(new Item(extract(zipFile, nextElement, ".rpf"), substring2, str + checked, equalsIgnoreCase));
                    } else {
                        if (!lowerCase.endsWith(".zip")) {
                            if (!lowerCase.endsWith(".oiv")) {
                                if (!lowerCase.endsWith(".rar")) {
                                    if (lowerCase.endsWith(".7z")) {
                                    }
                                }
                            }
                        }
                        if (!lowerCase.endsWith(".rar") && !lowerCase.endsWith(".7z")) {
                            z = false;
                            Path extract = extract(zipFile, nextElement, ".arc");
                            if (z) {
                                path2 = null;
                            } else {
                                try {
                                    Path path3 = this.work;
                                    StringBuilder append = new StringBuilder().append("nested-");
                                    int i3 = this.seq;
                                    this.seq = i3 + 1;
                                    path2 = path3.resolve(append.append(i3).append(".zip").toString());
                                    try {
                                        try {
                                            NSArchiveImport.nativeZip(extract, path2);
                                            if (Files.size(path2) > LIMIT) {
                                                throw new IOException("Nested archive exceeds 2 GiB");
                                            }
                                        } catch (IOException e) {
                                            e = e;
                                            String message = e.getMessage();
                                            if (message != null && (message.contains("exceeds") || message.contains("Too many") || message.contains("Invalid archive path"))) {
                                                throw e;
                                            }
                                            this.errors.add(substring + ": " + message(e));
                                            Files.deleteIfExists(extract);
                                            if (path2 != null) {
                                                Files.deleteIfExists(path2);
                                            }
                                        }
                                    } catch (Throwable th) {
                                        th = th;
                                        Files.deleteIfExists(extract);
                                        if (path2 != null) {
                                            Files.deleteIfExists(path2);
                                        }
                                        throw th;
                                    }
                                } catch (IOException e2) {
                                    e = e2;
                                    path2 = null;
                                } catch (Throwable th2) {
                                    th = th2;
                                    path2 = null;
                                    Files.deleteIfExists(extract);
                                    if (path2 != null) {
                                    }
                                    throw th;
                                }
                            }
                            scan(!z ? path2 : extract, str + checked + "/", 1 + i);
                            Files.deleteIfExists(extract);
                        }
                        z = true;
                        Path extract2 = extract(zipFile, nextElement, ".arc");
                        if (z) {
                        }
                        scan(!z ? path2 : extract2, str + checked + "/", 1 + i);
                        Files.deleteIfExists(extract2);
                    }
                }
            }
            zipFile.close();
        } finally {
        }
    }

    private String fallback() throws IOException {
        Iterator<Item> it = this.items.iterator();
        while (it.hasNext()) {
            Files.deleteIfExists(it.next().file);
        }
        Files.deleteIfExists(this.work);
        return null;
    }

    private static String message(Exception exc) {
        String message = exc.getMessage();
        if (message == null || message.isEmpty()) {
            message = exc.getClass().getSimpleName();
        }
        return message.length() > 150 ? message.substring(0, 150) : message;
    }

    /* JADX WARN: Removed duplicated region for block: B:41:0x00f6  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0104 A[Catch: Exception -> 0x0149, TRY_LEAVE, TryCatch #0 {Exception -> 0x0149, blocks: (B:33:0x00e2, B:35:0x00e6, B:39:0x00f2, B:42:0x00fa, B:44:0x0104, B:69:0x00f8), top: B:32:0x00e2 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x013d A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:69:0x00f8 A[Catch: Exception -> 0x0149, TryCatch #0 {Exception -> 0x0149, blocks: (B:33:0x00e2, B:35:0x00e6, B:39:0x00f2, B:42:0x00fa, B:44:0x0104, B:69:0x00f8), top: B:32:0x00e2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String install(Path path, Path path2, Path path3, int i, Set<String> set) throws Exception {
        boolean z;
        String prepare;
        NSMultiDlc nSMultiDlc = new NSMultiDlc(Files.createTempDirectory(path2, "multi-", new FileAttribute[0]));
        nSMultiDlc.scan(path, "", 0);
        if (nSMultiDlc.items.isEmpty()) {
            if (nSMultiDlc.incompatible <= 0) {
                return nSMultiDlc.fallback();
            }
            NSHistory.errors(nSMultiDlc.errors);
            throw new IOException("Enhanced folder skipped; no compatible DLC found");
        }
        if (nSMultiDlc.items.size() == 1 && nSMultiDlc.canonical == 1 && valid(nSMultiDlc.items.get(0).parent) && !nSMultiDlc.items.get(0).label.toLowerCase(Locale.ROOT).contains(".zip/") && !nSMultiDlc.items.get(0).label.toLowerCase(Locale.ROOT).contains(".oiv/") && !nSMultiDlc.items.get(0).label.toLowerCase(Locale.ROOT).contains(".rar/") && !nSMultiDlc.items.get(0).label.toLowerCase(Locale.ROOT).contains(".7z/") && nSMultiDlc.errors.isEmpty()) {
            return nSMultiDlc.fallback();
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        HashSet hashSet = new HashSet();
        for (Item item : nSMultiDlc.items) {
            try {
            } catch (Exception e) {
                e = e;
            }
            if (item.named && valid(item.parent)) {
                z = false;
                prepare = NSRpfImport.prepare(item.file, !z ? null : item.parent, z);
                if (valid(prepare)) {
                    throw new IOException("Invalid DLC name");
                }
                String lowerCase = prepare.toLowerCase(Locale.ROOT);
                try {
                } catch (Exception e2) {
                    e = e2;
                    if (message(e).startsWith("Enhanced resource")) {
                        nSMultiDlc.incompatible++;
                    }
                    nSMultiDlc.errors.add(item.label + ": " + message(e));
                }
                if (set.contains(lowerCase)) {
                    throw new IOException("Stock DLC is protected");
                }
                if (!hashSet.add(lowerCase)) {
                    throw new IOException("Duplicate DLC name in archive: " + prepare);
                }
                linkedHashMap.put(prepare, item);
            }
            z = true;
            prepare = NSRpfImport.prepare(item.file, !z ? null : item.parent, z);
            if (valid(prepare)) {
            }
        }
        if (linkedHashMap.isEmpty()) {
            if (nSMultiDlc.canonical == 0 && nSMultiDlc.incompatible == 0) {
                return nSMultiDlc.fallback();
            }
            NSHistory.errors(nSMultiDlc.errors);
            throw new IOException("No valid DLC: " + (nSMultiDlc.errors.isEmpty() ? "unknown error" : nSMultiDlc.errors.get(0)));
        }
        if (i == 0) {
            Iterator it = linkedHashMap.keySet().iterator();
            while (it.hasNext()) {
                if (Files.exists(path3.resolve((String) it.next()).resolve("dlc.rpf"), LinkOption.NOFOLLOW_LINKS)) {
                    throw new IOException("NS_DLC_CONFLICT");
                }
            }
        }
        int i2 = 0;
        int i3 = 0;
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            String str = (String) entry.getKey();
            Path resolve = path3.resolve(str);
            Path resolve2 = resolve.resolve("dlc.rpf");
            try {
            } catch (Exception e3) {
                nSMultiDlc.errors.add(str + ": " + message(e3));
            }
            if (Files.isSymbolicLink(resolve) || Files.isSymbolicLink(resolve2)) {
                throw new IOException("Invalid destination");
            }
            if (!Files.exists(resolve2, LinkOption.NOFOLLOW_LINKS) || i == 1) {
                Files.createDirectories(resolve, new FileAttribute[0]);
                if (Files.isSymbolicLink(resolve)) {
                    throw new IOException("Invalid destination");
                }
                NSRpfRename.replace(((Item) entry.getValue()).file, resolve2, new CopyOption[]{StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING});
                i2++;
                NSHistory.imported(str);
                NSRecentDlc.record(str);
            } else {
                i3++;
                NSHistory.skipped(str);
            }
        }
        String str2 = "Imported " + i2 + ", skipped " + i3 + ", incompatible " + nSMultiDlc.incompatible + ", failed " + (nSMultiDlc.errors.size() - nSMultiDlc.incompatible) + ". Select mods and Apply.";
        if (!nSMultiDlc.errors.isEmpty()) {
            str2 = str2 + " First error: " + nSMultiDlc.errors.get(0);
        }
        NSHistory.errors(nSMultiDlc.errors);
        return str2;
    }
}
