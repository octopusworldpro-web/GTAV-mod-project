package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSSuperGodAction implements Runnable {
    private final boolean enabled;
    private final NSMenuService service;

    public NSSuperGodAction(NSMenuService nSMenuService, boolean z) {
        this.service = nSMenuService;
        this.enabled = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsSuperGod(this.enabled);
    }
}
