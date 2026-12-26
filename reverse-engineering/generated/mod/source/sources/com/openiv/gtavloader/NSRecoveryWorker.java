package com.openiv.gtavloader;

import com.openiv.gtavloader.Bridge;

/* loaded from: classes2.dex */
final class NSRecoveryWorker implements Runnable {
    private final Bridge.Callback callback;
    private final Object session;

    NSRecoveryWorker(Bridge.Callback callback, Object obj) {
        this.callback = callback;
        this.session = obj;
    }

    public void cancel() {
        Bridge.nsRecoveryCancelled(this.callback);
    }

    @Override // java.lang.Runnable
    public void run() {
        Bridge.nsRecoveryRun(this.callback, this.session);
    }
}
