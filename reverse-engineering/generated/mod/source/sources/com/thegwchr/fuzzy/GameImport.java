package com.thegwchr.fuzzy;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.system.Os;
import android.util.Log;
import com.thegwchr.fuzzy.DepotDownloader;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.MessageDigest;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.function.Function;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import me.zhanghai.android.libarchive.Archive;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class GameImport {
    private static final String TAG = "GTAVImport";

    private static final class Depot {
        boolean handled;
        final String path;
        boolean rejected;
        final String sha;
        final long size;
        final File target;

        Depot(String str, long j, String str2, File file) {
            this.path = str;
            this.size = j;
            this.sha = str2;
            this.target = file;
        }
    }

    private static final class Doc {
        final long size;
        final Uri uri;

        Doc(Uri uri, long j) {
            this.uri = uri;
            this.size = j;
        }
    }

    interface Progress {
        void file(String str);

        void report(long j, long j2);
    }

    static final class Result {
        int alreadyThere;
        int imported;
        int missing;
        int rejected;

        Result() {
        }
    }

    private GameImport() {
    }

    public static /* synthetic */ List a(String str) {
        return new ArrayList();
    }

    private static void countMissing(Map<String, Depot> map, Result result) {
        for (Depot depot : map.values()) {
            if (!depot.handled) {
                if (depot.rejected) {
                    result.rejected++;
                } else {
                    result.missing++;
                }
            }
        }
    }

    private static Map<String, Depot> depot(JSONArray jSONArray, File file) throws Exception {
        HashMap hashMap = new HashMap();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i);
            String string = jSONObject.getString("path");
            File canonicalFile = new File(file, string).getCanonicalFile();
            if (!canonicalFile.getPath().equals(file.getPath() + "/" + string)) {
                throw new IOException("Invalid asset path");
            }
            hashMap.put(string, new Depot(string, jSONObject.getLong("bytes"), jSONObject.getString("sha256"), canonicalFile));
        }
        return hashMap;
    }

    /* JADX WARN: Code restructure failed: missing block: B:58:0x0122, code lost:
    
        throw new java.io.IOException("Cannot open " + r0.path);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static Result fromFolder(Context context, Uri uri, JSONArray jSONArray, File file, DepotDownloader.Verified verified, Progress progress) throws Exception {
        List list;
        long j;
        ContentResolver contentResolver = context.getContentResolver();
        Map<String, Depot> depot = depot(jSONArray, file);
        Result result = new Result();
        long j2 = total(depot);
        DepotDownloader.Verified verified2 = verified;
        long skipVerified = skipVerified(depot, verified2, result);
        progress.report(skipVerified, j2);
        HashMap hashMap = new HashMap();
        for (Map.Entry<String, Doc> entry : list(contentResolver, uri).entrySet()) {
            Depot match = match(depot, entry.getKey());
            if (match == null || match.handled) {
                j = skipVerified;
            } else {
                if (entry.getValue().size >= 0) {
                    j = skipVerified;
                    if (entry.getValue().size != match.size) {
                    }
                } else {
                    j = skipVerified;
                }
                ((List) hashMap.computeIfAbsent(match.path, new Function() { // from class: com.thegwchr.fuzzy.k
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        return GameImport.a((String) obj);
                    }
                })).add(entry.getValue());
            }
            skipVerified = j;
        }
        Log.i(TAG, "folder: " + hashMap.size() + " depot files found");
        byte[] bArr = new byte[Archive.FORMAT_RAR_V5];
        Iterator<Depot> it = depot.values().iterator();
        long j3 = skipVerified;
        loop1: while (it.hasNext()) {
            Depot next = it.next();
            if (!next.handled && (list = (List) hashMap.get(next.path)) != null) {
                progress.file(next.target.getName());
                Iterator it2 = list.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        break;
                    }
                    InputStream openInputStream = contentResolver.openInputStream(((Doc) it2.next()).uri);
                    if (openInputStream == null) {
                        break loop1;
                    }
                    try {
                        if (install(next, openInputStream, bArr, verified2, result, progress, j3, j2)) {
                            j3 += next.size;
                            openInputStream.close();
                            break;
                        }
                        openInputStream.close();
                        verified2 = verified;
                    } finally {
                    }
                }
                verified2 = verified;
            }
        }
        countMissing(depot, result);
        progress.report(j3, j2);
        log(result);
        return result;
    }

    static Result fromZip(Context context, Uri uri, JSONArray jSONArray, File file, DepotDownloader.Verified verified, Progress progress) throws Exception {
        Depot match;
        ZipInputStream zipInputStream;
        byte[] bArr;
        Map<String, Depot> depot = depot(jSONArray, file);
        Result result = new Result();
        long j = total(depot);
        DepotDownloader.Verified verified2 = verified;
        long skipVerified = skipVerified(depot, verified2, result);
        progress.report(skipVerified, j);
        byte[] bArr2 = new byte[Archive.FORMAT_RAR_V5];
        InputStream openInputStream = context.getContentResolver().openInputStream(uri);
        try {
            if (openInputStream == null) {
                throw new IOException("Cannot open the zip");
            }
            long j2 = skipVerified;
            ZipInputStream zipInputStream2 = new ZipInputStream(new BufferedInputStream(openInputStream, Archive.FORMAT_RAR_V5));
            while (true) {
                ZipEntry nextEntry = zipInputStream2.getNextEntry();
                if (nextEntry == null) {
                    openInputStream.close();
                    countMissing(depot, result);
                    progress.report(j2, j);
                    log(result);
                    return result;
                }
                if (!nextEntry.isDirectory() && (match = match(depot, nextEntry.getName())) != null && !match.handled) {
                    if (nextEntry.getSize() >= 0) {
                        zipInputStream = zipInputStream2;
                        if (nextEntry.getSize() != match.size) {
                            zipInputStream2 = zipInputStream;
                        }
                    } else {
                        zipInputStream = zipInputStream2;
                    }
                    progress.file(match.target.getName());
                    zipInputStream2 = zipInputStream;
                    bArr = bArr2;
                    long j3 = j2;
                    j2 = install(match, zipInputStream2, bArr, verified2, result, progress, j3, j) ? match.size + j3 : j3;
                    verified2 = verified;
                    bArr2 = bArr;
                }
                bArr = bArr2;
                verified2 = verified;
                j2 = j2;
                bArr2 = bArr;
            }
        } catch (Throwable th) {
            if (openInputStream == null) {
                throw th;
            }
            try {
                openInputStream.close();
                throw th;
            } catch (Throwable th2) {
                th.addSuppressed(th2);
                throw th;
            }
        }
    }

    /* JADX WARN: Finally extract failed */
    private static boolean install(Depot depot, InputStream inputStream, byte[] bArr, DepotDownloader.Verified verified, Result result, Progress progress, long j, long j2) throws Exception {
        File parentFile = depot.target.getParentFile();
        if (!parentFile.mkdirs() && !parentFile.isDirectory()) {
            throw new IOException("Cannot create " + parentFile);
        }
        if (parentFile.getUsableSpace() < depot.size) {
            throw new IOException("Not enough free space");
        }
        File file = new File(parentFile, depot.target.getName() + "." + depot.sha + ".fuzzy-import");
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            long j3 = 0;
            while (true) {
                try {
                    int read = inputStream.read(bArr);
                    if (read == -1) {
                        break;
                    }
                    j3 += read;
                    if (j3 > depot.size) {
                        j3 = -1;
                        break;
                    }
                    fileOutputStream.write(bArr, 0, read);
                    messageDigest.update(bArr, 0, read);
                    progress.report(j + j3, j2);
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                        throw th;
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                }
            }
            fileOutputStream.getFD().sync();
            fileOutputStream.close();
            StringBuilder sb = new StringBuilder();
            for (byte b : messageDigest.digest()) {
                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
            }
            if (j3 == depot.size && sb.toString().equals(depot.sha)) {
                Os.rename(file.getPath(), depot.target.getPath());
                verified.remember(depot.path, depot.target, depot.sha);
                depot.handled = true;
                result.imported++;
                if (file.exists() && !file.delete()) {
                    Log.w(TAG, "Cannot remove " + file);
                }
                return true;
            }
            depot.rejected = true;
            Log.w(TAG, depot.path + ": does not match this release");
            if (file.exists() && !file.delete()) {
                Log.w(TAG, "Cannot remove " + file);
            }
            return false;
        } finally {
        }
    }

    private static Map<String, Doc> list(ContentResolver contentResolver, Uri uri) {
        HashMap hashMap = new HashMap();
        HashSet hashSet = new HashSet();
        ArrayDeque arrayDeque = new ArrayDeque();
        arrayDeque.add(new String[]{DocumentsContract.getTreeDocumentId(uri), ""});
        String[] strArr = {"document_id", "_display_name", "mime_type", "_size"};
        while (!arrayDeque.isEmpty()) {
            String[] strArr2 = (String[]) arrayDeque.poll();
            if (hashSet.add(strArr2[0])) {
                ContentResolver contentResolver2 = contentResolver;
                try {
                    Cursor query = contentResolver2.query(DocumentsContract.buildChildDocumentsUriUsingTree(uri, strArr2[0]), strArr, null, null, null);
                    while (query != null) {
                        try {
                            if (!query.moveToNext()) {
                                break;
                            }
                            String string = query.getString(0);
                            String string2 = query.getString(1);
                            String string3 = query.getString(2);
                            String str = strArr2[1] + string2;
                            if ("vnd.android.document/directory".equals(string3)) {
                                arrayDeque.add(new String[]{string, str + "/"});
                            } else {
                                hashMap.put(str, new Doc(DocumentsContract.buildDocumentUriUsingTree(uri, string), query.isNull(3) ? -1L : query.getLong(3)));
                            }
                        } catch (Throwable th) {
                            try {
                                query.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    }
                    if (query != null) {
                        query.close();
                    }
                } catch (Exception e) {
                    Log.w(TAG, "listing " + strArr2[1] + ": " + e);
                }
                contentResolver = contentResolver2;
            }
        }
        return hashMap;
    }

    private static void log(Result result) {
        Log.i(TAG, "imported " + result.imported + ", already there " + result.alreadyThere + ", missing " + result.missing + ", rejected " + result.rejected);
    }

    private static Depot match(Map<String, Depot> map, String str) {
        String replace = str.replace('\\', '/');
        while (replace.startsWith("/")) {
            replace = replace.substring(1);
        }
        int i = 0;
        while (i >= 0 && i < replace.length()) {
            Depot depot = map.get(replace.substring(i));
            if (depot != null) {
                return depot;
            }
            int indexOf = replace.indexOf(47, i);
            i = indexOf < 0 ? -1 : indexOf + 1;
        }
        return null;
    }

    private static long skipVerified(Map<String, Depot> map, DepotDownloader.Verified verified, Result result) {
        long j = 0;
        for (Depot depot : map.values()) {
            DepotDownloader.Verified verified2 = verified;
            if (verified2.known(depot.path, depot.target, depot.size, depot.sha)) {
                depot.handled = true;
                result.alreadyThere++;
                j += depot.size;
            }
            verified = verified2;
        }
        return j;
    }

    private static long total(Map<String, Depot> map) {
        Iterator<Depot> it = map.values().iterator();
        long j = 0;
        while (it.hasNext()) {
            j += it.next().size;
        }
        return j;
    }
}
