package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSSpeedToggle implements Runnable {
    private NSMenuService service;

    public NSSpeedToggle(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsToggleSpeed();
    }
}
