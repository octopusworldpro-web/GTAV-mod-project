package com.thegwchr.fuzzy;

import android.os.Handler;
import android.os.Looper;
import android.os.Process;

/* loaded from: classes.dex */
public final class NSAutoPause implements Runnable {
    private static Handler handler = new Handler(Looper.getMainLooper());
    private static NSAutoPause task = new NSAutoPause();

    private NSAutoPause() {
    }

    public static void cancel() {
        handler.removeCallbacks(task);
    }

    public static void start() {
        cancel();
        handler.postDelayed(task, 50000L);
    }

    @Override // java.lang.Runnable
    public void run() {
        Process.killProcess(Process.myPid());
    }
}
