package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.pm.Signature;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/* loaded from: classes.dex */
final class a {
    private static final String e = b.e();
    private static final Set<String> f = new HashSet(Arrays.asList("libgtav.so", "libfzvulkan.so", "libhook_impl.so", "libmain_hook.so", "libfile_redirect_hook.so", "libgsl_alloc_hook.so"));
    final boolean a;
    final String b;
    final String c;
    final boolean d;

    private a(boolean z, String str, String str2, boolean z2) {
        this.a = z;
        this.b = str;
        this.c = str2;
        this.d = z2;
    }

    /* JADX WARN: Finally extract failed */
    static a a(Context context) {
        try {
            Signature[] apkContentsSigners = context.getPackageManager().getPackageInfo(context.getPackageName(), 134217728).signingInfo.getApkContentsSigners();
            if (apkContentsSigners != null) {
                boolean z = true;
                if (apkContentsSigners.length == 1) {
                    byte[] digest = MessageDigest.getInstance("SHA-256").digest(apkContentsSigners[0].toByteArray());
                    StringBuilder sb = new StringBuilder();
                    for (byte b : digest) {
                        sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
                    }
                    String sb2 = sb.toString();
                    HashSet hashSet = new HashSet();
                    String[] strArr = context.getApplicationInfo().splitSourceDirs;
                    ArrayList arrayList = new ArrayList();
                    arrayList.add(context.getApplicationInfo().sourceDir);
                    if (strArr != null) {
                        arrayList.addAll(Arrays.asList(strArr));
                    }
                    int size = arrayList.size();
                    int i = 0;
                    while (i < size) {
                        Object obj = arrayList.get(i);
                        i++;
                        ZipFile zipFile = new ZipFile((String) obj);
                        try {
                            Enumeration<? extends ZipEntry> entries = zipFile.entries();
                            while (entries.hasMoreElements()) {
                                String name = entries.nextElement().getName();
                                if (name.startsWith("lib/") && name.endsWith(".so")) {
                                    String[] split = name.split("/");
                                    if (split.length != 3 || !split[1].equals("arm64-v8a")) {
                                        throw new Exception("Unexpected native library: " + name);
                                    }
                                    hashSet.add(split[2]);
                                }
                            }
                            zipFile.close();
                        } catch (Throwable th) {
                            try {
                                zipFile.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    }
                    boolean equals = hashSet.equals(f);
                    if (!e.equals(sb2) || !equals) {
                        z = false;
                    }
                    return new a(z, z ? "" : "The APK signing certificate or packaged native libraries do not match an official build.", sb2, equals);
                }
            }
            throw new Exception("Signing certificate unavailable or multiple signers");
        } catch (Exception e2) {
            return new a(false, "Could not verify the installed APK: " + e2.getClass().getSimpleName(), null, false);
        }
    }

    static String b(Context context) {
        a a = a(context);
        return b.d(a.c, a.d);
    }

    static String c(Context context) {
        return b(context);
    }
}
