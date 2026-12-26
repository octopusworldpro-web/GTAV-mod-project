package com.openiv.gtavloader;

import com.openiv.gtavloader.Bridge;

/* loaded from: classes2.dex */
final class NSRecovery implements Bridge.Callback, Runnable {
    private String result;
    private final NSMenuService service;

    NSRecovery(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // com.openiv.gtavloader.Bridge.Callback
    public void onResult(String str) {
        this.result = str;
        this.service.nsR18PostSpeed(this);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsRecoveryResult(this.result);
    }
}
