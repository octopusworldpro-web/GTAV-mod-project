package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSMoneyAction implements Runnable {
    private final NSMenuService service;

    public NSMoneyAction(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsAddMoney();
    }
}
