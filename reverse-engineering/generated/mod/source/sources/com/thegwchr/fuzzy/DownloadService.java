package com.thegwchr.fuzzy;

import android.R;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;
import android.os.SystemClock;
import java.util.Locale;

/* loaded from: classes.dex */
public final class DownloadService extends Service {
    private static final String CHANNEL = "downloads";
    private static final int ID = 2699;
    private static final long UPDATE_MS = 1000;
    private static volatile Context appContext;
    private static volatile long lastUpdate;
    private static volatile Class<?> returnTo;
    private static volatile boolean running;
    private PowerManager.WakeLock wakeLock;
    private WifiManager.WifiLock wifiLock;

    private static Notification build(Context context, String str, String str2, int i, boolean z, boolean z2) {
        manager(context);
        int i2 = Build.VERSION.SDK_INT;
        Notification.Builder builder = new Notification.Builder(context, CHANNEL);
        builder.setSmallIcon(R.drawable.stat_sys_download).setContentTitle(str).setContentText(str2).setOngoing(z2).setOnlyAlertOnce(true).setAutoCancel(!z2).setShowWhen(false);
        if (!z2) {
            builder.setSmallIcon(R.drawable.stat_sys_download_done);
        }
        if (z2) {
            builder.setProgress(100, i, z);
        }
        if (returnTo != null) {
            builder.setContentIntent(PendingIntent.getActivity(context, 0, new Intent(context, returnTo).addFlags(603979776), 201326592));
        }
        if (i2 >= 31) {
            builder.setForegroundServiceBehavior(1);
        }
        return builder.build();
    }

    static void finish(String str, boolean z) {
        if (appContext == null) {
            return;
        }
        running = false;
        appContext.stopService(new Intent(appContext, (Class<?>) DownloadService.class));
        NotificationManager manager = manager(appContext);
        Context context = appContext;
        String t = z ? Tr.t(Tr.FILES_READY) : Tr.t(Tr.DOWNLOAD_STOPPED);
        if (str == null) {
            str = "";
        }
        manager.notify(ID, build(context, t, str, 0, false, false));
    }

    static boolean isRunning() {
        return running;
    }

    private static NotificationManager manager(Context context) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager.getNotificationChannel(CHANNEL) == null) {
            NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, Tr.t(Tr.DOWNLOADS), 2);
            notificationChannel.setDescription("Game file downloads");
            notificationManager.createNotificationChannel(notificationChannel);
        }
        return notificationManager;
    }

    static void progress(long j, long j2) {
        if (!running || appContext == null) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - lastUpdate >= UPDATE_MS || j >= j2) {
            lastUpdate = uptimeMillis;
            int min = j2 <= 0 ? 0 : (int) Math.min(100L, (j * 100) / j2);
            manager(appContext).notify(ID, build(appContext, Tr.t(Tr.DOWNLOADING_FILES), String.format(Locale.ROOT, "%d%%  •  %.2f / %.2f GiB", Integer.valueOf(min), Double.valueOf(j / 1.073741824E9d), Double.valueOf(j2 / 1.073741824E9d)), min, j2 <= 0, true));
        }
    }

    static void start(Context context, Class<?> cls) {
        appContext = context.getApplicationContext();
        returnTo = cls;
        running = true;
        lastUpdate = 0L;
        appContext.startForegroundService(new Intent(appContext, (Class<?>) DownloadService.class));
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onDestroy() {
        PowerManager.WakeLock wakeLock = this.wakeLock;
        if (wakeLock != null && wakeLock.isHeld()) {
            this.wakeLock.release();
        }
        WifiManager.WifiLock wifiLock = this.wifiLock;
        if (wifiLock != null && wifiLock.isHeld()) {
            this.wifiLock.release();
        }
        super.onDestroy();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        WifiManager wifiManager;
        startForeground(ID, build(this, Tr.t(Tr.DOWNLOADING_FILES), "Starting…", 0, true, true), 1);
        if (this.wakeLock == null) {
            PowerManager.WakeLock newWakeLock = ((PowerManager) getSystemService("power")).newWakeLock(1, "fuzzy:download");
            this.wakeLock = newWakeLock;
            newWakeLock.setReferenceCounted(false);
            this.wakeLock.acquire(21600000L);
        }
        if (this.wifiLock == null && (wifiManager = (WifiManager) getApplicationContext().getSystemService("wifi")) != null) {
            WifiManager.WifiLock createWifiLock = wifiManager.createWifiLock(3, "fuzzy:download");
            this.wifiLock = createWifiLock;
            createWifiLock.setReferenceCounted(false);
            this.wifiLock.acquire();
        }
        if (running) {
            return 2;
        }
        stopSelf();
        return 2;
    }
}
