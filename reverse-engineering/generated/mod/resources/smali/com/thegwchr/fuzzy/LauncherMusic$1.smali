.class Lcom/thegwchr/fuzzy/LauncherMusic$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherMusic;->play(Landroid/content/Context;)V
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
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherMusic$1$1;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/LauncherMusic$1$1;-><init>(Lcom/thegwchr/fuzzy/LauncherMusic$1;Landroid/media/MediaPlayer;)V

    const-wide/16 p0, 0x190

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
