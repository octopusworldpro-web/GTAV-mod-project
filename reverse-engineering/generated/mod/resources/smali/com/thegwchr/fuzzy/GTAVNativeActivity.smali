.class public final Lcom/thegwchr/fuzzy/GTAVNativeActivity;
.super Landroid/app/NativeActivity;
.source "SourceFile"


# static fields
.field private static final TEXT_TYPE_EMAIL:I = 0x1

.field private static final TEXT_TYPE_NUMERIC:I = 0x3

.field private static final TEXT_TYPE_PASSWORD:I = 0x2

.field private static final batteryHandler:Landroid/os/Handler;

.field private static crashRelayStarted:Z = false

.field private static volatile instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity; = null

.field static volatile running:Z = false

.field private static volatile statusLogs:Z = true

.field private static storySafeState:I


# instance fields
.field private final batteryPoll:Ljava/lang/Runnable;

.field private volatile batteryPolling:Z

.field private deadCharacter:I

.field private final displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private final inputHandler:Landroid/os/Handler;

.field private nsTrainerStarted:Z

.field private socialToasts:Lcom/thegwchr/fuzzy/SocialToasts;

.field private socialWatcher:Lcom/thegwchr/fuzzy/SocialWatcher;

.field private textInputBar:Landroid/app/Dialog;

.field private final touchEditorPoll:Ljava/lang/Runnable;

.field private touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

.field private touchOverlay:Lcom/thegwchr/fuzzy/TouchOverlay;

.field private final updatePointerCapture:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "gtav-battery"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/NativeActivity;-><init>()V

    new-instance v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchEditorPoll:Ljava/lang/Runnable;

    new-instance v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$2;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$2;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    new-instance v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$3;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$3;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->updatePointerCapture:Ljava/lang/Runnable;

    new-instance v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPoll:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Lcom/thegwchr/fuzzy/TouchOverlay;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchOverlay:Lcom/thegwchr/fuzzy/TouchOverlay;

    return-object p0
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/thegwchr/fuzzy/GTAVNativeActivity;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->applyRefreshRate(F)V

    return-void
.end method

.method static synthetic access$1100(Lcom/thegwchr/fuzzy/GTAVNativeActivity;ILjava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openTextInputBar(ILjava/lang/String;II)V

    return-void
.end method

.method static synthetic access$1200(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->closeTextInputBar()V

    return-void
.end method

.method static synthetic access$1300(ILjava/lang/String;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeSubmitTextInputResult(ILjava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/app/Dialog;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->textInputBar:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->textInputBar:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$1500(Z)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeSetTextInputVisible(Z)V

    return-void
.end method

.method static synthetic access$1600(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->hideSystemBars()V

    return-void
.end method

.method static synthetic access$200(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->publishDisplayRefreshRate()V

    return-void
.end method

.method static synthetic access$300()Z
    .locals 1

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeWantsPointerCapture()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Lcom/thegwchr/fuzzy/SocialToasts;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->socialToasts:Lcom/thegwchr/fuzzy/SocialToasts;

    return-object p0
.end method

.method static synthetic access$500(Z)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeBackKey(Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPolling:Z

    return p0
.end method

.method static synthetic access$700(FFZ)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeBatteryStats(FFZ)V

    return-void
.end method

.method static synthetic access$800()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$900(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I[ILjava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openMessageBox(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I[ILjava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method private applyRefreshRate(F)V
    .locals 8

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move-object v4, v1

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v5, v0, v3

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v6

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v7

    if-ne v6, v7, :cond_2

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v6

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v7

    if-eq v6, v7, :cond_0

    goto :goto_2

    :cond_0
    const/4 v6, 0x0

    cmpl-float v6, p1, v6

    if-lez v6, :cond_1

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    sub-float/2addr v6, p1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    sub-float/2addr v7, p1

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v6, v6, v7

    if-gez v6, :cond_2

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    cmpl-float v6, v6, v7

    if-lez v6, :cond_2

    :goto_1
    move-object v4, v5

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getModeId()I

    move-result v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Requesting display mode: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " Hz (mode ID: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getModeId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GTAV"

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private checkStorySafe(Ljava/io/File;)V
    .locals 3

    const/4 v0, 0x0

    sput v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->storySafeState:I

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "com.thegwchr.fuzzy.NS_SANDBOX"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v0, 0x2

    sput v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->storySafeState:I

    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "ns_story_dlclist.xml"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->matchesStorySafeList(Landroid/app/Activity;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    sput v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->storySafeState:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private closeTextInputBar()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->textInputBar:Landroid/app/Dialog;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "GTAVAndroid"

    const-string v2, "text input bar close"

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->textInputBar:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeSetTextInputVisible(Z)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->hideSystemBars()V

    return-void
.end method

.method private configureHdrWindow()V
    .locals 11

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getHdrCapabilities()Landroid/view/Display$HdrCapabilities;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/high16 v4, -0x40800000    # -1.0f

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/Display$HdrCapabilities;->getSupportedHdrTypes()[I

    move-result-object v5

    array-length v6, v5

    move v7, v3

    move v8, v7

    :goto_0
    if-ge v7, v6, :cond_1

    aget v9, v5, v7

    if-ltz v9, :cond_0

    const/16 v10, 0x1f

    if-ge v9, v10, :cond_0

    shl-int v9, v2, v9

    or-int/2addr v8, v9

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/view/Display$HdrCapabilities;->getDesiredMaxLuminance()F

    move-result v6

    invoke-virtual {v1}, Landroid/view/Display$HdrCapabilities;->getDesiredMaxAverageLuminance()F

    move-result v7

    invoke-virtual {v1}, Landroid/view/Display$HdrCapabilities;->getDesiredMinLuminance()F

    move-result v1

    array-length v5, v5

    if-lez v5, :cond_2

    const/4 v5, 0x0

    cmpl-float v9, v6, v5

    if-lez v9, :cond_2

    cmpl-float v9, v7, v5

    if-lez v9, :cond_2

    cmpl-float v5, v1, v5

    if-ltz v5, :cond_2

    move v5, v2

    goto :goto_1

    :cond_2
    move v5, v3

    goto :goto_1

    :cond_3
    move v5, v3

    move v8, v5

    move v1, v4

    move v6, v1

    move v7, v6

    :goto_1
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x22

    if-lt v9, v10, :cond_4

    invoke-static {v0}, Lcom/thegwchr/fuzzy/i;->a(Landroid/view/Display;)Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-static {v0}, Lcom/thegwchr/fuzzy/j;->a(Landroid/view/Display;)F

    move-result v4

    :cond_4
    if-eqz v5, :cond_5

    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object v9

    const-string v10, "hdr_enable"

    invoke-direct {v0, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move v2, v3

    :goto_2
    if-eqz v2, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/view/Window;->setColorMode(I)V

    :cond_6
    const-string v0, "0"

    const-string v3, "1"

    if-eqz v5, :cond_7

    move-object v5, v3

    goto :goto_3

    :cond_7
    move-object v5, v0

    :goto_3
    const-string v9, "GTAV_DISPLAY_HDR_SUPPORTED"

    invoke-direct {p0, v9, v5}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_8

    move-object v0, v3

    :cond_8
    const-string v2, "GTAV_DISPLAY_HDR_REQUESTED"

    invoke-direct {p0, v2, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GTAV_DISPLAY_HDR_TYPES"

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GTAV_DISPLAY_HDR_MAX_LUMINANCE"

    invoke-static {v6}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GTAV_DISPLAY_HDR_AVG_LUMINANCE"

    invoke-static {v7}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GTAV_DISPLAY_HDR_MIN_LUMINANCE"

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "GTAV_DISPLAY_HDR_SDR_RATIO"

    invoke-static {v4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private dp(F)I
    .locals 0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private enableHighRefreshRate()V
    .locals 9

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v6, v0, v5

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    if-ne v7, v8, :cond_0

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v7

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    if-ne v7, v8, :cond_0

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/util/TreeSet;->size()I

    move-result v0

    new-array v0, v0, [F

    invoke-virtual {v2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    add-int/lit8 v3, v4, 0x1

    aput v2, v0, v4

    move v4, v3

    goto :goto_1

    :cond_2
    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeSetRefreshRates([F)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->applyRefreshRate(F)V

    return-void
.end method

.method public static exitToLauncher()V
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void

    :cond_0
    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$9;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$9;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static feedNotice(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->socialToasts:Lcom/thegwchr/fuzzy/SocialToasts;

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    const-string v2, "Social Club"

    invoke-virtual {v0, v1, v2, p0}, Lcom/thegwchr/fuzzy/SocialToasts;->show(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static getStorySafeState()I
    .locals 1

    sget v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->storySafeState:I

    return v0
.end method

.method private hideSystemBars()V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public static hideTextInput()V
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$18;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$18;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static inOnlineSession()Z
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeInOnlineSession()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method static inviteGamer(J)V
    .locals 1

    :try_start_0
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeInviteGamer(J)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "GTAV"

    const-string v0, "nativeInviteGamer missing"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method static joinGamer(J)V
    .locals 1

    :try_start_0
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeJoinGamer(J)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "GTAV"

    const-string v0, "nativeJoinGamer missing"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method static logStatus(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->statusLogs:Z

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private static native nativeBackKey(Z)V
.end method

.method private static native nativeBatteryStats(FFZ)V
.end method

.method private static native nativeCrashRelay(II)V
.end method

.method private static native nativeInOnlineSession()Z
.end method

.method private static native nativeInviteGamer(J)V
.end method

.method private static native nativeJoinGamer(J)V
.end method

.method private static native nativeOverlayClosed()V
.end method

.method private static native nativeSetDisplayRefreshRate(F)V
.end method

.method private static native nativeSetRefreshRates([F)V
.end method

.method private static native nativeSetTextInputVisible(Z)V
.end method

.method private static native nativeSubmitTextInputResult(ILjava/lang/String;Z)V
.end method

.method static native nativeTouchDrawList([F)I
.end method

.method static native nativeTouchEditor(IIIFFF)Z
.end method

.method static native nativeTouchGlyph(III[I)V
.end method

.method static native nativeTouchGyro(FFZ)V
.end method

.method static native nativeTouchHint(I)Ljava/lang/String;
.end method

.method static native nativeTouchPreview(I[F)I
.end method

.method private static native nativeWantsPointerCapture()Z
.end method

.method private nsAspectDimensions(II)[I
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v2, 0x1

    aput p2, v0, v2

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_1

    const-string v4, "ns_aspect"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v4, v3, v1

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aget-object v5, v3, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lez v4, :cond_1

    if-lez v5, :cond_1

    mul-int v6, p2, v4

    div-int/2addr v6, v5

    if-gt v6, p1, :cond_0

    and-int/lit8 v6, v6, -0x2

    aput v6, v0, v1

    goto :goto_0

    :cond_0
    mul-int v6, p1, v5

    div-int/2addr v6, v4

    and-int/lit8 v6, v6, -0x2

    aput v6, v0, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static nsCorrectCaptureAspect([B)[B
    .locals 10

    :try_start_0
    const-string v0, "GTAV_DISPLAY_WIDTH"

    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "GTAV_DISPLAY_HEIGHT"

    invoke-static {v1}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-lez v0, :cond_2

    if-lez v1, :cond_2

    const/16 v2, 0x4000

    if-gt v0, v2, :cond_2

    if-gt v1, v2, :cond_2

    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v3, 0x0

    array-length v4, p0

    invoke-static {p0, v3, v4, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v4, :cond_2

    if-lez v5, :cond_2

    const/16 v6, 0x4000

    if-gt v4, v6, :cond_2

    if-gt v5, v6, :cond_2

    mul-int v6, v4, v1

    shr-int/lit8 v7, v0, 0x1

    add-int/2addr v6, v7

    div-int/2addr v6, v0

    if-lez v6, :cond_2

    sub-int v7, v6, v5

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/16 v8, 0x64

    mul-int/2addr v7, v8

    if-le v7, v5, :cond_2

    move v7, v4

    if-gt v6, v5, :cond_0

    goto :goto_0

    :cond_0
    mul-int v7, v5, v0

    shr-int/lit8 v8, v1, 0x1

    add-int/2addr v7, v8

    div-int/2addr v7, v1

    move v6, v5

    if-lez v7, :cond_2

    :goto_0
    array-length v2, p0

    invoke-static {p0, v3, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_2

    const/4 v3, 0x1

    invoke-static {v2, v7, v6, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eq v2, v4, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x61

    invoke-virtual {v4, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    if-eqz v3, :cond_2

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    array-length v6, v5

    if-eqz v6, :cond_2

    return-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    :cond_2
    return-object p0
.end method

.method private nsFitAspectWindow()V
    .locals 8

    :try_start_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nsAspectDimensions(II)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v5, v0, v1

    const/4 v1, 0x1

    aget v6, v0, v1

    if-ne v3, v5, :cond_0

    if-eq v4, v6, :cond_1

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    invoke-virtual {v0, v5, v6}, Landroid/view/Window;->setLayout(II)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    return-void
.end method

.method private nsPopulationEnv()V
    .locals 3

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v1, "ns_ped_density"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    :cond_0
    const-string v1, "NS_PED_DENSITY"

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ns_vehicle_density"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    :cond_1
    const-string v1, "NS_VEH_DENSITY"

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method static openCrashReport(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "fromGame"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "crashed"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openMessageBox(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I[ILjava/util/concurrent/CountDownLatch;)V
    .locals 9

    array-length v0, p3

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    move-result p4

    const/4 v0, 0x0

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    array-length v2, p3

    new-array v6, v2, [Ljava/lang/String;

    array-length v3, p3

    new-array v3, v3, [I

    aget-object v4, p3, p4

    aput-object v4, v6, v0

    aput p4, v3, v0

    move v4, v0

    :goto_0
    array-length v5, p3

    if-ge v4, v5, :cond_1

    if-eq v4, p4, :cond_0

    aget-object v5, p3, v4

    aput-object v5, v6, v1

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->answerGlyphs(I)[Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;

    invoke-direct {v8, p0, p5, v3, p6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[I[ILjava/util/concurrent/CountDownLatch;)V

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-static/range {v3 .. v8}, Lcom/thegwchr/fuzzy/GtaFrontend;->warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    new-instance p1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$15;

    invoke-direct {p1, v3, p6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$15;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static openSocial(ILjava/lang/String;)Z
    .locals 6

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x3

    if-ne p0, v2, :cond_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    return v1

    :cond_2
    const/4 v3, 0x4

    const/4 v4, 0x1

    if-ne p0, v3, :cond_d

    const-string p0, ""

    if-nez p1, :cond_3

    move-object p1, p0

    :cond_3
    const-string v5, "\u001f"

    invoke-virtual {p1, v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    :try_start_0
    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v2, v1

    :goto_0
    iget-object v0, v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->socialToasts:Lcom/thegwchr/fuzzy/SocialToasts;

    if-nez v0, :cond_4

    return v1

    :cond_4
    const/4 v1, 0x6

    if-ne v2, v1, :cond_a

    array-length v1, p1

    if-le v1, v4, :cond_5

    aget-object p0, p1, v4

    :cond_5
    sget-object p1, Lcom/thegwchr/fuzzy/SocialOverlay;->joiningName:Ljava/lang/String;

    const-string v1, "signin"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->JOIN_SIGNIN:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_6
    const-string v1, "nosession"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->JOIN_NOSESSION:[Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_7
    const-string v1, "invited"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->INVITE_SENT:[Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_8
    const-string v1, "noinvite"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->INVITE_FAILED:[Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_9
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->JOIN_FAILED:[Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    const-string p1, "Social Club"

    invoke-virtual {v0, v3, p1, p0}, Lcom/thegwchr/fuzzy/SocialToasts;->show(ILjava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_a
    array-length v1, p1

    if-le v1, v4, :cond_b

    aget-object v1, p1, v4

    goto :goto_2

    :cond_b
    move-object v1, p0

    :goto_2
    array-length v3, p1

    const/4 v5, 0x2

    if-le v3, v5, :cond_c

    aget-object p0, p1, v5

    :cond_c
    invoke-virtual {v0, v2, v1, p0}, Lcom/thegwchr/fuzzy/SocialToasts;->show(ILjava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_d
    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;

    invoke-direct {v1, p0, v0, p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;-><init>(ILcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return v4
.end method

.method public static openStore()Z
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$11;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$11;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    return v0
.end method

.method private openTextInputBar(ILjava/lang/String;II)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    const/4 v3, 0x1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "text input bar open session="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " len="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    if-nez p2, :cond_0

    move v6, v5

    goto :goto_0

    :cond_0
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v6

    :goto_0
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " maxLen="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " type="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v7, "GTAVAndroid"

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->closeTextInputBar()V

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_2

    :cond_1
    new-instance v4, Landroid/app/Dialog;

    const v7, 0x1030130

    invoke-direct {v4, v0, v7}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    new-array v7, v3, [Z

    aput-boolean v5, v7, v5

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, -0x1a000000

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v9, 0x41c00000    # 24.0f

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v13

    invoke-virtual {v8, v10, v12, v9, v13}, Landroid/view/View;->setPadding(IIII)V

    new-instance v9, Landroid/widget/EditText;

    invoke-direct {v9, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-static {v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->textInputType(I)I

    move-result v6

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setInputType(I)V

    const v6, 0x12000006

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setImeOptions(I)V

    if-lez v2, :cond_2

    new-instance v6, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v6, v2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    new-array v2, v3, [Landroid/text/InputFilter;

    aput-object v6, v2, v5

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    :cond_2
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v6, -0xf5f5f6

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v10

    const v12, -0x7f000001

    invoke-virtual {v2, v10, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v14

    invoke-virtual {v9, v10, v12, v13, v14}, Landroid/view/View;->setPadding(IIII)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v10, 0x41900000    # 18.0f

    const/4 v12, 0x2

    invoke-virtual {v9, v12, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v10, -0x1

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const v13, -0x656566

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setHintTextColor(I)V

    const v13, 0x662d6eb9

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setHighlightColor(I)V

    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v13, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v14, 0x40000000    # 2.0f

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v14

    invoke-virtual {v13, v14, v5}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextCursorDrawable(Landroid/graphics/drawable/Drawable;)V

    if-nez p2, :cond_3

    const-string v13, ""

    goto :goto_1

    :cond_3
    move-object/from16 v13, p2

    :goto_1
    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v13

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/widget/EditText;->setSelection(I)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v5, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v9, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-array v6, v3, [Ljava/lang/Runnable;

    const v13, 0x104000a

    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v15, Lcom/thegwchr/fuzzy/GTAVNativeActivity$19;

    invoke-direct {v15, v0, v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$19;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[Ljava/lang/Runnable;)V

    const-string v12, "A"

    invoke-static {v0, v12, v13, v15}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v12

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v2

    iput v2, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v8, v12, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x1040000

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v12, Lcom/thegwchr/fuzzy/GTAVNativeActivity$20;

    invoke-direct {v12, v0, v4}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$20;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Landroid/app/Dialog;)V

    const-string v13, "B"

    invoke-static {v0, v13, v2, v12}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->dp(F)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v8, v2, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;

    invoke-direct {v2, v0, v7, v1, v9}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[ZILandroid/widget/EditText;)V

    aput-object v2, v6, v5

    new-instance v6, Lcom/thegwchr/fuzzy/GTAVNativeActivity$22;

    invoke-direct {v6, v0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$22;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    new-instance v2, Lcom/thegwchr/fuzzy/GTAVNativeActivity$23;

    invoke-direct {v2, v0, v4}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$23;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Landroid/app/Dialog;)V

    invoke-virtual {v9, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-virtual {v4, v8}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v4, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance v2, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;

    invoke-direct {v2, v0, v7, v1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[ZI)V

    invoke-virtual {v4, v2}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;

    invoke-direct {v1, v0, v4}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Landroid/app/Dialog;)V

    invoke-virtual {v4, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v4}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_4

    const/16 v2, 0x57

    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V

    invoke-virtual {v1, v10, v14}, Landroid/view/Window;->setLayout(II)V

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    const/16 v2, 0x15

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x1006

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_4
    iput-object v4, v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->textInputBar:Landroid/app/Dialog;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeSetTextInputVisible(Z)V

    invoke-virtual {v4}, Landroid/app/Dialog;->show()V

    invoke-virtual {v9}, Landroid/view/View;->requestFocus()Z

    :cond_5
    :goto_2
    return-void
.end method

.method static overlayClosed()V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeOverlayClosed()V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "GTAV"

    const-string v2, "nativeOverlayClosed missing"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private publishDisplayRefreshRate()V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    move-result p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeSetDisplayRefreshRate(F)V

    return-void
.end method

.method private publishDisplaySize()V
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nsAspectDimensions(II)[I

    move-result-object v2

    const/4 v3, 0x0

    aget v1, v2, v3

    const/4 v3, 0x1

    aget v0, v2, v3

    const-string v2, "GTAV_DISPLAY_WIDTH"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "GTAV_DISPLAY_HEIGHT"

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget v0, p0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v1, p0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_0

    const/high16 v1, 0x447a0000    # 1000.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    :cond_0
    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v0, p0

    :cond_1
    const-string p0, "GTAV_DISPLAY_DPI"

    invoke-static {v0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private registerBackAsEscape()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/g;->a(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$5;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$5;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    const/4 p0, 0x0

    invoke-static {v0, p0, v1}, Lcom/thegwchr/fuzzy/h;->a(Landroid/window/OnBackInvokedDispatcher;ILandroid/window/OnBackInvokedCallback;)V

    return-void
.end method

.method public static requestRefreshRate(F)V
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$16;

    invoke-direct {v1, v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$16;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;F)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static saveToGallery([B)Z
    .locals 10

    const-string v0, "GTAV"

    sget-object v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    if-eqz p0, :cond_5

    array-length v3, p0

    if-nez v3, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nsCorrectCaptureAspect([B)[B

    move-result-object p0

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GTAV_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "yyyyMMdd_HHmmss"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "_display_name"

    invoke-virtual {v4, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "mime_type"

    const-string v6, "image/jpeg"

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/GTA V"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "relative_path"

    invoke-virtual {v4, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "is_pending"

    invoke-virtual {v4, v7, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v6, 0x0

    :try_start_0
    sget-object v8, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v8, v4}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v8, :cond_1

    return v2

    :cond_1
    :try_start_1
    invoke-virtual {v1, v8}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v9, :cond_2

    :try_start_2
    invoke-virtual {v9, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v4}, Landroid/content/ContentValues;->clear()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v4, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v1, v8, v4, v6, v6}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "photo saved to the gallery: Pictures/GTA V/"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " bytes)"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return v5

    :catch_0
    move-exception p0

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_2
    :try_start_4
    new-instance p0, Ljava/io/IOException;

    const-string v3, "no output stream"

    invoke-direct {p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_0
    if-eqz v9, :cond_3

    :try_start_5
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_6
    invoke-virtual {p0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_1
    move-exception p0

    move-object v8, v6

    :goto_2
    if-eqz v8, :cond_4

    invoke-virtual {v1, v8, v6, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "photo not saved to the gallery: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    return v2
.end method

.method private setenv(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 p0, 0x1

    :try_start_0
    invoke-static {p1, p2, p0}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setenv "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GTAV"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static declared-synchronized showMessageBox(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I
    .locals 12

    const-class v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    monitor-enter v1

    :try_start_0
    sget-object v4, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    const/4 v0, -0x1

    if-eqz v4, :cond_3

    array-length v2, p2

    if-eqz v2, :cond_3

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-ne v2, v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    new-instance v5, Ljava/util/concurrent/CountDownLatch;

    const/4 v11, 0x1

    invoke-direct {v5, v11}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    filled-new-array {v0}, [I

    move-result-object v10

    new-instance v2, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;

    move-object v6, p0

    move-object v7, p1

    move-object v8, p2

    move v9, p3

    invoke-direct/range {v2 .. v10}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/util/concurrent/CountDownLatch;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I[I)V

    invoke-virtual {v4, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p1, 0x5

    invoke-virtual {v5, p1, p2, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    const/4 p1, 0x0

    if-nez p0, :cond_2

    invoke-virtual {v3, p1, v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    monitor-exit v1

    return v0

    :cond_1
    :try_start_2
    invoke-virtual {v5}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_2

    :cond_2
    :goto_0
    :try_start_3
    aget p0, v10, p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v1

    return p0

    :catch_0
    :try_start_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v1

    return v0

    :cond_3
    :goto_1
    monitor-exit v1

    return v0

    :goto_2
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method public static declared-synchronized showMissingPackWarning(Ljava/lang/String;)Z
    .locals 6

    const-class v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-eqz v1, :cond_1

    if-eqz p0, :cond_1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-ne v2, v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v4, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;

    invoke-direct {v4, v1, p0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v1, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x3c

    invoke-virtual {v2, v4, v5, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit v0

    return v3

    :cond_1
    :goto_1
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :goto_2
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static showPreciseOcclusionWarning()Z
    .locals 4

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->OCCLUSION_WARNING_TITLE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->OCCLUSION_WARNING_BODY:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->PLAY_ANYWAY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->showMessageBox(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->exitToLauncher()V

    return v1

    :cond_0
    if-nez v0, :cond_1

    return v1

    :cond_1
    return v3
.end method

.method public static showTextInput(ILjava/lang/String;II)V
    .locals 6

    sget-object v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-nez v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;

    move v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;ILjava/lang/String;II)V

    invoke-virtual {v1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static native shvEngineReady()Z
.end method

.method public static native shvOnlineLocked()Z
.end method

.method public static native shvQueue(Ljava/lang/String;)V
.end method

.method public static native shvReply()Ljava/lang/String;
.end method

.method public static native shvTickCount()I
.end method

.method private startCrashRelay()V
    .locals 8

    sget-boolean v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->crashRelayStarted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->crashRelayStarted:Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :try_start_0
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    new-instance v4, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    const/4 v5, 0x0

    aget-object v6, v2, v5

    invoke-direct {v4, v6}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    new-instance v6, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    aget-object v7, v3, v0

    invoke-direct {v6, v7}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    aget-object v2, v2, v0

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v2

    aget-object v3, v3, v5

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v3

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeCrashRelay(II)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;

    invoke-direct {v3, p0, v4, v1, v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/io/InputStream;Landroid/content/Context;Ljava/io/OutputStream;)V

    const-string v4, "crash-relay"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "crash relay: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "GTAVCrash"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    new-instance v2, Lcom/thegwchr/fuzzy/GTAVNativeActivity$8;

    invoke-direct {v2, p0, v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$8;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private static textInputType(I)I
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    const p0, 0x80001

    return p0

    :cond_0
    return v0

    :cond_1
    const/16 p0, 0x81

    return p0

    :cond_2
    const/16 p0, 0x21

    return p0
.end method

.method public static trainerWindowManager()Landroid/view/WindowManager;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getInputCharacter(III)I
    .locals 0

    invoke-static {p1}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Landroid/view/KeyCharacterMap;->get(II)I

    move-result p1

    const/high16 p2, -0x80000000

    and-int/2addr p2, p1

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    const p2, 0x7fffffff

    and-int/2addr p1, p2

    iput p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->deadCharacter:I

    return p3

    :cond_0
    iget p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->deadCharacter:I

    if-eqz p2, :cond_1

    if-eqz p1, :cond_1

    invoke-static {p2, p1}, Landroid/view/KeyCharacterMap;->getDeadChar(II)I

    move-result p2

    iput p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->deadCharacter:I

    if-eqz p2, :cond_1

    return p2

    :cond_1
    return p1
.end method

.method gyroAvailable()Z
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/TouchGyro;->available()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nsPopulationEnv()V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "args"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    const-string v2, "GTAV_EXTRA_ARGS"

    invoke-direct {p0, v2, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "gwscLaunchToken"

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v1

    :goto_1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "gwscLaunchEmail"

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    move-object v3, v1

    :goto_2
    const-string v5, ""

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    move-object v0, v5

    :goto_3
    const-string v6, "GTAV_LAUNCH_TOKEN"

    invoke-direct {p0, v6, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    move-object v3, v5

    :goto_4
    const-string v0, "GTAV_LAUNCH_EMAIL"

    invoke-direct {p0, v0, v3}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    :cond_6
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "vulkanDriver"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_7
    if-eqz v1, :cond_8

    move-object v5, v1

    :cond_8
    const-string v0, "GTAV_VULKAN_DRIVER"

    invoke-direct {p0, v0, v5}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GTAV_GAME_DIR"

    invoke-direct {p0, v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->resolve(Landroid/app/Activity;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->checkStorySafe(Ljava/io/File;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLanguage;->flag(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    const-string v1, "NS_INDONESIAN_LANGUAGE"

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GTAV_USER_DIR"

    invoke-direct {p0, v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    goto/32 :goto_8

    :goto_5
    :try_start_0
    const-string v0, "openiv"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_6
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->startCrashRelay()V

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setVolumeControlStream(I)V

    const/4 p1, 0x1

    sput-boolean p1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->running:Z

    const-string v0, "com.thegwchr.fuzzy"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, p1

    sput-boolean v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->statusLogs:Z

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x33

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    sput-object p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    new-instance v0, Lcom/thegwchr/fuzzy/TouchGyro;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/TouchGyro;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    new-instance v0, Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/SocialToasts;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->socialToasts:Lcom/thegwchr/fuzzy/SocialToasts;

    new-instance v0, Lcom/thegwchr/fuzzy/SocialWatcher;

    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$4;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$4;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/SocialWatcher;-><init>(Landroid/content/Context;Lcom/thegwchr/fuzzy/SocialWatcher$Sink;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->socialWatcher:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/SocialWatcher;->start()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->enableHighRefreshRate()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->publishDisplayRefreshRate()V

    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nsFitAspectWindow()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->publishDisplaySize()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->hideSystemBars()V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameRumble;->init(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->registerBackAsEscape()V

    :try_start_1
    const-string v0, "shv"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    :goto_7
    return-void

    :goto_8
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_9

    const-string v3, "com.thegwchr.fuzzy.NS_SANDBOX"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_9

    const/16 v1, 0xc

    new-array v1, v1, [C

    fill-array-data v1, :array_0

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :cond_9
    const/16 v1, 0xd

    new-array v1, v1, [C

    fill-array-data v1, :array_1

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    invoke-direct {p0, v3, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->setenv(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->configureHdrWindow()V

    goto/32 :goto_5

    nop

    :array_0
    .array-data 2
        0x73s
        0x61s
        0x76s
        0x65s
        0x5fs
        0x73s
        0x61s
        0x6es
        0x64s
        0x62s
        0x6fs
        0x78s
    .end array-data

    :array_1
    .array-data 2
        0x47s
        0x54s
        0x41s
        0x56s
        0x5fs
        0x53s
        0x41s
        0x56s
        0x45s
        0x5fs
        0x44s
        0x49s
        0x52s
    .end array-data

    nop
.end method

.method protected onDestroy()V
    .locals 3

    invoke-static {}, Lcom/openiv/gtavloader/NSMenuService;->detachGameWindow()V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPolling:Z

    sget-object v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPoll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->closeTextInputBar()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/TouchGyro;->stop()V

    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->socialWatcher:Lcom/thegwchr/fuzzy/SocialWatcher;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/SocialWatcher;->stop()V

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->socialToasts:Lcom/thegwchr/fuzzy/SocialToasts;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/SocialToasts;->detach()V

    :cond_2
    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchOverlay:Lcom/thegwchr/fuzzy/TouchOverlay;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/TouchOverlay;->detach()V

    :cond_3
    sget-object v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-ne v1, p0, :cond_4

    const/4 v1, 0x0

    sput-object v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->instance:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    :cond_4
    const-string v1, "display"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->updatePointerCapture:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sput-boolean v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->running:Z

    invoke-super {p0}, Landroid/app/NativeActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPolling:Z

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchEditorPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/TouchGyro;->stop()V

    :cond_0
    invoke-super {p0}, Landroid/app/NativeActivity;->onPause()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/openiv/gtavloader/NSMenuService;->setGameVisible(Z)V

    invoke-static {}, Lcom/thegwchr/fuzzy/NSAutoPause;->start()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    invoke-super {p0}, Landroid/app/NativeActivity;->onResume()V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->onGameResume(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    invoke-static {}, Lcom/thegwchr/fuzzy/NSAutoPause;->cancel()V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/openiv/gtavloader/NSMenuService;->setGameVisible(Z)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPolling:Z

    sget-object v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->batteryPoll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchOverlay:Lcom/thegwchr/fuzzy/TouchOverlay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchEditorPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/TouchGyro;->start()V

    :cond_1
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nsTrainerStarted:Z

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nsTrainerStarted:Z

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->updatePointerCapture:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchEditorPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->deadCharacter:I

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->hideSystemBars()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchOverlay:Lcom/thegwchr/fuzzy/TouchOverlay;

    if-nez p1, :cond_1

    new-instance p1, Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p1, p0}, Lcom/thegwchr/fuzzy/TouchOverlay;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchOverlay:Lcom/thegwchr/fuzzy/TouchOverlay;

    :cond_1
    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchEditorPoll:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/TouchGyro;->start()V

    :cond_2
    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inputHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->updatePointerCapture:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3
    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/TouchGyro;->stop()V

    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->releasePointerCapture()V

    return-void
.end method

.method refreshGyro()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/TouchGyro;->stop()V

    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->touchGyro:Lcom/thegwchr/fuzzy/TouchGyro;

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/TouchGyro;->start()V

    :cond_0
    return-void
.end method
