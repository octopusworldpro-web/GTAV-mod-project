package com.thegwchr.fuzzy;

import java.util.Comparator;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes6.dex */
final class NSDlcComparator implements Comparator {
    private HashMap cache = new HashMap();
    private int date;
    private NSDlcStore store;

    NSDlcComparator(NSDlcStore nSDlcStore, int i) {
        this.store = nSDlcStore;
        this.date = i;
    }

    private long timestamp(String str) {
        HashMap hashMap = this.cache;
        Long l = (Long) hashMap.get(str);
        if (l == null) {
            NSDlcStore nSDlcStore = this.store;
            l = Long.valueOf(this.date == 2 ? nSDlcStore.nsSize(str) : nSDlcStore.nsDate(str));
            hashMap.put(str, l);
        }
        return l.longValue();
    }

    @Override // java.util.Comparator
    public int compare(Object obj, Object obj2) {
        String str = (String) ((Map.Entry) obj).getKey();
        String str2 = (String) ((Map.Entry) obj2).getKey();
        if (this.date != 0) {
            int compare = Long.compare(timestamp(str2), timestamp(str));
            if (compare != 0) {
                return compare;
            }
        }
        return str.compareToIgnoreCase(str2);
    }
}
