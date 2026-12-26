package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.InputStream;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class AppUpdate {
    private AppUpdate() {
    }

    static long buildStamp(Context context) {
        try {
            InputStream open = context.getAssets().open("build-stamp");
            try {
                byte[] bArr = new byte[32];
                int read = open.read(bArr);
                long parseLong = read > 0 ? Long.parseLong(new String(bArr, 0, read, "UTF-8").trim()) : 0L;
                open.close();
                return parseLong;
            } finally {
            }
        } catch (Exception unused) {
            return 0L;
        }
    }

    static boolean installable(Context context, long j) {
        return j >= context.getPackageManager().getPackageInfo(context.getPackageName(), 0).getLongVersionCode();
    }

    static boolean isNewer(Context context, JSONObject jSONObject) {
        if (jSONObject != null && !context.getPackageName().endsWith(".bank")) {
            try {
                long longVersionCode = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).getLongVersionCode();
                long optLong = jSONObject.optLong("versionCode", -1L);
                if (optLong > longVersionCode) {
                    return true;
                }
                if (optLong < longVersionCode) {
                    return false;
                }
                if (jSONObject.optLong("build", 0L) > buildStamp(context)) {
                    return true;
                }
            } catch (Exception unused) {
            }
        }
        return false;
    }
}
