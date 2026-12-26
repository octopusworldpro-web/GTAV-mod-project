package com.thegwchr.fuzzy;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.net.Uri;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.URL;
import javax.net.ssl.HttpsURLConnection;

/* loaded from: classes.dex */
final class ReleaseCheck {
    static final int APP = 1;
    static final int FILES = 2;
    static final int NONE = 0;
    private static final int TIMEOUT_MS = 6000;

    private ReleaseCheck() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:28:0x0086, code lost:
    
        r5 = new org.json.JSONObject(new java.lang.String(r4.toByteArray(), java.nio.charset.StandardCharsets.UTF_8));
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0096, code lost:
    
        r3.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0099, code lost:
    
        r0.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x00a3, code lost:
    
        if (r5.optInt("schema") == com.thegwchr.fuzzy.ReleaseCheck.APP) goto L32;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x00a5, code lost:
    
        return com.thegwchr.fuzzy.ReleaseCheck.NONE;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x00a6, code lost:
    
        com.thegwchr.fuzzy.DepotState.save(r9, r5);
        r0 = r5.optString("gameApp", "").trim();
        r4 = r5.optJSONObject("apk");
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00c5, code lost:
    
        if (r9.getPackageName().endsWith(".bank") != false) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x00cb, code lost:
    
        if (r0.isEmpty() != false) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00cd, code lost:
    
        if (r4 == null) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00d9, code lost:
    
        if (r0.equals(r4.optString("url")) == false) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00df, code lost:
    
        if (com.thegwchr.fuzzy.AppUpdate.isNewer(r9, r4) == false) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x00e1, code lost:
    
        return com.thegwchr.fuzzy.ReleaseCheck.APP;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x00e6, code lost:
    
        if (com.thegwchr.fuzzy.DepotState.ready(r9) == false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x00e8, code lost:
    
        return com.thegwchr.fuzzy.ReleaseCheck.NONE;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x00e9, code lost:
    
        return com.thegwchr.fuzzy.ReleaseCheck.FILES;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static int check(Context context) {
        if (!online(context)) {
            return DepotState.ready(context) ? NONE : FILES;
        }
        try {
            URL indexUrl = Origins.indexUrl(context);
            if (!"https".equals(indexUrl.getProtocol())) {
                return NONE;
            }
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(Uri.parse(indexUrl.toString()).buildUpon().appendQueryParameter("check", Long.toString(System.currentTimeMillis())).build().toString()).openConnection();
            httpsURLConnection.setConnectTimeout(TIMEOUT_MS);
            httpsURLConnection.setReadTimeout(TIMEOUT_MS);
            httpsURLConnection.setInstanceFollowRedirects(false);
            try {
                InputStream inputStream = httpsURLConnection.getInputStream();
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[8192];
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read == -1) {
                            break;
                        }
                        if (byteArrayOutputStream.size() + read > 2097152) {
                            inputStream.close();
                            return NONE;
                        }
                        byteArrayOutputStream.write(bArr, NONE, read);
                    }
                } finally {
                }
            } finally {
                httpsURLConnection.disconnect();
            }
        } catch (Exception unused) {
            return DepotState.ready(context) ? NONE : FILES;
        }
    }

    static boolean online(Context context) {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager == null) {
                return true;
            }
            NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
            if (networkCapabilities != null) {
                return networkCapabilities.hasCapability(12);
            }
            return false;
        } catch (RuntimeException unused) {
            return true;
        }
    }
}
