package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.File;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
final class LocalGameData {
    private static final String[] ESSENTIAL = {"common.rpf", "androida.rpf", "update/update.rpf", "update/update2.rpf"};

    private LocalGameData() {
    }

    static List<String> missing(File file) {
        ArrayList arrayList = new ArrayList();
        if (!file.isDirectory() || !file.canRead()) {
            arrayList.add(".");
            return arrayList;
        }
        String[] strArr = {"android", "update"};
        for (int i = 0; i < 2; i++) {
            String str = strArr[i];
            File file2 = new File(file, str);
            if (!file2.isDirectory() || !file2.canRead()) {
                arrayList.add(str + "/");
            }
        }
        for (String str2 : ESSENTIAL) {
            if (!str2.startsWith("update/") || !arrayList.contains("update/")) {
                File file3 = new File(file, str2);
                if (!file3.isFile() || !file3.canRead()) {
                    arrayList.add(str2);
                }
            }
        }
        return arrayList;
    }

    static boolean pathTooLong(File file) {
        return file.getAbsolutePath().getBytes(StandardCharsets.UTF_8).length > 126;
    }

    static boolean ready(Context context) {
        if (!GameFolders.accessible(context)) {
            return false;
        }
        File game = GameFolders.game(context);
        return !pathTooLong(game) && missing(game).isEmpty();
    }
}
