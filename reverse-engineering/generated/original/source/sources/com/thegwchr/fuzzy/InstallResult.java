package com.thegwchr.fuzzy;

import android.R;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.widget.Toast;

/* loaded from: classes.dex */
public final class InstallResult extends BroadcastReceiver {
    private static final String CHANNEL = "updates";
    private static final int ID = 2700;

    private static void notifyInstall(Context context, Intent intent) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager.getNotificationChannel(CHANNEL) == null) {
            notificationManager.createNotificationChannel(new NotificationChannel(CHANNEL, Tr.t(Tr.UPDATE), 4));
        }
        Notification.Builder builder = new Notification.Builder(context, CHANNEL);
        builder.setSmallIcon(R.drawable.stat_sys_download_done).setContentTitle(Tr.t(Tr.UPDATE_READY)).setContentText(Tr.t(Tr.TAP_TO_INSTALL)).setAutoCancel(true).setContentIntent(PendingIntent.getActivity(context, ID, intent, 201326592));
        notificationManager.notify(ID, builder.build());
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        int intExtra = intent.getIntExtra("android.content.pm.extra.STATUS", 1);
        if (intExtra != -1) {
            ((NotificationManager) context.getSystemService("notification")).cancel(ID);
            if (intExtra != 0) {
                Toast.makeText(context, intent.getStringExtra("android.content.pm.extra.STATUS_MESSAGE"), 1).show();
                return;
            }
            return;
        }
        Intent intent2 = (Intent) intent.getParcelableExtra("android.intent.extra.INTENT");
        if (intent2 == null) {
            return;
        }
        intent2.addFlags(268435456);
        notifyInstall(context, intent2);
        try {
            context.startActivity(intent2);
        } catch (RuntimeException unused) {
        }
    }
}
