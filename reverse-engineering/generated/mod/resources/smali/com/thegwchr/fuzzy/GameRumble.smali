.class public final Lcom/thegwchr/fuzzy/GameRumble;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final LEVEL_EPSILON:I = 0x8

.field private static final REARM_MS:J = 0x50L

.field private static final RESCAN_MS:J = 0x7d0L

.field private static final RUMBLE_MS:J = 0x78L

.field private static controller:Landroid/os/VibratorManager; = null

.field private static device:Landroid/os/Vibrator; = null

.field private static deviceBuzzing:Z = false

.field private static lastHeavy:I = 0x0

.field private static lastIssueMs:J = 0x0L

.field private static lastLight:I = 0x0

.field private static lastScanMs:J = -0x7d0L

.field private static motors:[I

.field private static reportedNone:Z

.field private static final worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/thegwchr/fuzzy/GameRumble;->motors:[I

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GameRumble"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/thegwchr/fuzzy/GameRumble;->worker:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(IIZ)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/GameRumble;->play(IIZ)V

    return-void
.end method

.method private static effect(I)Landroid/os/VibrationEffect;
    .locals 2

    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const-wide/16 v0, 0x78

    invoke-static {v0, v1, p0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/thegwchr/fuzzy/GameRumble;

    monitor-enter v0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1

    const-string v1, "vibrator_manager"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/l;->a(Ljava/lang/Object;)Landroid/os/VibratorManager;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/m;->a(Landroid/os/VibratorManager;)Landroid/os/Vibrator;

    move-result-object p0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sput-object p0, Lcom/thegwchr/fuzzy/GameRumble;->device:Landroid/os/Vibrator;

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/thegwchr/fuzzy/GameRumble;->lastScanMs:J

    invoke-static {}, Lcom/thegwchr/fuzzy/GameRumble;->scan()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static declared-synchronized play(IIZ)V
    .locals 12

    const-class v0, Lcom/thegwchr/fuzzy/GameRumble;

    monitor-enter v0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x1f

    if-ge v1, v2, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const/4 v3, 0x0

    if-nez p0, :cond_4

    if-nez p1, :cond_4

    sget-object p0, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;

    if-eqz p0, :cond_2

    sget p1, Lcom/thegwchr/fuzzy/GameRumble;->lastHeavy:I

    if-nez p1, :cond_1

    sget p1, Lcom/thegwchr/fuzzy/GameRumble;->lastLight:I

    if-eqz p1, :cond_2

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_3

    :cond_1
    :goto_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/p;->a(Landroid/os/VibratorManager;)V

    :cond_2
    sget-object p0, Lcom/thegwchr/fuzzy/GameRumble;->device:Landroid/os/Vibrator;

    if-eqz p0, :cond_3

    sget-boolean p1, Lcom/thegwchr/fuzzy/GameRumble;->deviceBuzzing:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroid/os/Vibrator;->cancel()V

    :cond_3
    sput-boolean v3, Lcom/thegwchr/fuzzy/GameRumble;->deviceBuzzing:Z

    sput v3, Lcom/thegwchr/fuzzy/GameRumble;->lastLight:I

    sput v3, Lcom/thegwchr/fuzzy/GameRumble;->lastHeavy:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :cond_4
    const-wide/16 v4, 0x50

    const/4 v6, 0x1

    const/16 v7, 0x8

    if-eqz p2, :cond_8

    :try_start_2
    sget-object p2, Lcom/thegwchr/fuzzy/GameRumble;->device:Landroid/os/Vibrator;

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p2

    sget v3, Lcom/thegwchr/fuzzy/GameRumble;->lastHeavy:I

    sget v8, Lcom/thegwchr/fuzzy/GameRumble;->lastLight:I

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    sub-int v3, p2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v3, v7, :cond_6

    sget-boolean v3, Lcom/thegwchr/fuzzy/GameRumble;->deviceBuzzing:Z

    if-eqz v3, :cond_6

    sget-wide v7, Lcom/thegwchr/fuzzy/GameRumble;->lastIssueMs:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sub-long v7, v1, v7

    cmp-long v3, v7, v4

    if-gez v3, :cond_6

    monitor-exit v0

    return-void

    :cond_6
    :try_start_3
    sget-object v3, Lcom/thegwchr/fuzzy/GameRumble;->device:Landroid/os/Vibrator;

    mul-int/lit8 p2, p2, 0x3

    div-int/lit8 p2, p2, 0x4

    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p2}, Lcom/thegwchr/fuzzy/GameRumble;->effect(I)Landroid/os/VibrationEffect;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    sput-boolean v6, Lcom/thegwchr/fuzzy/GameRumble;->deviceBuzzing:Z

    sput p0, Lcom/thegwchr/fuzzy/GameRumble;->lastHeavy:I

    sput p1, Lcom/thegwchr/fuzzy/GameRumble;->lastLight:I

    sput-wide v1, Lcom/thegwchr/fuzzy/GameRumble;->lastIssueMs:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-void

    :cond_7
    :goto_1
    monitor-exit v0

    return-void

    :cond_8
    :try_start_4
    sget-object p2, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;

    const-wide/16 v8, 0x7d0

    if-nez p2, :cond_9

    sget-wide v10, Lcom/thegwchr/fuzzy/GameRumble;->lastScanMs:J

    sub-long v10, v1, v10

    cmp-long p2, v10, v8

    if-ltz p2, :cond_9

    sput-wide v1, Lcom/thegwchr/fuzzy/GameRumble;->lastScanMs:J

    invoke-static {}, Lcom/thegwchr/fuzzy/GameRumble;->scan()V

    :cond_9
    sget-object p2, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez p2, :cond_a

    monitor-exit v0

    return-void

    :cond_a
    :try_start_5
    sget p2, Lcom/thegwchr/fuzzy/GameRumble;->lastHeavy:I

    sub-int p2, p0, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-ge p2, v7, :cond_b

    sget p2, Lcom/thegwchr/fuzzy/GameRumble;->lastLight:I

    sub-int p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-ge p2, v7, :cond_b

    sget-wide v10, Lcom/thegwchr/fuzzy/GameRumble;->lastIssueMs:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    sub-long v10, v1, v10

    cmp-long p2, v10, v4

    if-gez p2, :cond_b

    monitor-exit v0

    return-void

    :cond_b
    :try_start_6
    sget-object p2, Lcom/thegwchr/fuzzy/GameRumble;->motors:[I

    array-length p2, p2

    const/4 v4, 0x2

    if-lt p2, v4, :cond_e

    invoke-static {}, Lcom/thegwchr/fuzzy/q;->a()Landroid/os/CombinedVibration$ParallelCombination;

    move-result-object p2

    if-lez p0, :cond_c

    sget-object v4, Lcom/thegwchr/fuzzy/GameRumble;->motors:[I

    aget v3, v4, v3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameRumble;->effect(I)Landroid/os/VibrationEffect;

    move-result-object v4

    invoke-static {p2, v3, v4}, Lcom/thegwchr/fuzzy/r;->a(Landroid/os/CombinedVibration$ParallelCombination;ILandroid/os/VibrationEffect;)Landroid/os/CombinedVibration$ParallelCombination;

    :cond_c
    if-lez p1, :cond_d

    sget-object v3, Lcom/thegwchr/fuzzy/GameRumble;->motors:[I

    aget v3, v3, v6

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GameRumble;->effect(I)Landroid/os/VibrationEffect;

    move-result-object v4

    invoke-static {p2, v3, v4}, Lcom/thegwchr/fuzzy/r;->a(Landroid/os/CombinedVibration$ParallelCombination;ILandroid/os/VibrationEffect;)Landroid/os/CombinedVibration$ParallelCombination;

    :cond_d
    sget-object v3, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/s;->a(Landroid/os/CombinedVibration$ParallelCombination;)Landroid/os/CombinedVibration;

    move-result-object p2

    invoke-static {v3, p2}, Lcom/thegwchr/fuzzy/t;->a(Landroid/os/VibratorManager;Landroid/os/CombinedVibration;)V

    goto :goto_2

    :cond_e
    sget-object p2, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/GameRumble;->effect(I)Landroid/os/VibrationEffect;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/u;->a(Landroid/os/VibrationEffect;)Landroid/os/CombinedVibration;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/thegwchr/fuzzy/t;->a(Landroid/os/VibratorManager;Landroid/os/CombinedVibration;)V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_2
    :try_start_7
    sput p0, Lcom/thegwchr/fuzzy/GameRumble;->lastHeavy:I

    sput p1, Lcom/thegwchr/fuzzy/GameRumble;->lastLight:I

    sput-wide v1, Lcom/thegwchr/fuzzy/GameRumble;->lastIssueMs:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit v0

    return-void

    :catch_0
    const/4 p0, 0x0

    :try_start_8
    sput-object p0, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;

    sub-long/2addr v1, v8

    sput-wide v1, Lcom/thegwchr/fuzzy/GameRumble;->lastScanMs:J
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    monitor-exit v0

    return-void

    :goto_3
    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    throw p0
.end method

.method public static rumble(IIZ)V
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/GameRumble;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/GameRumble$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/thegwchr/fuzzy/GameRumble$1;-><init>(IIZ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static scan()V
    .locals 9

    const/4 v0, 0x0

    sput-object v0, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;

    const/4 v0, 0x0

    new-array v1, v0, [I

    sput-object v1, Lcom/thegwchr/fuzzy/GameRumble;->motors:[I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-ge v1, v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    const-string v4, "GTAV"

    if-ge v3, v2, :cond_4

    aget v5, v1, v3

    invoke-static {v5}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Landroid/view/InputDevice;->getSources()I

    move-result v6

    and-int/lit16 v7, v6, 0x401

    const/16 v8, 0x401

    if-eq v7, v8, :cond_2

    const v7, 0x1000010

    and-int/2addr v6, v7

    if-eq v6, v7, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v5}, Lcom/thegwchr/fuzzy/n;->a(Landroid/view/InputDevice;)Landroid/os/VibratorManager;

    move-result-object v6

    invoke-static {v6}, Lcom/thegwchr/fuzzy/o;->a(Landroid/os/VibratorManager;)[I

    move-result-object v7

    array-length v8, v7

    if-nez v8, :cond_3

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    sput-object v6, Lcom/thegwchr/fuzzy/GameRumble;->controller:Landroid/os/VibratorManager;

    sput-object v7, Lcom/thegwchr/fuzzy/GameRumble;->motors:[I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "controller rumble: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " motors="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, v7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean v0, Lcom/thegwchr/fuzzy/GameRumble;->reportedNone:Z

    return-void

    :cond_4
    sget-boolean v0, Lcom/thegwchr/fuzzy/GameRumble;->reportedNone:Z

    if-nez v0, :cond_5

    const-string v0, "controller rumble: no connected controller with motors"

    invoke-static {v4, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/thegwchr/fuzzy/GameRumble;->reportedNone:Z

    :cond_5
    :goto_2
    return-void
.end method
