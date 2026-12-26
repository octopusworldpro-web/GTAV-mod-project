package com.thegwchr.fuzzy;

import android.content.Context;
import android.util.AtomicFile;
import com.thegwchr.fuzzy.DepotDownloader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.HashSet;
import me.zhanghai.android.libarchive.ArchiveEntry;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class DepotState {
    private static final String CACHE = "depot-index.json";
    private static final int LIMIT = 2097152;

    private DepotState() {
    }

    static boolean ready(Context context) {
        try {
            AtomicFile atomicFile = new AtomicFile(new File(context.getFilesDir(), CACHE));
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            FileInputStream openRead = atomicFile.openRead();
            try {
                byte[] bArr = new byte[ArchiveEntry.AE_IFCHR];
                while (true) {
                    int read = openRead.read(bArr);
                    if (read == -1) {
                        openRead.close();
                        JSONObject jSONObject = new JSONObject(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                        validate(context, jSONObject);
                        JSONArray jSONArray = jSONObject.getJSONArray("files");
                        File canonicalFile = GameFolders.game(context).getCanonicalFile();
                        DepotDownloader.Verified verified = new DepotDownloader.Verified(context);
                        for (int i = 0; i < jSONArray.length(); i++) {
                            JSONObject jSONObject2 = jSONArray.getJSONObject(i);
                            String string = jSONObject2.getString("path");
                            if (!verified.known(string, new File(canonicalFile, string), jSONObject2.getLong("bytes"), jSONObject2.getString("sha256"))) {
                                return false;
                            }
                        }
                        return true;
                    }
                    if (byteArrayOutputStream.size() + read > LIMIT) {
                        openRead.close();
                        return false;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
            } finally {
            }
        } catch (Exception unused) {
            return false;
        }
    }

    static void save(Context context, JSONObject jSONObject) throws Exception {
        validate(context, jSONObject);
        byte[] bytes = jSONObject.toString().getBytes(StandardCharsets.UTF_8);
        if (bytes.length > LIMIT) {
            throw new IOException("Index too large");
        }
        AtomicFile atomicFile = new AtomicFile(new File(context.getFilesDir(), CACHE));
        FileOutputStream startWrite = atomicFile.startWrite();
        try {
            startWrite.write(bytes);
            atomicFile.finishWrite(startWrite);
        } catch (Exception e) {
            atomicFile.failWrite(startWrite);
            throw e;
        }
    }

    static void validate(Context context, JSONObject jSONObject) throws Exception {
        if (jSONObject.getInt("schema") != 1) {
            throw new IOException("Unsupported release index");
        }
        JSONArray jSONArray = jSONObject.getJSONArray("files");
        if (jSONArray.length() == 0) {
            throw new IOException("Empty depot");
        }
        File canonicalFile = GameFolders.game(context).getCanonicalFile();
        HashSet hashSet = new HashSet();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObject2 = jSONArray.getJSONObject(i);
            String string = jSONObject2.getString("path");
            File canonicalFile2 = new File(canonicalFile, string).getCanonicalFile();
            if (!canonicalFile2.getPath().equals(canonicalFile.getPath() + "/" + string) || string.contains("\\") || string.endsWith(".fuzzy-part") || !hashSet.add(canonicalFile2)) {
                throw new IOException("Invalid or duplicate asset path");
            }
            if (jSONObject2.getLong("bytes") < 0 || !jSONObject2.getString("sha256").matches("[0-9a-f]{64}")) {
                throw new IOException("Invalid asset size or SHA-256");
            }
        }
    }
}
