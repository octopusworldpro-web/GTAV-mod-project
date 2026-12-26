package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSVehicleGodAction implements Runnable {
    private final boolean enabled;
    private final NSMenuService service;

    public NSVehicleGodAction(NSMenuService nSMenuService, boolean z) {
        this.service = nSMenuService;
        this.enabled = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsVehicleGod(this.enabled);
    }
}
