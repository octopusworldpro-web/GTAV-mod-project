package com.thegwchr.fuzzy;

import com.thegwchr.fuzzy.mods.Rpf7;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.CopyOption;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;
import java.util.HashMap;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes6.dex */
final class NSRpfImport {
    NSRpfImport() {
    }

    static String prepare(Path path, String str, boolean z) throws IOException {
        NSCompatibility.check(path);
        HashMap hashMap = new HashMap();
        Rpf7 rpf7 = new Rpf7(path.toFile(), false);
        try {
            Rpf7.Entry child = rpf7.child(rpf7.root(), "setup2.xml");
            Rpf7.Entry child2 = rpf7.child(rpf7.root(), "content.xml");
            if (child == null || child2 == null || child.dir || child2.dir) {
                throw new IOException("Missing setup2.xml or content.xml");
            }
            String str2 = new String(rpf7.read(child), StandardCharsets.UTF_8);
            String str3 = new String(rpf7.read(child2), StandardCharsets.UTF_8);
            Matcher matcher = Pattern.compile("(?i)<nameHash>\\s*([a-z0-9_.+-]+)\\s*</nameHash>").matcher(str2);
            if (z && matcher.find()) {
                str = matcher.group(1);
            }
            if (z && (str == null || str.equalsIgnoreCase("dlc"))) {
                throw new IOException("Cannot identify DLC name");
            }
            if (!str2.contains("<") || !str3.contains("<")) {
                throw new IOException("Invalid DLC metadata");
            }
            Rpf7.Entry child3 = rpf7.child(rpf7.root(), "x64");
            if (child3 != null && child3.dir && rpf7.child(rpf7.root(), "android") == null && str3.toLowerCase(Locale.ROOT).contains("%platform%")) {
                hashMap.put(child3.path, "android");
            }
            if (!hashMap.isEmpty() && !NSRpfRename.rename(path)) {
                Path createTempFile = Files.createTempFile(path.getParent(), "adapt-", ".rpf", new FileAttribute[0]);
                try {
                    rpf7.rebuild(createTempFile.toFile(), hashMap);
                    Rpf7 rpf72 = new Rpf7(createTempFile.toFile(), false);
                    try {
                        if (rpf72.child(rpf72.root(), "android") == null || rpf72.child(rpf72.root(), "content.xml") == null) {
                            throw new IOException("Adaptation verification failed");
                        }
                        rpf72.close();
                        NSRpfRename.replace(createTempFile, path, new CopyOption[]{StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE});
                    } finally {
                    }
                } finally {
                    Files.deleteIfExists(createTempFile);
                }
            }
            rpf7.close();
            return str;
        } catch (Throwable th) {
            try {
                rpf7.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }
}
