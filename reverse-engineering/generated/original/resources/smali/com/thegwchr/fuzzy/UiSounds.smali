.class final Lcom/thegwchr/fuzzy/UiSounds;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static accept:I

.field private static back:I

.field private static lastMove:J

.field private static move:I

.field private static pool:Landroid/media/SoundPool;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accept()V
    .locals 1

    sget v0, Lcom/thegwchr/fuzzy/UiSounds;->accept:I

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UiSounds;->play(I)V

    return-void
.end method

.method static back()V
    .locals 1

    sget v0, Lcom/thegwchr/fuzzy/UiSounds;->back:I

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UiSounds;->play(I)V

    return-void
.end method

.method static declared-synchronized init(Landroid/content/Context;)V
    .locals 5

    const-class v0, Lcom/thegwchr/fuzzy/UiSounds;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/thegwchr/fuzzy/UiSounds;->pool:Landroid/media/SoundPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    new-instance v1, Landroid/media/SoundPool$Builder;

    invoke-direct {v1}, Landroid/media/SoundPool$Builder;-><init>()V

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v1

    new-instance v3, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v3}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v4, 0xe

    invoke-virtual {v3, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v1

    sput-object v1, Lcom/thegwchr/fuzzy/UiSounds;->pool:Landroid/media/SoundPool;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "ui/select_choose.wav"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/UiSounds;->load(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/thegwchr/fuzzy/UiSounds;->move:I

    const-string v1, "ui/select_choose_accept.wav"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/UiSounds;->load(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/thegwchr/fuzzy/UiSounds;->accept:I

    const-string v1, "ui/select_choose_back-or-decline.wav"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/UiSounds;->load(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    sput p0, Lcom/thegwchr/fuzzy/UiSounds;->back:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static load(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object p1, Lcom/thegwchr/fuzzy/UiSounds;->pool:Landroid/media/SoundPool;

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Landroid/media/SoundPool;->load(Landroid/content/res/AssetFileDescriptor;I)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_3
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method static move()V
    .locals 6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/thegwchr/fuzzy/UiSounds;->lastMove:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x23

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    :cond_0
    sput-wide v0, Lcom/thegwchr/fuzzy/UiSounds;->lastMove:J

    sget v0, Lcom/thegwchr/fuzzy/UiSounds;->move:I

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UiSounds;->play(I)V

    return-void
.end method

.method private static play(I)V
    .locals 7

    sget-object v0, Lcom/thegwchr/fuzzy/UiSounds;->pool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const v2, 0x3f4ccccd    # 0.8f

    const v3, 0x3f4ccccd    # 0.8f

    const/4 v4, 0x1

    move v1, p0

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    :cond_0
    return-void
.end method
