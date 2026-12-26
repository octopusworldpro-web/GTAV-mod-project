package com.thegwchr.fuzzy;

import android.content.Context;
import com.thegwchr.fuzzy.mods.Rpf7;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.CopyOption;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes6.dex */
final class NSModelLists {
    private static void backupLegacy(Path path) {
        LinkOption[] linkOptionArr = new LinkOption[0];
        if (Files.isRegularFile(path, linkOptionArr)) {
            Path resolveSibling = path.resolveSibling(path.getFileName().toString().concat(".pre-r9.bak"));
            if (Files.exists(resolveSibling, linkOptionArr)) {
                return;
            }
            Files.copy(path, resolveSibling, new CopyOption[0]);
        }
    }

    private static String prettyName(String str) {
        String trim = str.replaceAll("_+", " ").trim();
        if (trim.isEmpty()) {
            return str;
        }
        StringBuilder sb = new StringBuilder();
        boolean z = true;
        int length = trim.length();
        for (int i = 0; i < length; i++) {
            char charAt = trim.charAt(i);
            if (z) {
                charAt = Character.toUpperCase(charAt);
            }
            sb.append(charAt);
            z = Character.isWhitespace(charAt);
        }
        return sb.toString();
    }

    NSModelLists() {
    }

    static Path path(Context context, boolean z) {
        return context.getExternalFilesDir("game").toPath().resolve(z ? "custom_skins.txt" : "custom_vehicles.txt");
    }

    static String read(Context context, boolean z) throws IOException {
        Path path = path(context, z);
        return Files.exists(path, new LinkOption[0]) ? new String(Files.readAllBytes(path), StandardCharsets.UTF_8) : z ? "" : context.getSharedPreferences("bhai_trainer", 0).getString("custom_vehicles_list", "");
    }

    static void save(Context context, boolean z, String str) throws IOException {
        Path path = path(context, z);
        Files.createDirectories(path.getParent(), new FileAttribute[0]);
        backupLegacy(path);
        Path createTempFile = Files.createTempFile(path.getParent(), ".ns-list-", ".tmp", new FileAttribute[0]);
        try {
            Files.write(createTempFile, str.getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
            Files.move(createTempFile, path, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
            NSFileAccess.path(path);
        } finally {
            Files.deleteIfExists(createTempFile);
        }
    }

    static String merge(String str, String str2) {
        HashSet hashSet = new HashSet();
        for (String str3 : str.split("\\R")) {
            String code = code(str3);
            if (code != null) {
                hashSet.add(code.toLowerCase(Locale.ROOT));
            }
        }
        StringBuilder sb = new StringBuilder(str);
        for (String str4 : str2.split("\\R")) {
            String code2 = code(str4);
            if (code2 != null && hashSet.add(code2.toLowerCase(Locale.ROOT))) {
                if (sb.length() > 0 && sb.charAt(sb.length() - 1) != '\n') {
                    sb.append('\n');
                }
                sb.append((str4.trim().contains(":") || str4.contains("\t")) ? str4.trim() : code2 + ":" + code2).append('\n');
            }
        }
        return sb.toString();
    }

    private static String code(String str) {
        String trim = str.trim();
        if (trim.isEmpty() || trim.startsWith("#")) {
            return null;
        }
        int indexOf = trim.indexOf(58);
        if (indexOf < 0) {
            indexOf = trim.indexOf(9);
        }
        String trim2 = trim.substring(indexOf + 1).trim();
        if (trim2.matches("[A-Za-z0-9_]+")) {
            return trim2;
        }
        return null;
    }

    static String detect(Context context, boolean z) throws Exception {
        NSDlcStore openStore = NSLauncherModManager.openStore(context);
        openStore.scan();
        Path resolve = GameFolders.game(context).toPath().resolve("mods/update/android/dlcpacks");
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (Map.Entry<String, String> entry : openStore.choices().entrySet()) {
            String key = entry.getKey();
            if (openStore.isEnabled(key) && openStore.isInstalled(key)) {
                try {
                    Rpf7 rpf7 = new Rpf7(resolve.resolve(entry.getValue()).resolve("dlc.rpf").toFile(), false);
                    try {
                        walk(rpf7, rpf7.root(), z, linkedHashSet, 0);
                        rpf7.close();
                    } catch (Throwable th) {
                        try {
                            rpf7.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (Exception e) {
                }
            }
        }
        StringBuilder sb = new StringBuilder();
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            sb.append(prettyName(str)).append(':').append(str).append('\n');
        }
        return sb.toString();
    }

    private static void walk(Rpf7 rpf7, Rpf7.Entry entry, boolean z, Set<String> set, int i) throws IOException {
        if (i > 12) {
            return;
        }
        if (entry.dir) {
            Iterator<Rpf7.Entry> it = entry.children.iterator();
            while (it.hasNext()) {
                walk(rpf7, it.next(), z, set, i + 1);
            }
            return;
        }
        String lowerCase = entry.name.toLowerCase(Locale.ROOT);
        if (lowerCase.equals(z ? "peds.meta" : "vehicles.meta") && entry.uncompressed <= 8388608 && entry.sizeField <= 8388608) {
            Matcher matcher = Pattern.compile(z ? "(?i)<Name>\\s*([A-Za-z0-9_]+)\\s*</Name>" : "(?i)<modelName>\\s*([A-Za-z0-9_]+)\\s*</modelName>").matcher(new String(rpf7.read(entry), StandardCharsets.UTF_8));
            while (matcher.find()) {
                set.add(matcher.group(1));
            }
        } else if (lowerCase.endsWith(".rpf")) {
            try {
                Rpf7 nested = rpf7.nested(entry);
                try {
                    walk(nested, nested.root(), z, set, i + 1);
                    if (nested != null) {
                        nested.close();
                    }
                } finally {
                }
            } catch (IOException e) {
            }
        }
    }
}
