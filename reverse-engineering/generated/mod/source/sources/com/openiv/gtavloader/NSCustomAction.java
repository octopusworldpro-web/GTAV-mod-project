package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSCustomAction implements Runnable {
    private final String command;
    private final NSMenuService service;

    public NSCustomAction(NSMenuService nSMenuService, String str) {
        this.service = nSMenuService;
        this.command = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsRunCustomCommand(this.command);
    }
}
