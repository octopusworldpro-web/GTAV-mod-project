package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Log;
import android.util.SparseArray;
import com.thegwchr.fuzzy.GwscClient;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStream;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import me.zhanghai.android.libarchive.ArchiveEntry;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class Achievements {
    private static SparseArray<Definition> table;

    static final class Definition {
        final String description;
        final boolean hidden;
        final int id;
        final String name;
        final String title;

        Definition(int i, String str, boolean z, String str2, String str3) {
            this.id = i;
            this.name = str;
            this.hidden = z;
            this.title = str2;
            this.description = str3;
        }
    }

    private static final class Record {
        long lastAccount;
        final List<long[]> unlocks;

        private Record() {
            this.unlocks = new ArrayList();
        }

        SparseArray<Unlock> of(long j) {
            SparseArray<Unlock> sparseArray = new SparseArray<>();
            for (long[] jArr : this.unlocks) {
                long j2 = jArr[2];
                if (j2 == 0 || j2 == j) {
                    Unlock unlock = sparseArray.get((int) jArr[0]);
                    if (unlock == null || jArr[1] < unlock.at) {
                        long j3 = jArr[0];
                        sparseArray.put((int) j3, new Unlock((int) j3, jArr[1], jArr[3] != 0));
                    }
                }
            }
            return sparseArray;
        }

        boolean unclaimed() {
            Iterator<long[]> it = this.unlocks.iterator();
            while (it.hasNext()) {
                if (it.next()[2] == 0) {
                    return true;
                }
            }
            return false;
        }
    }

    interface Synced {
        void done(SparseArray<Unlock> sparseArray, boolean z);
    }

    static final class Unlock {
        final long at;
        final int id;
        final boolean offline;

        Unlock(int i, long j, boolean z) {
            this.id = i;
            this.at = j;
            this.offline = z;
        }
    }

    private Achievements() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void append(Context context, String str) {
        File recordFile = recordFile(context);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(recordFile, true);
            try {
                fileOutputStream.write(str.getBytes("UTF-8"));
                fileOutputStream.close();
            } finally {
            }
        } catch (IOException e) {
            Log.w("GTAV", "achievements: cannot write " + recordFile + " (" + e + ")");
        }
    }

    static synchronized int count(Context context) {
        int size;
        synchronized (Achievements.class) {
            try {
                if (table == null) {
                    table = load(context);
                }
                size = table.size();
            } catch (Throwable th) {
                throw th;
            }
        }
        return size;
    }

    static synchronized Definition get(Context context, int i) {
        Definition definition;
        synchronized (Achievements.class) {
            try {
                if (table == null) {
                    table = load(context);
                }
                definition = table.get(i);
            } catch (Throwable th) {
                throw th;
            }
        }
        return definition;
    }

    static Bitmap icon(Context context, Definition definition, boolean z) {
        if (definition == null) {
            return null;
        }
        try {
            AssetManager assets = context.getAssets();
            StringBuilder sb = new StringBuilder();
            sb.append("achievements/images/");
            sb.append(definition.name);
            sb.append(z ? "_gray" : "");
            sb.append(".jpg");
            InputStream open = assets.open(sb.toString());
            try {
                Bitmap decodeStream = BitmapFactory.decodeStream(open);
                if (open != null) {
                    open.close();
                }
                return decodeStream;
            } finally {
            }
        } catch (IOException unused) {
            return null;
        }
    }

    private static SparseArray<Definition> load(Context context) {
        SparseArray<Definition> sparseArray = new SparseArray<>();
        try {
            InputStream open = context.getAssets().open("achievements/achievements.json");
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[ArchiveEntry.AE_IFDIR];
                while (true) {
                    int read = open.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                JSONArray jSONArray = new JSONArray(byteArrayOutputStream.toString("UTF-8"));
                for (int i = 0; i < jSONArray.length(); i++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i);
                    JSONArray jSONArray2 = jSONObject.getJSONArray("title");
                    JSONArray jSONArray3 = jSONObject.getJSONArray("description");
                    int i2 = Tr.LANGUAGE;
                    if (i2 >= jSONArray2.length()) {
                        i2 = 0;
                    }
                    String optString = jSONArray3.optString(i2, "");
                    if (optString.isEmpty()) {
                        optString = jSONArray3.optString(0, "");
                    }
                    sparseArray.put(jSONObject.getInt("id"), new Definition(jSONObject.getInt("id"), jSONObject.getString("name"), jSONObject.optBoolean("hidden"), jSONArray2.getString(i2), optString));
                }
                open.close();
                return sparseArray;
            } finally {
            }
        } catch (Exception e) {
            Log.w("GTAV", "achievements: no definitions (" + e + ")");
            return sparseArray;
        }
    }

    static SparseArray<Unlock> local(Context context, long j) {
        return read(context).of(j);
    }

    static SparseArray<Unlock> parse(JSONObject jSONObject) {
        long j;
        SparseArray<Unlock> sparseArray = new SparseArray<>();
        JSONArray optJSONArray = jSONObject.optJSONArray("achievements");
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US);
        simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                try {
                    j = simpleDateFormat.parse(optJSONObject.optString("at")).getTime() / 1000;
                } catch (NullPointerException | ParseException unused) {
                    j = 0;
                }
                sparseArray.put(optJSONObject.optInt("id"), new Unlock(optJSONObject.optInt("id"), j, optJSONObject.optBoolean("offline")));
            }
        }
        return sparseArray;
    }

    private static Record read(Context context) {
        Record record = new Record();
        File recordFile = recordFile(context);
        if (recordFile.exists()) {
            try {
                BufferedReader bufferedReader = new BufferedReader(new FileReader(recordFile));
                while (true) {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                        String[] split = readLine.trim().split("\\s+");
                        try {
                            if (split.length == 4 && split[0].equals("a")) {
                                long parseLong = Long.parseLong(split[3]);
                                record.unlocks.add(new long[]{Integer.parseInt(split[1]), Long.parseLong(split[2]), parseLong, parseLong == 0 ? 1L : 0L});
                            } else if (split.length == 2 && split[0].equals("claim")) {
                                long parseLong2 = Long.parseLong(split[1]);
                                for (long[] jArr : record.unlocks) {
                                    if (jArr[2] == 0) {
                                        jArr[2] = parseLong2;
                                    }
                                }
                            } else if (split.length == 2 && split[0].equals("account")) {
                                record.lastAccount = Long.parseLong(split[1]);
                            }
                        } catch (NumberFormatException unused) {
                        }
                    } finally {
                    }
                }
                bufferedReader.close();
            } catch (IOException e) {
                Log.w("GTAV", "achievements: cannot read " + recordFile + " (" + e + ")");
            }
        }
        return record;
    }

    static File recordFile(Context context) {
        return new File(GameFolders.user(context), "achievements.txt");
    }

    static void signedOut(Context context) {
        if (read(context).lastAccount != 0) {
            append(context, "account 0\n");
        }
    }

    static void sync(final Context context, final GwscClient gwscClient, final long j, final Synced synced) {
        if (j <= 0) {
            if (synced != null) {
                synced.done(local(context, 0L), false);
                return;
            }
            return;
        }
        Record read = read(context);
        StringBuilder sb = new StringBuilder();
        if (read.lastAccount != j) {
            sb.append("account ");
            sb.append(j);
            sb.append('\n');
        }
        if (read.unclaimed()) {
            sb.append("claim ");
            sb.append(j);
            sb.append('\n');
        }
        if (sb.length() > 0) {
            append(context, sb.toString());
        }
        final SparseArray<Unlock> of = read.of(j);
        gwscClient.call("GET", "/achievements", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.Achievements.1
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                if (jSONObject == null) {
                    Synced synced2 = Synced.this;
                    if (synced2 != null) {
                        synced2.done(of, false);
                        return;
                    }
                    return;
                }
                SparseArray<Unlock> parse = Achievements.parse(jSONObject);
                final SparseArray<Unlock> sparseArray = new SparseArray<>();
                StringBuilder sb2 = new StringBuilder();
                for (int i2 = 0; i2 < parse.size(); i2++) {
                    Unlock valueAt = parse.valueAt(i2);
                    sparseArray.put(valueAt.id, valueAt);
                    Unlock unlock = (Unlock) of.get(valueAt.id);
                    if (unlock == null || unlock.at > valueAt.at) {
                        sb2.append("a ");
                        sb2.append(valueAt.id);
                        sb2.append(' ');
                        sb2.append(valueAt.at);
                        sb2.append(' ');
                        sb2.append(j);
                        sb2.append('\n');
                    }
                }
                JSONArray jSONArray = new JSONArray();
                for (int i3 = 0; i3 < of.size(); i3++) {
                    Unlock unlock2 = (Unlock) of.valueAt(i3);
                    Unlock unlock3 = parse.get(unlock2.id);
                    if (unlock3 == null || unlock3.at > unlock2.at) {
                        sparseArray.put(unlock2.id, unlock2);
                        try {
                            jSONArray.put(new JSONObject().put("id", unlock2.id).put("at", unlock2.at).put("offline", unlock2.offline));
                        } catch (JSONException unused) {
                        }
                    }
                }
                if (sb2.length() > 0) {
                    Achievements.append(context, sb2.toString());
                }
                if (jSONArray.length() == 0) {
                    Synced synced3 = Synced.this;
                    if (synced3 != null) {
                        synced3.done(sparseArray, true);
                        return;
                    }
                    return;
                }
                JSONObject jSONObject2 = new JSONObject();
                try {
                    jSONObject2.put("achievements", jSONArray);
                } catch (JSONException unused2) {
                }
                GwscClient gwscClient2 = gwscClient;
                final Synced synced4 = Synced.this;
                gwscClient2.call("POST", "/achievements", jSONObject2, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.Achievements.1.1
                    final /* synthetic */ AnonymousClass1 this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GwscClient.Callback
                    public void done(JSONObject jSONObject3, String str2, int i4) {
                        Synced synced5 = synced4;
                        if (synced5 != null) {
                            synced5.done(jSONObject3 != null ? Achievements.parse(jSONObject3) : sparseArray, jSONObject3 != null);
                        }
                    }
                });
            }
        });
    }
}
