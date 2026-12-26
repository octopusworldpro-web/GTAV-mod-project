package com.thegwchr.fuzzy;

import java.nio.file.Path;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* loaded from: classes17.dex */
public final class NSRecentDlc {
    private static final ThreadLocal<NSRecentDlc> ACTIVE = new ThreadLocal<>();
    private long batch;
    private final Map<String, Long> ranks = new HashMap();

    private static String key(String str) {
        return str.toLowerCase(Locale.ROOT);
    }

    public synchronized void begin() {
        this.batch++;
        ACTIVE.set(this);
    }

    public static void end() {
        ACTIVE.remove();
    }

    public static void record(String str) {
        NSRecentDlc nSRecentDlc = ACTIVE.get();
        if (nSRecentDlc == null || str == null) {
            return;
        }
        synchronized (nSRecentDlc) {
            nSRecentDlc.ranks.put(key(str), Long.valueOf(nSRecentDlc.batch));
        }
    }

    public static void recordPath(Path path) {
        if (path == null || path.getParent() == null || path.getParent().getFileName() == null) {
            return;
        }
        record(path.getParent().getFileName().toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long rank(String str) {
        Long l = this.ranks.get(key(str));
        if (l == null) {
            return 0L;
        }
        return l.longValue();
    }

    public synchronized void prioritize(List<Map.Entry<String, String>> list) {
        Collections.sort(list, new Comparator<Map.Entry<String, String>>() { // from class: com.thegwchr.fuzzy.NSRecentDlc.1
            @Override // java.util.Comparator
            public int compare(Map.Entry<String, String> entry, Map.Entry<String, String> entry2) {
                return Long.compare(NSRecentDlc.this.rank(entry2.getKey()), NSRecentDlc.this.rank(entry.getKey()));
            }
        });
    }

    public synchronized String label(String str, String str2, int i) {
        if (i == 0) {
            if (rank(str) > 0) {
                str2 = str2 + "  [NEW]";
            }
        }
        return str2;
    }
}
