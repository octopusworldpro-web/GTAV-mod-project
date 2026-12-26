package com.thegwchr.fuzzy;

import android.content.SharedPreferences;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.util.Log;
import com.thegwchr.fuzzy.TouchGyroMath;

/* loaded from: classes.dex */
final class TouchGyro implements SensorEventListener {
    private final GTAVNativeActivity activity;
    private final float[] delta = new float[2];
    private final TouchGyroMath.Filter filter = new TouchGyroMath.Filter();
    private final Sensor gravity;
    private boolean gravityValid;
    private float gx;
    private float gy;
    private final Sensor gyro;
    private float gz;
    private final SensorManager manager;
    private final SharedPreferences preferences;
    private int rotation;
    private long rotationAt;
    private boolean running;
    private float sensitivity;
    private HandlerThread sensorThread;
    private long startedAt;
    private long timestamp;

    TouchGyro(GTAVNativeActivity gTAVNativeActivity) {
        this.activity = gTAVNativeActivity;
        this.preferences = gTAVNativeActivity.getSharedPreferences("touch_layouts_v1", 0);
        SensorManager sensorManager = (SensorManager) gTAVNativeActivity.getSystemService("sensor");
        this.manager = sensorManager;
        this.gyro = sensorManager == null ? null : sensorManager.getDefaultSensor(4);
        Sensor defaultSensor = sensorManager != null ? sensorManager.getDefaultSensor(9) : null;
        if (defaultSensor == null && sensorManager != null) {
            defaultSensor = sensorManager.getDefaultSensor(1);
        }
        this.gravity = defaultSensor;
    }

    boolean available() {
        return this.gyro != null;
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.hardware.SensorEventListener
    public synchronized void onSensorChanged(SensorEvent sensorEvent) {
        try {
            if (this.running && sensorEvent.timestamp >= this.startedAt) {
                if (sensorEvent.sensor.getType() != 4) {
                    float f = (this.gravityValid && sensorEvent.sensor.getType() == 1) ? 0.85f : 0.0f;
                    float f2 = this.gx * f;
                    float f3 = 1.0f - f;
                    float[] fArr = sensorEvent.values;
                    this.gx = f2 + (fArr[0] * f3);
                    this.gy = (this.gy * f) + (fArr[1] * f3);
                    this.gz = (f * this.gz) + (f3 * fArr[2]);
                    this.gravityValid = true;
                    return;
                }
                if (this.timestamp == 0) {
                    this.timestamp = sensorEvent.timestamp;
                    return;
                }
                long j = sensorEvent.timestamp;
                float f4 = (j - r2) * 1.0E-9f;
                this.timestamp = j;
                if (j - this.rotationAt > 250000000) {
                    this.rotation = this.activity.getWindowManager().getDefaultDisplay().getRotation();
                    this.rotationAt = sensorEvent.timestamp;
                }
                int i = this.rotation;
                float[] fArr2 = sensorEvent.values;
                if (TouchGyroMath.integrate(i, fArr2[0], fArr2[1], fArr2[2], this.gx, this.gy, this.gz, this.gravityValid, f4, this.sensitivity, this.delta)) {
                    this.filter.smooth(this.delta, f4);
                    float[] fArr3 = this.delta;
                    GTAVNativeActivity.nativeTouchGyro(fArr3[0], fArr3[1], false);
                } else {
                    this.filter.reset();
                }
            }
        } finally {
        }
    }

    synchronized void start() {
        try {
            try {
                if (this.running || this.gyro == null || !this.preferences.getBoolean("gyro_aim", false)) {
                    return;
                }
                this.sensitivity = this.preferences.getFloat("gyro_sensitivity", 2.0f);
                this.timestamp = 0L;
                this.startedAt = SystemClock.elapsedRealtimeNanos();
                this.gravityValid = false;
                this.filter.reset();
                this.rotationAt = 0L;
                HandlerThread handlerThread = new HandlerThread("GTAVGyro", -1);
                this.sensorThread = handlerThread;
                handlerThread.start();
                Handler handler = new Handler(this.sensorThread.getLooper());
                boolean registerListener = this.manager.registerListener(this, this.gyro, 5000, 0, handler);
                this.running = registerListener;
                if (!registerListener) {
                    Log.e("GTAVTouch", "Could not register gyroscope listener");
                    stop();
                } else {
                    Sensor sensor = this.gravity;
                    if (sensor != null) {
                        this.manager.registerListener(this, sensor, 10000, 0, handler);
                    }
                }
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }

    synchronized void stop() {
        try {
            this.running = false;
            SensorManager sensorManager = this.manager;
            if (sensorManager != null) {
                sensorManager.unregisterListener(this);
            }
            HandlerThread handlerThread = this.sensorThread;
            if (handlerThread != null) {
                handlerThread.quitSafely();
                this.sensorThread = null;
            }
            this.timestamp = 0L;
            this.gravityValid = false;
            this.filter.reset();
            GTAVNativeActivity.nativeTouchGyro(0.0f, 0.0f, true);
        } catch (Throwable th) {
            throw th;
        }
    }
}
