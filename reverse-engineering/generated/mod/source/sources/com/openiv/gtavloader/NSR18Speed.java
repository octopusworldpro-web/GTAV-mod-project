package com.openiv.gtavloader;

import com.openiv.gtavloader.Bridge;

/* loaded from: classes2.dex */
public final class NSR18Speed implements Bridge.Callback, Runnable {
    private String result;
    private NSMenuService service;

    public NSR18Speed(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // com.openiv.gtavloader.Bridge.Callback
    public void onResult(String str) {
        this.result = str;
        this.service.nsR18PostSpeed(this);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsR18ShowSpeed(this.result);
    }
}
