package com.thegwchr.fuzzy;

import android.os.Handler;
import android.os.Looper;
import java.io.File;

/* loaded from: classes.dex */
final class NSAutoGpuReady implements Runnable {
    private int count;
    private Handler handler = new Handler(Looper.getMainLooper());
    private int stable;
    private File trial;

    NSAutoGpuReady(File file) {
        this.trial = file;
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x002a  */
    /* JADX WARN: Removed duplicated region for block: B:15:? A[RETURN, SYNTHETIC] */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void run() {
        int i;
        File file = this.trial;
        if (!file.exists()) {
            return;
        }
        if (GTAVNativeActivity.shvEngineReady()) {
            int i2 = this.stable + 1;
            this.stable = i2;
            if (i2 >= 6) {
                file.delete();
                return;
            }
            i = this.count + 1;
            this.count = i;
            if (i >= 60) {
                start();
                return;
            }
            return;
        }
        this.stable = 0;
        i = this.count + 1;
        this.count = i;
        if (i >= 60) {
        }
    }

    public void start() {
        this.handler.postDelayed(this, 2000L);
    }
}
