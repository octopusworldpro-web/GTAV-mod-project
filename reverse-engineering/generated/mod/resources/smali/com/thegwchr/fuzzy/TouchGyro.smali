.class final Lcom/thegwchr/fuzzy/TouchGyro;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field private final activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field private final delta:[F

.field private final filter:Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;

.field private final gravity:Landroid/hardware/Sensor;

.field private gravityValid:Z

.field private gx:F

.field private gy:F

.field private final gyro:Landroid/hardware/Sensor;

.field private gz:F

.field private final manager:Landroid/hardware/SensorManager;

.field private final preferences:Landroid/content/SharedPreferences;

.field private rotation:I

.field private rotationAt:J

.field private running:Z

.field private sensitivity:F

.field private sensorThread:Landroid/os/HandlerThread;

.field private startedAt:J

.field private timestamp:J


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->delta:[F

    new-instance v0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->filter:Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchGyro;->activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    const-string v0, "touch_layouts_v1"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchGyro;->manager:Landroid/hardware/SensorManager;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    :goto_0
    iput-object v1, p0, Lcom/thegwchr/fuzzy/TouchGyro;->gyro:Landroid/hardware/Sensor;

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    :goto_1
    if-nez v0, :cond_3

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    :cond_3
    :goto_2
    iput-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->gravity:Landroid/hardware/Sensor;

    return-void
.end method


# virtual methods
.method available()Z
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->gyro:Landroid/hardware/Sensor;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public declared-synchronized onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    :try_start_0
    iget-boolean v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->running:Z

    if-eqz v2, :cond_6

    iget-wide v2, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iget-wide v4, v1, Lcom/thegwchr/fuzzy/TouchGyro;->startedAt:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v2, v0, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v2}, Landroid/hardware/Sensor;->getType()I

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v2, v3, :cond_2

    iget-boolean v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gravityValid:Z

    if-eqz v2, :cond_1

    iget-object v2, v0, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v2}, Landroid/hardware/Sensor;->getType()I

    move-result v2

    if-ne v2, v6, :cond_1

    const v2, 0x3f59999a    # 0.85f

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_3

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iget v3, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gx:F

    mul-float/2addr v3, v2

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v2

    iget-object v0, v0, Landroid/hardware/SensorEvent;->values:[F

    aget v5, v0, v5

    mul-float/2addr v5, v7

    add-float/2addr v3, v5

    iput v3, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gx:F

    iget v3, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gy:F

    mul-float/2addr v3, v2

    aget v5, v0, v6

    mul-float/2addr v5, v7

    add-float/2addr v3, v5

    iput v3, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gy:F

    iget v3, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gz:F

    mul-float/2addr v2, v3

    aget v0, v0, v4

    mul-float/2addr v7, v0

    add-float/2addr v2, v7

    iput v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gz:F

    iput-boolean v6, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gravityValid:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    iget-wide v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->timestamp:J

    const-wide/16 v7, 0x0

    cmp-long v7, v2, v7

    if-nez v7, :cond_3

    iget-wide v2, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iput-wide v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->timestamp:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_3
    :try_start_2
    iget-wide v7, v0, Landroid/hardware/SensorEvent;->timestamp:J

    sub-long v2, v7, v2

    long-to-float v2, v2

    const v3, 0x3089705f    # 1.0E-9f

    mul-float v17, v2, v3

    iput-wide v7, v1, Lcom/thegwchr/fuzzy/TouchGyro;->timestamp:J

    iget-wide v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->rotationAt:J

    sub-long/2addr v7, v2

    const-wide/32 v2, 0xee6b280

    cmp-long v2, v7, v2

    if-lez v2, :cond_4

    iget-object v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    iput v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->rotation:I

    iget-wide v2, v0, Landroid/hardware/SensorEvent;->timestamp:J

    iput-wide v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->rotationAt:J

    :cond_4
    iget v9, v1, Lcom/thegwchr/fuzzy/TouchGyro;->rotation:I

    iget-object v0, v0, Landroid/hardware/SensorEvent;->values:[F

    aget v10, v0, v5

    aget v11, v0, v6

    aget v12, v0, v4

    iget v13, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gx:F

    iget v14, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gy:F

    iget v15, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gz:F

    iget-boolean v0, v1, Lcom/thegwchr/fuzzy/TouchGyro;->gravityValid:Z

    iget v2, v1, Lcom/thegwchr/fuzzy/TouchGyro;->sensitivity:F

    iget-object v3, v1, Lcom/thegwchr/fuzzy/TouchGyro;->delta:[F

    move/from16 v16, v0

    move/from16 v18, v2

    move-object/from16 v19, v3

    invoke-static/range {v9 .. v19}, Lcom/thegwchr/fuzzy/TouchGyroMath;->integrate(IFFFFFFZFF[F)Z

    move-result v0

    move/from16 v2, v17

    if-eqz v0, :cond_5

    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchGyro;->filter:Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/TouchGyro;->delta:[F

    invoke-virtual {v0, v3, v2}, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->smooth([FF)V

    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchGyro;->delta:[F

    aget v2, v0, v5

    aget v0, v0, v6

    invoke-static {v2, v0, v5}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchGyro(FFZ)V

    goto :goto_1

    :cond_5
    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchGyro;->filter:Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->reset()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    monitor-exit p0

    return-void

    :cond_6
    :goto_2
    monitor-exit p0

    return-void

    :goto_3
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method declared-synchronized start()V
    .locals 9

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->running:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->gyro:Landroid/hardware/Sensor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "gyro_aim"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move-object v4, p0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "gyro_sensitivity"

    const/high16 v3, 0x40000000    # 2.0f

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->sensitivity:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->timestamp:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/thegwchr/fuzzy/TouchGyro;->startedAt:J

    iput-boolean v2, p0, Lcom/thegwchr/fuzzy/TouchGyro;->gravityValid:Z

    iget-object v2, p0, Lcom/thegwchr/fuzzy/TouchGyro;->filter:Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->reset()V

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->rotationAt:J

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GTAVGyro"

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->sensorThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v8, Landroid/os/Handler;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->sensorThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/TouchGyro;->manager:Landroid/hardware/SensorManager;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/TouchGyro;->gyro:Landroid/hardware/Sensor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v6, 0x1388

    const/4 v7, 0x0

    move-object v4, p0

    :try_start_1
    invoke-virtual/range {v3 .. v8}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;IILandroid/os/Handler;)Z

    move-result p0

    iput-boolean p0, v4, Lcom/thegwchr/fuzzy/TouchGyro;->running:Z

    if-nez p0, :cond_2

    const-string p0, "GTAVTouch"

    const-string v0, "Could not register gyroscope listener"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/TouchGyro;->stop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v4

    return-void

    :catchall_0
    move-exception v0

    :goto_0
    move-object p0, v0

    goto :goto_2

    :cond_2
    :try_start_2
    iget-object v5, v4, Lcom/thegwchr/fuzzy/TouchGyro;->gravity:Landroid/hardware/Sensor;

    if-eqz v5, :cond_3

    iget-object v3, v4, Lcom/thegwchr/fuzzy/TouchGyro;->manager:Landroid/hardware/SensorManager;

    const/16 v6, 0x2710

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;IILandroid/os/Handler;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    monitor-exit v4

    return-void

    :catchall_1
    move-exception v0

    move-object v4, p0

    goto :goto_0

    :goto_1
    monitor-exit v4

    return-void

    :goto_2
    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method declared-synchronized stop()V
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->running:Z

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchGyro;->manager:Landroid/hardware/SensorManager;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchGyro;->sensorThread:Landroid/os/HandlerThread;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/thegwchr/fuzzy/TouchGyro;->sensorThread:Landroid/os/HandlerThread;

    :cond_1
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/thegwchr/fuzzy/TouchGyro;->timestamp:J

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->gravityValid:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchGyro;->filter:Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->reset()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {v1, v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchGyro(FFZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
