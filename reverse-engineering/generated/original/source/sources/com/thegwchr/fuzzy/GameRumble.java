package com.thegwchr.fuzzy;

import android.content.Context;
import android.os.Build;
import android.os.CombinedVibration;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.view.InputDevice;

/* loaded from: classes.dex */
public final class GameRumble {
    private static final int LEVEL_EPSILON = 8;
    private static final long REARM_MS = 80;
    private static final long RESCAN_MS = 2000;
    private static final long RUMBLE_MS = 120;
    private static VibratorManager controller = null;
    private static Vibrator device = null;
    private static boolean deviceBuzzing = false;
    private static int lastHeavy = 0;
    private static long lastIssueMs = 0;
    private static int lastLight = 0;
    private static long lastScanMs = -2000;
    private static int[] motors = new int[0];
    private static boolean reportedNone;
    private static final Handler worker;

    static {
        HandlerThread handlerThread = new HandlerThread("GameRumble");
        handlerThread.start();
        worker = new Handler(handlerThread.getLooper());
    }

    private GameRumble() {
    }

    private static VibrationEffect effect(int i) {
        return VibrationEffect.createOneShot(RUMBLE_MS, Math.max(1, Math.min(255, i)));
    }

    public static synchronized void init(Context context) {
        synchronized (GameRumble.class) {
            try {
                if (Build.VERSION.SDK_INT >= 31) {
                    VibratorManager a = l.a(context.getSystemService("vibrator_manager"));
                    device = a != null ? a.getDefaultVibrator() : null;
                }
                lastScanMs = SystemClock.uptimeMillis();
                scan();
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static synchronized void play(int i, int i2, boolean z) {
        CombinedVibration createParallel;
        CombinedVibration.ParallelCombination startParallel;
        CombinedVibration combine;
        synchronized (GameRumble.class) {
            try {
                if (Build.VERSION.SDK_INT < 31) {
                    return;
                }
                long uptimeMillis = SystemClock.uptimeMillis();
                if (i == 0 && i2 == 0) {
                    VibratorManager vibratorManager = controller;
                    if (vibratorManager != null) {
                        if (lastHeavy == 0) {
                            if (lastLight != 0) {
                            }
                        }
                        vibratorManager.cancel();
                    }
                    Vibrator vibrator = device;
                    if (vibrator != null && deviceBuzzing) {
                        vibrator.cancel();
                    }
                    deviceBuzzing = false;
                    lastLight = 0;
                    lastHeavy = 0;
                    return;
                }
                if (z) {
                    Vibrator vibrator2 = device;
                    if (vibrator2 != null && vibrator2.hasVibrator()) {
                        int max = Math.max(i, i2);
                        if (Math.abs(max - Math.max(lastHeavy, lastLight)) >= LEVEL_EPSILON || !deviceBuzzing || uptimeMillis - lastIssueMs >= REARM_MS) {
                            device.vibrate(effect(Math.max(1, (max * 3) / 4)));
                            deviceBuzzing = true;
                            lastHeavy = i;
                            lastLight = i2;
                            lastIssueMs = uptimeMillis;
                            return;
                        }
                        return;
                    }
                    return;
                }
                if (controller == null && uptimeMillis - lastScanMs >= RESCAN_MS) {
                    lastScanMs = uptimeMillis;
                    scan();
                }
                if (controller == null) {
                    return;
                }
                if (Math.abs(i - lastHeavy) >= LEVEL_EPSILON || Math.abs(i2 - lastLight) >= LEVEL_EPSILON || uptimeMillis - lastIssueMs >= REARM_MS) {
                    try {
                        if (motors.length >= 2) {
                            startParallel = CombinedVibration.startParallel();
                            if (i > 0) {
                                startParallel.addVibrator(motors[0], effect(i));
                            }
                            if (i2 > 0) {
                                startParallel.addVibrator(motors[1], effect(i2));
                            }
                            VibratorManager vibratorManager2 = controller;
                            combine = startParallel.combine();
                            vibratorManager2.vibrate(combine);
                        } else {
                            VibratorManager vibratorManager3 = controller;
                            createParallel = CombinedVibration.createParallel(effect(Math.max(i, i2)));
                            vibratorManager3.vibrate(createParallel);
                        }
                        lastHeavy = i;
                        lastLight = i2;
                        lastIssueMs = uptimeMillis;
                    } catch (RuntimeException unused) {
                        controller = null;
                        lastScanMs = uptimeMillis - RESCAN_MS;
                    }
                }
            } finally {
            }
        }
    }

    public static void rumble(final int i, final int i2, final boolean z) {
        worker.post(new Runnable() { // from class: com.thegwchr.fuzzy.GameRumble.1
            @Override // java.lang.Runnable
            public void run() {
                GameRumble.play(i, i2, z);
            }
        });
    }

    private static void scan() {
        VibratorManager vibratorManager;
        int[] vibratorIds;
        controller = null;
        motors = new int[0];
        if (Build.VERSION.SDK_INT < 31) {
            return;
        }
        for (int i : InputDevice.getDeviceIds()) {
            InputDevice device2 = InputDevice.getDevice(i);
            if (device2 != null) {
                int sources = device2.getSources();
                if ((sources & 1025) == 1025 || (sources & 16777232) == 16777232) {
                    vibratorManager = device2.getVibratorManager();
                    vibratorIds = vibratorManager.getVibratorIds();
                    if (vibratorIds.length != 0) {
                        controller = vibratorManager;
                        motors = vibratorIds;
                        GTAVNativeActivity.logStatus("GTAV", "controller rumble: " + device2.getName() + " motors=" + vibratorIds.length);
                        reportedNone = false;
                        return;
                    }
                }
            }
        }
        if (reportedNone) {
            return;
        }
        GTAVNativeActivity.logStatus("GTAV", "controller rumble: no connected controller with motors");
        reportedNone = true;
    }
}
