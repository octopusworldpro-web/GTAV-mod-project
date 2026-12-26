package com.openiv.gtavloader;

import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.SystemClock;
import com.thegwchr.fuzzy.GTAVNativeActivity;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* loaded from: classes2.dex */
public final class Bridge {
    private static final String BUSY = "err trainer busy";
    private static final int CONNECT_TIMEOUT_MS = 600;
    private static final String EXPIRED = "err command expired before sending";
    private static final int MAX_QUEUE_AGE_MS = 2000;
    private static final String PAUSED = "err game paused";
    public static final int PORT = 27015;
    private static final int REPLY_TIMEOUT_MS = 4500;
    private static volatile Object gameSession;
    private static volatile boolean nsRecovering;
    public static final ExecutorService POOL = Executors.newFixedThreadPool(3, new ThreadFactory() { // from class: com.openiv.gtavloader.Bridge$$ExternalSyntheticLambda0
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            Thread newWorker;
            newWorker = Bridge.newWorker(runnable);
            return newWorker;
        }
    });
    private static final ThreadPoolExecutor COMMANDS = new ThreadPoolExecutor(1, 1, 0, TimeUnit.MILLISECONDS, new ArrayBlockingQueue(2), new ThreadFactory() { // from class: com.openiv.gtavloader.Bridge$$ExternalSyntheticLambda0
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            Thread newWorker;
            newWorker = Bridge.newWorker(runnable);
            return newWorker;
        }
    });
    private static volatile int MAX_WAITING_COMMANDS = 0;

    public interface Callback {
        void onResult(String str);
    }

    static /* synthetic */ void access$1(Callback callback, String str) {
        MAX_WAITING_COMMANDS = 0;
        reply(callback, str);
    }

    public static boolean nsR2Idle() {
        return !nsRecovering && MAX_WAITING_COMMANDS == 0;
    }

    public static boolean nsRecover(Callback callback) {
        Object obj;
        ThreadPoolExecutor threadPoolExecutor = COMMANDS;
        synchronized (threadPoolExecutor) {
            try {
                if (!nsRecovering && (obj = gameSession) != null) {
                    nsRecovering = true;
                    Object obj2 = new Object();
                    gameSession = obj2;
                    try {
                        threadPoolExecutor.execute(new NSRecoveryWorker(callback, obj2));
                        return true;
                    } catch (RejectedExecutionException e) {
                        gameSession = obj;
                    }
                }
                return false;
            } finally {
                nsRecovering = false;
            }
        }
    }

    static void nsRecoveryCancelled(Callback callback) {
        nsRecovering = false;
        reply(callback, PAUSED);
    }

    static void nsRecoveryRun(Callback callback, Object obj) {
        String str;
        try {
        } catch (Throwable th) {
            str = "err recovery connection failed";
        }
        if (gameSession == obj) {
            str = Command.nsProbe(obj);
            if (gameSession == obj) {
                MAX_WAITING_COMMANDS = 0;
                nsRecovering = false;
                reply(callback, str);
            }
        }
        str = PAUSED;
        MAX_WAITING_COMMANDS = 0;
        nsRecovering = false;
        reply(callback, str);
    }

    public static void send(String str, Callback callback) {
        String str2 = PAUSED;
        ThreadPoolExecutor threadPoolExecutor = COMMANDS;
        synchronized (threadPoolExecutor) {
            if (nsRecovering) {
                str2 = "err trainer recovering";
            } else if (gameSession != null) {
                if (MAX_WAITING_COMMANDS == 0) {
                    MAX_WAITING_COMMANDS = 1;
                    try {
                        threadPoolExecutor.execute(new Command(str, callback, gameSession));
                        return;
                    } catch (RejectedExecutionException e) {
                        MAX_WAITING_COMMANDS = 0;
                    } catch (Throwable th) {
                        MAX_WAITING_COMMANDS = 0;
                        throw th;
                    }
                }
                str2 = BUSY;
            }
            reply(callback, str2);
        }
    }

    public static void startForeground(Context context, Class<?> cls) {
        Intent intent = new Intent(context, cls);
        if (Build.VERSION.SDK_INT >= 26) {
            context.startForegroundService(intent);
        } else {
            context.startService(intent);
        }
    }

    private Bridge() {
    }

    static void setGameVisible(boolean z) {
        ArrayList<Runnable> arrayList = new ArrayList(2);
        ThreadPoolExecutor threadPoolExecutor = COMMANDS;
        synchronized (threadPoolExecutor) {
            if (z) {
                if (gameSession == null) {
                    gameSession = new Object();
                }
                return;
            }
            gameSession = null;
            threadPoolExecutor.getQueue().drainTo(arrayList);
            for (Runnable runnable : arrayList) {
                if (runnable instanceof NSRecoveryWorker) {
                    ((NSRecoveryWorker) runnable).cancel();
                } else {
                    access$1(((Command) runnable).callback, PAUSED);
                }
            }
        }
    }

    static boolean isQueueFailure(String str) {
        return "err trainer recovering".equals(str) || BUSY.equals(str) || EXPIRED.equals(str) || PAUSED.equals(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Thread newWorker(Runnable runnable) {
        Thread thread = new Thread(runnable, "ns-bridge");
        thread.setDaemon(true);
        return thread;
    }

    private static void reply(Callback callback, String str) {
        if (callback != null) {
            callback.onResult(str);
        }
    }

    private static final class Command implements Runnable {
        private static int transport;
        private final Callback callback;
        private final long queuedAt = SystemClock.elapsedRealtime();
        private final Object session;
        private final String text;

        private String exchange() {
            String cancellationReason = cancellationReason();
            if (cancellationReason != null) {
                return cancellationReason;
            }
            int i = 2;
            try {
                if (GTAVNativeActivity.shvEngineReady()) {
                    i = 1;
                }
            } catch (LinkageError e) {
            }
            transport = i;
            return i == 1 ? exchangeNative() : exchangeSocket();
        }

        private String exchangeNative() {
            String cancellationReason = cancellationReason();
            if (cancellationReason != null) {
                return cancellationReason;
            }
            try {
                return NativeDispatch.execute(this.text);
            } catch (LinkageError e) {
                return "err native trainer unavailable";
            }
        }

        static String nsProbe(Object obj) {
            int i = 2;
            while (NativeDispatch.nsAwaitRecovery(obj)) {
                transport = 0;
                String exchange = new Command("player", null, obj).exchange();
                if (exchange.startsWith("ok")) {
                    if (exchange.contains("id=")) {
                        return exchange;
                    }
                    exchange = "err unexpected recovery response";
                }
                i--;
                if (i > 0 && ("err engine dispatch timeout".equals(exchange) || "err native command still pending".equals(exchange) || "err empty response".equals(exchange) || "err unexpected recovery response".equals(exchange))) {
                }
                return exchange;
            }
            return Bridge.gameSession == obj ? "err native still pending; restart game if it persists" : Bridge.PAUSED;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str;
            while (true) {
                try {
                    str = exchange();
                    if (!"fcm0".equals(this.text) || (!"err freecam retry".equals(str) && !"err native command still pending".equals(str))) {
                        break;
                    } else {
                        SystemClock.sleep(250L);
                    }
                } catch (SocketTimeoutException e) {
                    str = "err trainer connection timeout";
                } catch (Throwable th) {
                    str = "err trainer connection failed";
                }
            }
            Callback callback = this.callback;
            if (Bridge.gameSession != this.session) {
                str = Bridge.PAUSED;
            }
            Bridge.access$1(callback, str);
        }

        Command(String str, Callback callback, Object obj) {
            this.text = str;
            this.callback = callback;
            this.session = obj;
        }

        private String cancellationReason() {
            if (Bridge.gameSession != this.session) {
                return Bridge.PAUSED;
            }
            if (SystemClock.elapsedRealtime() - this.queuedAt >= 2000) {
                return Bridge.EXPIRED;
            }
            return null;
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x0063, code lost:
        
            if (r2.isEmpty() != false) goto L13;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        private String exchangeSocket() throws IOException {
            Throwable th = null;
            try {
                Socket socket = new Socket();
                try {
                    socket.connect(new InetSocketAddress("127.0.0.1", Bridge.PORT), Bridge.CONNECT_TIMEOUT_MS);
                    String cancellationReason = cancellationReason();
                    if (cancellationReason != null) {
                        return cancellationReason;
                    }
                    socket.setSoTimeout(Bridge.REPLY_TIMEOUT_MS);
                    OutputStream outputStream = socket.getOutputStream();
                    outputStream.write((String.valueOf(this.text) + "\n").getBytes(StandardCharsets.UTF_8));
                    outputStream.flush();
                    String readLine = new BufferedReader(new InputStreamReader(socket.getInputStream(), StandardCharsets.UTF_8)).readLine();
                    if (readLine != null) {
                    }
                    readLine = "err empty response";
                    return readLine;
                } finally {
                    socket.close();
                }
            } catch (Throwable th2) {
                if (0 == 0) {
                    throw th2;
                }
                if (null != th2) {
                    th.addSuppressed(th2);
                    throw null;
                }
                throw null;
            }
        }
    }
}
