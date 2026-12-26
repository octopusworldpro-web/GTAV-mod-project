package com.openiv.gtavloader;

import com.thegwchr.fuzzy.NSFileAccess;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

/* loaded from: classes3.dex */
final class SkinListStore {
    private static final Pattern MODEL = Pattern.compile("[a-z0-9_]+");
    private final Path file;

    SkinListStore(Path path) {
        this.file = path;
    }

    List<String> read() throws IOException {
        try {
            List<String> readAllLines = Files.readAllLines(this.file, StandardCharsets.UTF_8);
            if (!readAllLines.isEmpty() && readAllLines.get(0).startsWith("\ufeff")) {
                readAllLines.set(0, readAllLines.get(0).substring(1));
            }
            return readAllLines;
        } catch (NoSuchFileException unused) {
            return Collections.emptyList();
        }
    }

    boolean save(List<String> list, List<String> list2) throws IOException {
        Path parent = this.file.getParent();
        Files.createDirectories(parent, new FileAttribute[0]);
        Path createTempFile = Files.createTempFile(parent, "custom_skins-", ".tmp", new FileAttribute[0]);
        try {
            Files.write(createTempFile, list2, StandardCharsets.UTF_8, new OpenOption[0]);
            if (!read().equals(list)) {
                return false;
            }
            Path path = this.file;
            Files.move(createTempFile, path, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
            NSFileAccess.path(path);
            return true;
        } finally {
            Files.deleteIfExists(createTempFile);
        }
    }

    static String normalizeModel(String str) {
        return str.trim().toLowerCase(Locale.ROOT);
    }

    static boolean isModel(String str) {
        return MODEL.matcher(str).matches();
    }

    static Entry parse(String str) {
        String trim = str.trim();
        if (trim.isEmpty() || trim.startsWith("#")) {
            return null;
        }
        int indexOf = trim.indexOf(58);
        if (indexOf < 0) {
            indexOf = trim.indexOf(9);
        }
        String normalizeModel = normalizeModel(trim.substring(indexOf + 1));
        if (!isModel(normalizeModel)) {
            return null;
        }
        String trim2 = indexOf < 0 ? "" : trim.substring(0, indexOf).trim();
        if (trim2.isEmpty()) {
            trim2 = normalizeModel;
        }
        return new Entry(trim2, normalizeModel);
    }

    static final class Entry {
        final String model;
        final String name;

        Entry(String str, String str2) {
            this.name = str;
            this.model = str2;
        }
    }
}
