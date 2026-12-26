package com.openiv.gtavloader;

import android.content.Context;
import android.widget.Toast;

/* loaded from: classes2.dex */
public final class ImportToast implements Runnable {
    private final Context ctx;
    private final String msg;

    public ImportToast(Context context, String str) {
        this.ctx = context;
        this.msg = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        Toast.makeText(this.ctx, this.msg, 1).show();
    }
}
