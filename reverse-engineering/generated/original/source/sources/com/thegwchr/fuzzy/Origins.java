package com.thegwchr.fuzzy;

import android.content.Context;
import android.net.Uri;
import android.os.SystemClock;
import android.util.Log;
import com.thegwchr.fuzzy.Origins;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HttpsURLConnection;

/* loaded from: classes.dex */
final class Origins {
    static final int DOWN = 3;
    private static final long KEEP_MS = 600000;
    static final int NO_FILES = 2;
    static final int OK = 0;
    static final int OLDER = 1;
    private static final int SAMPLE_BYTES = 2097152;
    private static final long SAMPLE_MS = 4000;
    private static final String TAG = "GTAVOrigins";
    private static final int TIMEOUT_MS = 6000;
    private static URL chosen;
    private static long chosenAt;
    private static boolean pinned;

    static final class Mirror {
        double bytesPerSecond;
        final URL url;
        int state = Origins.DOWN;
        int pingMs = -1;
        double release = -1.0d;

        Mirror(URL url) {
            this.url = url;
        }

        String host() {
            return this.url.getHost();
        }

        boolean usable() {
            int i = this.state;
            return i == 0 || i == Origins.NO_FILES;
        }
    }

    private Origins() {
    }

    private static void add(List<URL> list, String str) {
        String trim = str.trim();
        int indexOf = trim.indexOf(35);
        if (indexOf >= 0) {
            trim = trim.substring(OK, indexOf).trim();
        }
        if (trim.isEmpty()) {
            return;
        }
        try {
            URL url = new URL(trim);
            if ("https".equals(url.getProtocol())) {
                Iterator<URL> it = list.iterator();
                while (it.hasNext()) {
                    if (it.next().toString().equals(url.toString())) {
                        return;
                    }
                }
                list.add(url);
            }
        } catch (IOException unused) {
            Log.w(TAG, "origins.conf: not a URL: " + trim);
        }
    }

    static Mirror best(List<Mirror> list) {
        Mirror mirror = null;
        for (Mirror mirror2 : list) {
            int i = mirror2.state;
            if ((i == 0 && (mirror == null || mirror.state != 0 || mirror2.bytesPerSecond > mirror.bytesPerSecond)) || (i == NO_FILES && (mirror == null || (mirror.state == NO_FILES && mirror2.pingMs < mirror.pingMs)))) {
                mirror = mirror2;
            }
        }
        return mirror;
    }

    static List<URL> candidates(Context context) {
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = lines(context, "origins.conf").iterator();
        while (it.hasNext()) {
            add(arrayList, it.next());
        }
        List<String> lines = lines(context, "preload-url");
        if (!lines.isEmpty()) {
            add(arrayList, lines.get(OK));
        }
        return arrayList;
    }

    static synchronized void choose(URL url) {
        synchronized (Origins.class) {
            chosen = url;
            chosenAt = SystemClock.elapsedRealtime();
            pinned = true;
            Log.i(TAG, "release origin chosen: " + url.getHost());
        }
    }

    static String describe(Mirror mirror) {
        int i = mirror.state;
        if (i == 0) {
            return mirror.pingMs + " ms, " + String.format(Locale.ROOT, "%.1f MB/s", Double.valueOf(mirror.bytesPerSecond / 1048576.0d));
        }
        if (i == OLDER) {
            return "an older release";
        }
        if (i != NO_FILES) {
            return "unavailable";
        }
        return mirror.pingMs + " ms, index only";
    }

    static synchronized URL indexUrl(Context context) throws IOException {
        synchronized (Origins.class) {
            long elapsedRealtime = SystemClock.elapsedRealtime();
            URL url = chosen;
            if (url != null && (pinned || elapsedRealtime - chosenAt < KEEP_MS)) {
                return url;
            }
            List<URL> candidates = candidates(context);
            if (candidates.isEmpty()) {
                throw new IOException("No release origin configured");
            }
            Mirror best = candidates.size() == OLDER ? null : best(probe(candidates));
            chosen = best != null ? best.url : candidates.get(candidates.size() - OLDER);
            chosenAt = elapsedRealtime;
            Log.i(TAG, "release origin: " + chosen.getHost() + " (" + candidates.size() + " candidates)");
            return chosen;
        }
    }

    private static List<String> lines(Context context, String str) {
        ArrayList arrayList = new ArrayList();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(context.getAssets().open(str), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        bufferedReader.close();
                        return arrayList;
                    }
                    arrayList.add(readLine);
                } finally {
                }
            }
        } catch (IOException unused) {
            return arrayList;
        }
    }

    static List<Mirror> probe(List<URL> list) {
        Mirror mirror;
        ExecutorService newFixedThreadPool = Executors.newFixedThreadPool(Math.max(OLDER, list.size()));
        ArrayList arrayList = new ArrayList();
        for (final URL url : list) {
            arrayList.add(newFixedThreadPool.submit(new Callable() { // from class: com.thegwchr.fuzzy.x
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    Origins.Mirror test;
                    test = Origins.test(url);
                    return test;
                }
            }));
        }
        ArrayList arrayList2 = new ArrayList();
        int i = OK;
        double d = -1.0d;
        for (int i2 = OK; i2 < list.size(); i2 += OLDER) {
            try {
                mirror = (Mirror) ((Future) arrayList.get(i2)).get(18000L, TimeUnit.MILLISECONDS);
            } catch (Exception unused) {
                mirror = new Mirror(list.get(i2));
            }
            if (mirror.usable()) {
                d = Math.max(d, mirror.release);
            }
            arrayList2.add(mirror);
        }
        newFixedThreadPool.shutdownNow();
        int size = arrayList2.size();
        while (i < size) {
            Object obj = arrayList2.get(i);
            i += OLDER;
            Mirror mirror2 = (Mirror) obj;
            if (mirror2.usable() && mirror2.release < d) {
                mirror2.state = OLDER;
            }
            Log.i(TAG, mirror2.host() + ": " + describe(mirror2));
        }
        return arrayList2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:101:0x01b1, code lost:
    
        throw r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:103:0x00c8, code lost:
    
        r2 = r2.optInt("versionCode");
     */
    /* JADX WARN: Code restructure failed: missing block: B:104:0x00bf, code lost:
    
        r5 = 1.0E9d;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0083, code lost:
    
        r7 = new org.json.JSONObject(new java.lang.String(r6.toByteArray(), java.nio.charset.StandardCharsets.UTF_8));
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x0093, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0096, code lost:
    
        r2.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x00a0, code lost:
    
        if (r7.optInt("schema") == com.thegwchr.fuzzy.Origins.OLDER) goto L28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x00a4, code lost:
    
        r2 = r7.optJSONObject("apk");
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00ba, code lost:
    
        if (r7.optString("gameApp", "").trim().isEmpty() == false) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x00bc, code lost:
    
        r5 = 0.0d;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x00c4, code lost:
    
        if (r2 != null) goto L34;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x00c6, code lost:
    
        r2 = com.thegwchr.fuzzy.Origins.OK;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00ce, code lost:
    
        r1.release = r5 + r2;
        r1.state = com.thegwchr.fuzzy.Origins.NO_FILES;
        r2 = r7.optJSONArray("files");
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00db, code lost:
    
        r5 = null;
        r6 = com.thegwchr.fuzzy.Origins.OK;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00df, code lost:
    
        if (r2 == null) goto L116;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00e5, code lost:
    
        if (r6 >= r2.length()) goto L115;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00e7, code lost:
    
        r9 = r2.optJSONObject(r6);
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00eb, code lost:
    
        if (r9 == null) goto L118;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00f1, code lost:
    
        if (r9.has("url") == false) goto L119;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x00f3, code lost:
    
        if (r5 == null) goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x00ff, code lost:
    
        if (r9.optLong("bytes") <= r5.optLong("bytes")) goto L120;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x0102, code lost:
    
        r6 = r6 + com.thegwchr.fuzzy.Origins.OLDER;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x0101, code lost:
    
        r5 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x0105, code lost:
    
        if (r5 != null) goto L52;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x0109, code lost:
    
        r0 = new java.net.URL(r15, r5.getString("url"));
     */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x011e, code lost:
    
        if (r0.getAuthority().equals(r15.getAuthority()) != false) goto L55;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x0122, code lost:
    
        r15 = (javax.net.ssl.HttpsURLConnection) r0.openConnection();
        r15.setConnectTimeout(com.thegwchr.fuzzy.Origins.TIMEOUT_MS);
        r15.setReadTimeout(com.thegwchr.fuzzy.Origins.TIMEOUT_MS);
        r15.setInstanceFollowRedirects(false);
        r15.setRequestProperty("Accept-Encoding", "identity");
        r15.setRequestProperty("Range", "bytes=0-2097151");
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x013f, code lost:
    
        r0 = r15.getResponseCode();
     */
    /* JADX WARN: Code restructure failed: missing block: B:63:0x0145, code lost:
    
        if (r0 == 206) goto L62;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x0147, code lost:
    
        if (r0 == 200) goto L62;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x014c, code lost:
    
        return r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x014d, code lost:
    
        r2 = android.os.SystemClock.elapsedRealtime();
        r0 = r15.getInputStream();
     */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x0157, code lost:
    
        r5 = new byte[65536];
        r6 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:72:0x0160, code lost:
    
        if (r6 >= 2097152) goto L121;
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x0162, code lost:
    
        r8 = r0.read(r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x0166, code lost:
    
        if (r8 == (-1)) goto L123;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x0168, code lost:
    
        r6 = r6 + r8;
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x0173, code lost:
    
        if ((android.os.SystemClock.elapsedRealtime() - r2) <= com.thegwchr.fuzzy.Origins.SAMPLE_MS) goto L124;
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x0178, code lost:
    
        if (r0 == null) goto L79;
     */
    /* JADX WARN: Code restructure failed: missing block: B:80:0x017a, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:81:0x0180, code lost:
    
        r2 = java.lang.Math.max(1L, android.os.SystemClock.elapsedRealtime() - r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x018b, code lost:
    
        r15.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:83:0x0193, code lost:
    
        if (r6 < 65536) goto L100;
     */
    /* JADX WARN: Code restructure failed: missing block: B:84:0x0195, code lost:
    
        r1.bytesPerSecond = (r6 * 1000.0d) / r2;
        r1.state = com.thegwchr.fuzzy.Origins.OK;
     */
    /* JADX WARN: Code restructure failed: missing block: B:85:0x01a2, code lost:
    
        return r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:90:0x0176, code lost:
    
        r2 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:92:0x01ad, code lost:
    
        throw r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:98:0x017e, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Finally extract failed */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static Mirror test(URL url) {
        HttpsURLConnection httpsURLConnection;
        long elapsedRealtime;
        Mirror mirror = new Mirror(url);
        try {
            httpsURLConnection = (HttpsURLConnection) new URL(Uri.parse(url.toString()).buildUpon().appendQueryParameter("check", Long.toString(System.currentTimeMillis())).build().toString()).openConnection();
            httpsURLConnection.setConnectTimeout(TIMEOUT_MS);
            httpsURLConnection.setReadTimeout(TIMEOUT_MS);
            httpsURLConnection.setInstanceFollowRedirects(false);
            elapsedRealtime = SystemClock.elapsedRealtime();
            try {
            } finally {
                httpsURLConnection.disconnect();
            }
        } catch (Exception unused) {
        }
        if (httpsURLConnection.getResponseCode() == 200) {
            mirror.pingMs = (int) (SystemClock.elapsedRealtime() - elapsedRealtime);
            InputStream inputStream = httpsURLConnection.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read == -1) {
                        break;
                    }
                    if (byteArrayOutputStream.size() + read > SAMPLE_BYTES) {
                        inputStream.close();
                        break;
                    }
                    byteArrayOutputStream.write(bArr, OK, read);
                }
                return mirror;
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
        return mirror;
    }
}
