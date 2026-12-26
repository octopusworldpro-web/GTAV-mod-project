package com.thegwchr.fuzzy;

import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.CopyOption;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.nio.file.attribute.FileAttribute;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import me.zhanghai.android.libarchive.Archive;

/* loaded from: classes6.dex */
final class NSZipImport {
    private static void nsCheckConflict(Set set, Path path) {
        Iterator it = set.iterator();
        while (it.hasNext()) {
            if (Files.exists(path.resolve(((Path) it.next()).getFileName()).resolve("dlc.rpf"), new LinkOption[0])) {
                throw new IOException("NS_DLC_CONFLICT");
            }
        }
    }

    NSZipImport() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:156:0x0138, code lost:
    
        throw new java.io.IOException("Invalid ZIP path");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static String install(InputStream inputStream, Path path, int i, Set<String> set) throws IOException {
        Stream<Path> walk;
        Files.createDirectories(path, new FileAttribute[0]);
        Path createTempDirectory = Files.createTempDirectory(path, ".ns-import-", new FileAttribute[0]);
        try {
            LinkedHashSet<Path> linkedHashSet = new LinkedHashSet();
            BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStream);
            bufferedInputStream.mark(8);
            byte[] bArr = new byte[4];
            int i2 = 0;
            while (i2 < 4) {
                int read = bufferedInputStream.read(bArr, i2, 4 - i2);
                if (read <= 0) {
                    break;
                }
                i2 += read;
            }
            bufferedInputStream.reset();
            if (i2 == 4 && bArr[0] == 55 && bArr[1] == 70 && bArr[2] == 80 && bArr[3] == 82) {
                Path resolve = createTempDirectory.resolve("direct.rpf");
                Files.copy(bufferedInputStream, resolve, new CopyOption[0]);
                String prepare = NSRpfImport.prepare(resolve, null, true);
                if (!prepare.matches("[a-zA-Z0-9_.+-]+") || prepare.startsWith(".")) {
                    throw new IOException("Invalid DLC name");
                }
                Path resolve2 = createTempDirectory.resolve(prepare);
                Files.createDirectory(resolve2, new FileAttribute[0]);
                Files.move(resolve, resolve2.resolve("dlc.rpf"), new CopyOption[0]);
                linkedHashSet.add(resolve2);
            } else {
                NSNestedZip nSNestedZip = new NSNestedZip(bufferedInputStream);
                try {
                    byte[] bArr2 = new byte[Archive.FORMAT_CPIO];
                    while (true) {
                        ZipEntry nextEntry = nSNestedZip.getNextEntry();
                        if (nextEntry == null) {
                            nSNestedZip.close();
                            break;
                        }
                        String replace = nextEntry.getName().replace('\\', '/');
                        if (replace.startsWith("/") || replace.contains(":")) {
                            break;
                        }
                        Path normalize = createTempDirectory.resolve(replace).normalize();
                        if (!normalize.startsWith(createTempDirectory) || normalize.equals(createTempDirectory)) {
                            break;
                        }
                        if (!nextEntry.isDirectory() && normalize.getFileName().toString().equalsIgnoreCase("dlc.rpf")) {
                            Path parent = normalize.getParent();
                            if (parent.equals(createTempDirectory)) {
                                throw new IOException("ZIP must contain a named DLC folder");
                            }
                            Files.createDirectories(parent, new FileAttribute[0]);
                            OutputStream newOutputStream = Files.newOutputStream(parent.resolve("dlc.rpf"), StandardOpenOption.CREATE_NEW);
                            while (true) {
                                try {
                                    int read2 = nSNestedZip.read(bArr2);
                                    if (read2 == -1) {
                                        break;
                                    }
                                    newOutputStream.write(bArr2, 0, read2);
                                } finally {
                                }
                            }
                            if (newOutputStream != null) {
                                newOutputStream.close();
                            }
                            linkedHashSet.add(parent);
                        }
                        nSNestedZip.closeEntry();
                    }
                    throw new IOException("Invalid ZIP path");
                } finally {
                }
            }
            if (linkedHashSet.isEmpty()) {
                throw new IOException("No dlc.rpf found in ZIP");
            }
            HashSet hashSet = new HashSet();
            Iterator it = linkedHashSet.iterator();
            while (it.hasNext()) {
                String obj = ((Path) it.next()).getFileName().toString();
                if (!obj.matches("[a-zA-Z0-9_.+-]+") || obj.startsWith(".") || !hashSet.add(obj.toLowerCase(Locale.ROOT))) {
                    throw new IOException("Invalid or duplicate DLC folder: " + obj);
                }
            }
            for (Path path2 : linkedHashSet) {
                if (set.contains(path2.getFileName().toString().toLowerCase(Locale.ROOT))) {
                    throw new IOException("Stock DLC is protected");
                }
                NSRpfImport.prepare(path2.resolve("dlc.rpf"), path2.getFileName().toString(), false);
            }
            if (i == 0) {
                nsCheckConflict(linkedHashSet, path);
            }
            int i3 = 0;
            int i4 = 0;
            for (Path path3 : linkedHashSet) {
                Path resolve3 = path.resolve(path3.getFileName());
                if (!Files.exists(resolve3.resolve("dlc.rpf"), new LinkOption[0]) || i == 1) {
                    Files.createDirectories(resolve3, new FileAttribute[0]);
                    if (Files.isSymbolicLink(resolve3)) {
                        throw new IOException("Invalid destination");
                    }
                    Path resolve4 = path3.resolve("dlc.rpf");
                    Path resolve5 = resolve3.resolve("dlc.rpf");
                    Files.move(resolve4, resolve5, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
                    NSRecentDlc.recordPath(resolve5);
                    i3++;
                } else {
                    i4++;
                }
            }
            String str = "Imported " + i3 + ", skipped " + i4 + ". Select mods and Apply.";
            walk = Files.walk(createTempDirectory, new FileVisitOption[0]);
            try {
                Stream<Path> sorted = walk.sorted(Comparator.reverseOrder());
                Objects.requireNonNull(sorted);
                Iterator it2 = new NSDlcStore$$ExternalSyntheticLambda0(sorted).iterator();
                while (it2.hasNext()) {
                    Files.deleteIfExists((Path) it2.next());
                }
                if (walk != null) {
                    walk.close();
                }
                return str;
            } finally {
            }
        } catch (Throwable th) {
            walk = Files.walk(createTempDirectory, new FileVisitOption[0]);
            try {
                Stream<Path> sorted2 = walk.sorted(Comparator.reverseOrder());
                Objects.requireNonNull(sorted2);
                Iterator it3 = new NSDlcStore$$ExternalSyntheticLambda0(sorted2).iterator();
                while (it3.hasNext()) {
                    Files.deleteIfExists((Path) it3.next());
                }
                if (walk != null) {
                    walk.close();
                }
                throw th;
            } finally {
            }
        }
    }
}
