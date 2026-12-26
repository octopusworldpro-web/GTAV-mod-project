package com.thegwchr.fuzzy;

import android.content.Context;
import android.os.Environment;
import java.io.File;

/* loaded from: classes.dex */
final class GameFolders {
    private GameFolders() {
    }

    static boolean accessible(Context context) {
        return !custom(context) || Environment.isExternalStorageManager();
    }

    static void create(Context context) {
        game(context);
        user(context);
    }

    static boolean custom(Context context) {
        return !context.getSharedPreferences("game-location", 0).getString("path", "").isEmpty();
    }

    private static File folder(Context context, String str) {
        File externalFilesDir = context.getExternalFilesDir(str);
        if (externalFilesDir != null) {
            return externalFilesDir;
        }
        throw new IllegalStateException("shared storage is not available for " + str);
    }

    static File game(Context context) {
        String string = context.getSharedPreferences("game-location", 0).getString("path", "");
        return string.isEmpty() ? folder(context, "game") : new File(string);
    }

    static void use(Context context, String str) {
        context.getSharedPreferences("game-location", 0).edit().putString("path", str).commit();
    }

    static File user(Context context) {
        return folder(context, "userdata");
    }
}
