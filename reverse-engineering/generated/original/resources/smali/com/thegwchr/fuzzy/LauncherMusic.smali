.class final Lcom/thegwchr/fuzzy/LauncherMusic;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ASSET:Ljava/lang/String; = "ui/snd0_bgm.mp3"

.field private static final FADE_IN_MS:J = 0x4b0L

.field private static final FADE_OUT_MS:J = 0x258L

.field private static final GAP_MS:J = 0x190L

.field private static final TAIL_MS:J = 0x9c4L

.field private static final TICK_MS:J = 0x28L

.field private static final VOLUME:F = 0.55f

.field private static fadeFrom:F

.field private static fadeMs:J

.field private static fadeStart:J

.field private static fadeTo:F

.field private static final handler:Landroid/os/Handler;

.field private static level:F

.field private static missing:Z

.field private static player:Landroid/media/MediaPlayer;

.field private static runStart:J

.field private static final tick:Ljava/lang/Runnable;

.field private static wanted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherMusic$3;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherMusic$3;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/media/MediaPlayer;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$100()Z
    .locals 1

    sget-boolean v0, Lcom/thegwchr/fuzzy/LauncherMusic;->wanted:Z

    return v0
.end method

.method static synthetic access$200()J
    .locals 2

    sget-wide v0, Lcom/thegwchr/fuzzy/LauncherMusic;->runStart:J

    return-wide v0
.end method

.method static synthetic access$202(J)J
    .locals 0

    sput-wide p0, Lcom/thegwchr/fuzzy/LauncherMusic;->runStart:J

    return-wide p0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400()J
    .locals 2

    sget-wide v0, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeMs:J

    return-wide v0
.end method

.method static synthetic access$500()J
    .locals 2

    sget-wide v0, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeStart:J

    return-wide v0
.end method

.method static synthetic access$600()F
    .locals 1

    sget v0, Lcom/thegwchr/fuzzy/LauncherMusic;->level:F

    return v0
.end method

.method static synthetic access$602(F)F
    .locals 0

    sput p0, Lcom/thegwchr/fuzzy/LauncherMusic;->level:F

    return p0
.end method

.method static synthetic access$700()F
    .locals 1

    sget v0, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeFrom:F

    return v0
.end method

.method static synthetic access$800()F
    .locals 1

    sget v0, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeTo:F

    return v0
.end method

.method private static fade(FJ)V
    .locals 1

    sget v0, Lcom/thegwchr/fuzzy/LauncherMusic;->level:F

    sput v0, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeFrom:F

    sput p0, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeTo:F

    sput-wide p1, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeMs:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/thegwchr/fuzzy/LauncherMusic;->fadeStart:J

    sget-object p0, Lcom/thegwchr/fuzzy/LauncherMusic;->handler:Landroid/os/Handler;

    sget-object p1, Lcom/thegwchr/fuzzy/LauncherMusic;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static pause()V
    .locals 3

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/thegwchr/fuzzy/LauncherMusic;->wanted:Z

    const/4 v0, 0x0

    const-wide/16 v1, 0x258

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherMusic;->fade(FJ)V

    return-void
.end method

.method static play(Landroid/content/Context;)V
    .locals 8

    sget-boolean v0, Lcom/thegwchr/fuzzy/LauncherMusic;->missing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    if-nez v0, :cond_2

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "ui/snd0_bgm.mp3"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v2, Landroid/media/MediaPlayer;

    invoke-direct {v2}, Landroid/media/MediaPlayer;-><init>()V

    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v3, 0xe

    invoke-virtual {v0, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v4

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    const/4 v0, 0x0

    invoke-virtual {v2, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepare()V

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherMusic$1;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherMusic$1;-><init>()V

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    sput-object v2, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/thegwchr/fuzzy/LauncherMusic;->runStart:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object p0, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz p0, :cond_1

    :try_start_3
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_4
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :goto_1
    sput-boolean v1, Lcom/thegwchr/fuzzy/LauncherMusic;->missing:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "launcher music unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GTAVLauncher"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    :goto_2
    sput-boolean v1, Lcom/thegwchr/fuzzy/LauncherMusic;->wanted:Z

    sget-object p0, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p0

    if-nez p0, :cond_3

    sget-object p0, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->start()V

    :cond_3
    const/high16 p0, 0x3f800000    # 1.0f

    const-wide/16 v0, 0x4b0

    invoke-static {p0, v0, v1}, Lcom/thegwchr/fuzzy/LauncherMusic;->fade(FJ)V

    return-void
.end method

.method static release()V
    .locals 2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/thegwchr/fuzzy/LauncherMusic;->wanted:Z

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    :cond_0
    sput-object v1, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    sput v0, Lcom/thegwchr/fuzzy/LauncherMusic;->level:F

    return-void
.end method

.method static stop()V
    .locals 4

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->pause()V

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherMusic;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherMusic$2;

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/LauncherMusic$2;-><init>()V

    const-wide/16 v2, 0x2a8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
