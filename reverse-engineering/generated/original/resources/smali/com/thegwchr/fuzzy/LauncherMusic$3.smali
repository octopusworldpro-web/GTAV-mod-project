.class Lcom/thegwchr/fuzzy/LauncherMusic$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/LauncherMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$000()Landroid/media/MediaPlayer;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$400()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/high16 v3, 0x3f800000    # 1.0f

    if-gtz v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$500()J

    move-result-wide v4

    sub-long v4, v0, v4

    long-to-float v2, v4

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$400()J

    move-result-wide v4

    long-to-float v4, v4

    div-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :goto_0
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$700()F

    move-result v4

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$800()F

    move-result v5

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$700()F

    move-result v6

    sub-float/2addr v5, v6

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    invoke-static {v4}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$602(F)F

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$200()J

    move-result-wide v4

    sub-long/2addr v0, v4

    long-to-float v0, v0

    const/high16 v1, 0x44960000    # 1200.0f

    div-float/2addr v0, v1

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$000()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$000()Landroid/media/MediaPlayer;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v4

    int-to-long v5, v1

    const-wide/16 v7, 0x1388

    cmp-long v5, v5, v7

    if-lez v5, :cond_2

    sub-int/2addr v1, v4

    int-to-float v1, v1

    const v4, 0x451c4000    # 2500.0f

    div-float/2addr v1, v4

    cmpg-float v4, v1, v3

    if-gez v4, :cond_2

    const/4 v4, 0x0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move v0, v3

    :catch_1
    :cond_2
    :goto_1
    const v1, 0x3f0ccccd    # 0.55f

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$600()F

    move-result v4

    mul-float/2addr v4, v1

    mul-float/2addr v4, v0

    mul-float/2addr v4, v0

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$000()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0, v4, v4}, Landroid/media/MediaPlayer;->setVolume(FF)V

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$100()Z

    move-result v0

    if-nez v0, :cond_4

    cmpl-float v0, v2, v3

    if-ltz v0, :cond_4

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$000()Landroid/media/MediaPlayer;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$000()Landroid/media/MediaPlayer;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->pause()V

    :cond_3
    :goto_2
    return-void

    :cond_4
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$300()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x28

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
