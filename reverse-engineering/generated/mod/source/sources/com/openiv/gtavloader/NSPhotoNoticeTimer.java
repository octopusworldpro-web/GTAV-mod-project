package com.openiv.gtavloader;

/* loaded from: classes2.dex */
public final class NSPhotoNoticeTimer implements Runnable {
    private final NSMenuService service;

    public NSPhotoNoticeTimer(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.service.nsHidePhotoNotice();
    }
}
