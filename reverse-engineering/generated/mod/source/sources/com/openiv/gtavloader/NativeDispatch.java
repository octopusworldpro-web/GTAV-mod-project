package com.openiv.gtavloader;

import android.os.SystemClock;
import com.thegwchr.fuzzy.GTAVNativeActivity;

/* loaded from: classes2.dex */
final class NativeDispatch {
    private static int replyGeneration;
    private static boolean waitingForReply;

    static String execute(String str) {
        if (!GTAVNativeActivity.shvEngineReady()) {
            return "err native engine not ready";
        }
        if (GTAVNativeActivity.shvOnlineLocked()) {
            return "err offline only";
        }
        int shvTickCount = GTAVNativeActivity.shvTickCount();
        if (waitingForReply && shvTickCount == replyGeneration) {
            return "err native command still pending";
        }
        replyGeneration = shvTickCount;
        waitingForReply = true;
        GTAVNativeActivity.shvQueue(str);
        long elapsedRealtime = SystemClock.elapsedRealtime() + 3000;
        while (GTAVNativeActivity.shvTickCount() == shvTickCount) {
            if (SystemClock.elapsedRealtime() >= elapsedRealtime) {
                return "err engine dispatch timeout";
            }
            SystemClock.sleep(20L);
        }
        waitingForReply = false;
        String shvReply = GTAVNativeActivity.shvReply();
        return (shvReply == null || shvReply.isEmpty()) ? "err empty response" : shvReply;
    }

    static boolean nsAwaitRecovery(Object obj) {
        long elapsedRealtime = SystemClock.elapsedRealtime() + 4000;
        while (Bridge.gameSession == obj) {
            if (nsCanRecover()) {
                return true;
            }
            if (SystemClock.elapsedRealtime() >= elapsedRealtime) {
                return false;
            }
            SystemClock.sleep(100L);
        }
        return false;
    }

    static boolean nsCanRecover() {
        if (!waitingForReply) {
            return true;
        }
        if (GTAVNativeActivity.shvTickCount() == replyGeneration) {
            return false;
        }
        waitingForReply = false;
        return true;
    }
}
