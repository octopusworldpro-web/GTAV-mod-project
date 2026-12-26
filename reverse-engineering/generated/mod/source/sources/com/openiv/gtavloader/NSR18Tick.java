package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSR18Tick implements Runnable {
    private NSMenuService service;

    public NSR18Tick(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsR18Tick(this);
    }
}
