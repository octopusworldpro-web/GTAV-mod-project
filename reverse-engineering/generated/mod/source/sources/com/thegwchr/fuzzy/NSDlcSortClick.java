package com.thegwchr.fuzzy;

/* loaded from: classes6.dex */
final class NSDlcSortClick implements Runnable {
    private int date;
    private NSLauncherModManager manager;

    NSDlcSortClick(NSLauncherModManager nSLauncherModManager, int i) {
        this.manager = nSLauncherModManager;
        this.date = i;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.manager.nsSort(this.date);
    }
}
