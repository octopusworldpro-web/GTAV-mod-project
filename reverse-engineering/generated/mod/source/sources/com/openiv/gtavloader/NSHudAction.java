package com.openiv.gtavloader;

/* loaded from: classes2.dex */
final class NSHudAction implements Runnable {
    private final int id;
    private final NSMenuService service;

    NSHudAction(NSMenuService nSMenuService, int i) {
        this.service = nSMenuService;
        this.id = i;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsHudChange(this.id);
    }
}
