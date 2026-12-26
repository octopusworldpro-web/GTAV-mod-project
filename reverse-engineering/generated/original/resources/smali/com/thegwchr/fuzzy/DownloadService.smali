.class public final Lcom/thegwchr/fuzzy/DownloadService;
.super Landroid/app/Service;
.source "SourceFile"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "downloads"

.field private static final ID:I = 0xa8b

.field private static final UPDATE_MS:J = 0x3e8L

.field private static volatile appContext:Landroid/content/Context;

.field private static volatile lastUpdate:J

.field private static volatile returnTo:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile running:Z


# instance fields
.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private wifiLock:Landroid/net/wifi/WifiManager$WifiLock;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private static build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IZZ)Landroid/app/Notification;
    .locals 3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/DownloadService;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "downloads"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x1080081

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    xor-int/lit8 v2, p5, 0x1

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    if-nez p5, :cond_0

    const p1, 0x1080082

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    :cond_0
    if-eqz p5, :cond_1

    const/16 p1, 0x64

    invoke-virtual {v1, p1, p3, p4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    :cond_1
    sget-object p1, Lcom/thegwchr/fuzzy/DownloadService;->returnTo:Ljava/lang/Class;

    if-eqz p1, :cond_2

    new-instance p1, Landroid/content/Intent;

    sget-object p3, Lcom/thegwchr/fuzzy/DownloadService;->returnTo:Ljava/lang/Class;

    invoke-direct {p1, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p3, 0x24000000

    invoke-virtual {p1, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/high16 p3, 0xc000000

    invoke-static {p0, v2, p1, p3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    :cond_2
    const/16 p0, 0x1f

    if-lt v0, p0, :cond_3

    invoke-static {v1, p2}, Lcom/thegwchr/fuzzy/f;->a(Landroid/app/Notification$Builder;I)Landroid/app/Notification$Builder;

    :cond_3
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method static finish(Ljava/lang/String;Z)V
    .locals 7

    sget-object v0, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/thegwchr/fuzzy/DownloadService;->running:Z

    sget-object v0, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    sget-object v2, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    const-class v3, Lcom/thegwchr/fuzzy/DownloadService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    sget-object v0, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/DownloadService;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    if-eqz p1, :cond_1

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->FILES_READY:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v2, p1

    goto :goto_1

    :cond_1
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->DOWNLOAD_STOPPED:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :goto_1
    if-nez p0, :cond_2

    const-string p0, ""

    :cond_2
    move-object v3, p0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/thegwchr/fuzzy/DownloadService;->build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IZZ)Landroid/app/Notification;

    move-result-object p0

    const/16 p1, 0xa8b

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method static isRunning()Z
    .locals 1

    sget-boolean v0, Lcom/thegwchr/fuzzy/DownloadService;->running:Z

    return v0
.end method

.method private static manager(Landroid/content/Context;)Landroid/app/NotificationManager;
    .locals 4

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    const-string v0, "downloads"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Landroid/app/NotificationChannel;

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->DOWNLOADS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v0, "Game file downloads"

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-object p0
.end method

.method static progress(JJ)V
    .locals 10

    sget-boolean v0, Lcom/thegwchr/fuzzy/DownloadService;->running:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/thegwchr/fuzzy/DownloadService;->lastUpdate:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    cmp-long v2, p0, p2

    if-gez v2, :cond_1

    goto :goto_1

    :cond_1
    sput-wide v0, Lcom/thegwchr/fuzzy/DownloadService;->lastUpdate:J

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_2

    move v6, v1

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x64

    mul-long v4, p0, v2

    div-long/2addr v4, p2

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    move v6, v2

    :goto_0
    sget-object v2, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/DownloadService;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v2

    sget-object v3, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->DOWNLOADING_FILES:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    long-to-double p0, p0

    const-wide/high16 v8, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v8

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    long-to-double p1, p2

    div-double/2addr p1, v8

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {v7, p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d%%  \u2022  %.2f / %.2f GiB"

    invoke-static {v5, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    if-gtz v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    move v7, v1

    const/4 v8, 0x1

    invoke-static/range {v3 .. v8}, Lcom/thegwchr/fuzzy/DownloadService;->build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IZZ)Landroid/app/Notification;

    move-result-object p0

    const/16 p1, 0xa8b

    invoke-virtual {v2, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_4
    :goto_1
    return-void
.end method

.method static start(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    sput-object p1, Lcom/thegwchr/fuzzy/DownloadService;->returnTo:Ljava/lang/Class;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/thegwchr/fuzzy/DownloadService;->running:Z

    const-wide/16 p0, 0x0

    sput-wide p0, Lcom/thegwchr/fuzzy/DownloadService;->lastUpdate:J

    new-instance p0, Landroid/content/Intent;

    sget-object p1, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    const-class v0, Lcom/thegwchr/fuzzy/DownloadService;

    invoke-direct {p0, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object p1, Lcom/thegwchr/fuzzy/DownloadService;->appContext:Landroid/content/Context;

    invoke-virtual {p1, p0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/DownloadService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DownloadService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    :cond_1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 6

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->DOWNLOADING_FILES:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v5, 0x1

    const-string v2, "Starting\u2026"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/thegwchr/fuzzy/DownloadService;->build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IZZ)Landroid/app/Notification;

    move-result-object p0

    const/16 p1, 0xa8b

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p0, p2}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    iget-object p0, v0, Lcom/thegwchr/fuzzy/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 p1, 0x0

    const-string p3, "fuzzy:download"

    if-nez p0, :cond_0

    const-string p0, "power"

    invoke-virtual {v0, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    invoke-virtual {p0, p2, p3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    iput-object p0, v0, Lcom/thegwchr/fuzzy/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0, p1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    iget-object p0, v0, Lcom/thegwchr/fuzzy/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0x1499700

    invoke-virtual {p0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    :cond_0
    iget-object p0, v0, Lcom/thegwchr/fuzzy/DownloadService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-nez p0, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "wifi"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    if-eqz p0, :cond_1

    const/4 p2, 0x3

    invoke-virtual {p0, p2, p3}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p0

    iput-object p0, v0, Lcom/thegwchr/fuzzy/DownloadService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    iget-object p0, v0, Lcom/thegwchr/fuzzy/DownloadService;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    :cond_1
    sget-boolean p0, Lcom/thegwchr/fuzzy/DownloadService;->running:Z

    if-nez p0, :cond_2

    invoke-virtual {v0}, Landroid/app/Service;->stopSelf()V

    :cond_2
    const/4 p0, 0x2

    return p0
.end method
