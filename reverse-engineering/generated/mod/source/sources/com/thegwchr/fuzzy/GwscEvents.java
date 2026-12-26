package com.thegwchr.fuzzy;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class GwscEvents {
    private static final CopyOnWriteArrayList<Listener> LISTENERS = new CopyOnWriteArrayList<>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile boolean running;
    private static Thread thread;

    interface Listener {
        void event(String str, JSONObject jSONObject);
    }

    private GwscEvents() {
    }

    static synchronized void add(Context context, Listener listener) {
        synchronized (GwscEvents.class) {
            LISTENERS.addIfAbsent(listener);
            if (thread == null) {
                start(context.getApplicationContext());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void dispatch(final String str, String str2) {
        try {
            final JSONObject jSONObject = new JSONObject(str2);
            MAIN.post(new Runnable() { // from class: com.thegwchr.fuzzy.GwscEvents.2
                @Override // java.lang.Runnable
                public void run() {
                    Iterator it = GwscEvents.LISTENERS.iterator();
                    while (it.hasNext()) {
                        ((Listener) it.next()).event(str, jSONObject);
                    }
                }
            });
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void pause(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException unused) {
        }
    }

    static synchronized void remove(Listener listener) {
        synchronized (GwscEvents.class) {
            try {
                CopyOnWriteArrayList<Listener> copyOnWriteArrayList = LISTENERS;
                copyOnWriteArrayList.remove(listener);
                if (copyOnWriteArrayList.isEmpty()) {
                    running = false;
                    Thread thread2 = thread;
                    if (thread2 != null) {
                        thread2.interrupt();
                    }
                    thread = null;
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    private static void start(final Context context) {
        running = true;
        Thread thread2 = new Thread(new Runnable() { // from class: com.thegwchr.fuzzy.GwscEvents.1
            /* JADX WARN: Code restructure failed: missing block: B:63:0x00d3, code lost:
            
                if (r1 != null) goto L43;
             */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
            */
            public void run() {
                String readLine;
                while (GwscEvents.running) {
                    GwscClient fromLauncherPrefs = GwscClient.fromLauncherPrefs(context);
                    if (fromLauncherPrefs.host().isEmpty() || fromLauncherPrefs.token().isEmpty()) {
                        GwscEvents.pause(30000L);
                    } else {
                        HttpURLConnection httpURLConnection = null;
                        try {
                            httpURLConnection = fromLauncherPrefs.open("/events");
                            httpURLConnection.setConnectTimeout(8000);
                            httpURLConnection.setReadTimeout(70000);
                            httpURLConnection.setRequestProperty("Accept", "text/event-stream");
                        } catch (Exception unused) {
                        } catch (Throwable th) {
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            throw th;
                        }
                        if (httpURLConnection.getResponseCode() != 200) {
                            GwscEvents.pause(httpURLConnection.getResponseCode() == 401 ? 60000L : 10000L);
                            httpURLConnection.disconnect();
                        } else {
                            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), StandardCharsets.UTF_8));
                            StringBuilder sb = new StringBuilder();
                            while (true) {
                                String str = "message";
                                while (GwscEvents.running && (readLine = bufferedReader.readLine()) != null) {
                                    if (readLine.isEmpty()) {
                                        if (sb.length() > 0) {
                                            GwscEvents.dispatch(str, sb.toString());
                                        }
                                        sb.setLength(0);
                                    } else if (readLine.startsWith("event:")) {
                                        str = readLine.substring(6).trim();
                                    } else if (readLine.startsWith("data:")) {
                                        if (sb.length() > 0) {
                                            sb.append('\n');
                                        }
                                        sb.append(readLine.substring(5).trim());
                                    }
                                }
                            }
                            httpURLConnection.disconnect();
                            GwscEvents.pause(5000L);
                        }
                    }
                }
            }
        }, "gwsc-events");
        thread = thread2;
        thread2.setDaemon(true);
        thread.start();
    }
}
