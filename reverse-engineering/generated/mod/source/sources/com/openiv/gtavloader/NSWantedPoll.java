package com.openiv.gtavloader;

/* loaded from: classes2.dex */
final class NSWantedPoll implements Runnable {
    private final NSMenuService service;

    NSWantedPoll(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsWantedTick(this);
    }
}
