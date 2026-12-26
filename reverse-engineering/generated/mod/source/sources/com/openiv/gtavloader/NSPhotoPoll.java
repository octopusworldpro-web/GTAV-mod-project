package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSPhotoPoll implements Runnable {
    private final NSMenuService service;

    public NSPhotoPoll(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsRunCustomCommand("fcp1");
    }
}
