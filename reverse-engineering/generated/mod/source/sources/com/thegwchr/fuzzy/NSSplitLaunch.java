package com.thegwchr.fuzzy;

/* loaded from: classes.dex */
public final class NSSplitLaunch implements Runnable {
    private final boolean sandbox;
    private final NSSplitLanding view;

    public NSSplitLaunch(NSSplitLanding nSSplitLanding, boolean z) {
        this.view = nSSplitLanding;
        this.sandbox = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.view.launchSelected(this.sandbox);
    }
}
